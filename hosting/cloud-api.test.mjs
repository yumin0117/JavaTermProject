import test from 'node:test';
import assert from 'node:assert/strict';
import {DatabaseSync} from 'node:sqlite';
import {readFileSync} from 'node:fs';
import {cloudApi} from './cloud-api.mjs';

const origin='https://yumin0117.github.io';
const source=JSON.parse(readFileSync(new URL('./catalog.seed.json',import.meta.url),'utf8'));
class D1 {
  constructor(){this.db=new DatabaseSync(':memory:');this.db.exec('PRAGMA foreign_keys=ON');this.db.exec(readFileSync(new URL('./migrations/0001_cloud_music.sql',import.meta.url),'utf8'));}
  prepare(sql){const database=this.db;return {args:[],bind(...args){this.args=args;return this;},async first(){return database.prepare(sql).get(...this.args)||null;},async all(){return {results:database.prepare(sql).all(...this.args)};},async run(){const r=database.prepare(sql).run(...this.args);return {success:true,meta:{changes:Number(r.changes),last_row_id:Number(r.lastInsertRowid)}};}};}
  async batch(items){this.db.exec('BEGIN');try{const result=[];for(const item of items)result.push(await item.run());this.db.exec('COMMIT');return result;}catch(e){this.db.exec('ROLLBACK');throw e;}}
}
class Browser {
  constructor(env){this.env=env;this.token='';this.csrf='';}
  async call(path,body,extra={}){
    const headers={'Origin':origin,...extra};if(this.token)headers.Authorization='Bearer '+this.token;
    if(body!==undefined){headers['Content-Type']='application/json';headers['X-Muse-Token']=this.csrf;}
    const response=await cloudApi(new Request('https://api.example'+path,{method:body===undefined?'GET':'POST',headers,body:body===undefined?undefined:JSON.stringify(body)}),this.env);
    const value=await response.json();if(value.sessionToken)this.token=value.sessionToken;if(value.csrfToken)this.csrf=value.csrfToken;
    return {status:response.status,value,headers:response.headers};
  }
}
async function setup(){const env={DB:new D1(),MUSE_GATEWAY_SECRET:'a'.repeat(64)};for(let i=0;i<source.tracks.length;i+=20){const r=await cloudApi(new Request('https://api.example/__muse/seed',{method:'POST',headers:{'X-Muse-Gateway':env.MUSE_GATEWAY_SECRET},body:JSON.stringify({tracks:source.tracks.slice(i,i+20)})}),env);assert.equal(r.status,200);}return env;}

test('public catalog contains 150 factual tracks; GitHub CORS and anonymous sessions stay separate',async()=>{
  const env=await setup(),a=new Browser(env),b=new Browser(env);
  const health=await a.call('/api/health');assert.equal(health.value.catalogCount,150);assert.equal(health.value.localServerRequired,false);
  const state=await a.call('/api/state');assert.equal(state.status,200);assert.equal(state.value.tracks.length,150);assert.equal(state.value.backend,'cloud');assert.equal(state.headers.get('access-control-allow-origin'),origin);
  await b.call('/api/state');assert.notEqual(a.token,b.token);
  assert.equal((await a.call('/api/state')).value.playlists.length,0);
  const bad=await a.call('/api/health',undefined,{'Origin':'https://other.invalid'});assert.equal(bad.status,403);assert.equal(bad.headers.get('access-control-allow-origin'),null);
  const options=await cloudApi(new Request('https://api.example/api/state',{method:'OPTIONS',headers:{Origin:origin,'Access-Control-Request-Headers':'authorization'}}),env);assert.equal(options.status,204);
});

test('cloud playlist CRUD, song ordering, public likes and favorites use isolated SQL records',async()=>{
  const env=await setup(),a=new Browser(env),b=new Browser(env);await a.call('/api/state');await b.call('/api/state');
  const first=source.tracks[0].id,second=source.tracks[1].id;
  const made=await a.call('/api/playlist',{action:'create',title:"기분 좋은 음악 ' & < >",description:'직접 만든 목록',isPublic:false});assert.equal(made.status,200);const id=made.value.id;
  assert.equal((await b.call('/api/playlist?id='+id)).status,404);
  assert.equal((await b.call('/api/playlist',{action:'edit',id,title:'변경',description:'',isPublic:true})).status,404);
  await a.call('/api/playlist',{action:'edit',id,title:'수정한 제목',description:'설명',isPublic:true});
  for(const songId of [first,second])assert.equal((await a.call('/api/playlist',{action:'add',id,songId})).status,200);
  assert.equal((await a.call('/api/playlist',{action:'add',id,songId:first})).status,400);
  assert.equal((await a.call('/api/playlist',{action:'move',id,songId:second,direction:-1})).status,200);
  assert.equal((await a.call('/api/playlist?id='+id)).value.songs[0].id,second);
  await b.call('/api/playlist',{action:'like',id,value:true});assert.equal((await a.call('/api/state')).value.playlists[0].likes,1);
  await a.call('/api/favorite',{id:first,value:true});assert.deepEqual((await a.call('/api/state')).value.favorites,[first]);assert.deepEqual((await b.call('/api/state')).value.favorites,[]);
  await a.call('/api/playlist',{action:'remove',id,songId:first});assert.equal((await a.call('/api/playlist?id='+id)).value.songs.length,1);
  await a.call('/api/playlist',{action:'delete',id});assert.equal((await a.call('/api/state')).value.playlists.length,0);
  assert.equal((await env.DB.prepare('SELECT count(*) n FROM web_playlist_likes').first()).n,0);
  assert.equal((await env.DB.prepare('SELECT count(*) n FROM web_tracks').first()).n,150);
});

test('mock Plus is idempotent and private; cancel restores the free grade without charging money',async()=>{
  const env=await setup(),a=new Browser(env),b=new Browser(env);await a.call('/api/state');await b.call('/api/state');
  const requestId=crypto.randomUUID();assert.equal((await a.call('/api/pass')).value.active,false);
  for(let i=0;i<2;i++)assert.equal((await a.call('/api/membership',{action:'purchase',requestId})).status,200);
  assert.equal((await env.DB.prepare('SELECT count(*) n FROM web_orders').first()).n,1);
  assert.equal((await a.call('/api/pass')).value.active,true);assert.equal((await b.call('/api/pass')).value.active,false);
  assert.equal((await b.call('/api/membership',{action:'purchase',requestId})).status,409);
  assert.equal((await a.call('/api/membership',{action:'cancel'})).value.active,false);
  assert.equal((await a.call('/api/membership',{action:'cancel'})).status,400);
});

test('uploads never create cloud tracks; missing CSRF and invalid values cannot change data',async()=>{
  const env=await setup(),a=new Browser(env);await a.call('/api/state');
  assert.equal((await a.call('/api/upload',{title:'저장하지 않는 업로드'})).status,400);
  assert.equal((await a.call('/api/favorite',{id:-1,value:true})).status,400);
  assert.equal((await a.call('/api/playlist',{action:'create',title:' ',description:'',isPublic:false})).status,400);
  const request=new Request('https://api.example/api/playlist',{method:'POST',headers:{Origin:origin,Authorization:'Bearer '+a.token,'Content-Type':'application/json'},body:JSON.stringify({action:'create',title:'실행 금지',isPublic:false})});
  assert.equal((await cloudApi(request,env)).status,403);
  assert.equal((await env.DB.prepare('SELECT count(*) n FROM web_tracks').first()).n,150);
  assert.equal((await env.DB.prepare('SELECT count(*) n FROM web_playlists').first()).n,0);
});

test('album facts and the corrected original video are returned from cloud storage',async()=>{
  const env=await setup(),a=new Browser(env);await a.call('/api/state');
  const original=source.tracks.find(t=>t.id===1602290711);assert.ok(original);
  const play=await a.call('/api/play?id='+original.id);assert.equal(play.value.video.videoId,'JJx_WQXOeK0');assert.equal(play.value.track.seconds,207);
  const album=await a.call('/api/album?id='+original.id);assert.ok(album.value.credits.length);assert.ok(album.value.releaseDate);
});
