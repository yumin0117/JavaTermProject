class ApiError extends Error {
  constructor(status,message){super(message);this.status=status;}
}
const fail=(status,message)=>{throw new ApiError(status,message);};
const integer=value=>{const n=Number(value);if(!Number.isSafeInteger(n)||n<=0)fail(400,'번호를 확인해 주세요.');return n;};
const field=(body,key,max,required=false)=>{const value=body[key]??'';if(typeof value!=='string')fail(400,'입력 내용을 확인해 주세요.');const text=value.trim();if((required&&!text)||text.length>max)fail(400,'필수 입력과 글자 수를 확인해 주세요.');return text;};
const checked=value=>{if(typeof value!=='boolean')fail(400,'선택 값을 확인해 주세요.');return value;};
const hash=async value=>Array.from(new Uint8Array(await crypto.subtle.digest('SHA-256',new TextEncoder().encode(value))),n=>n.toString(16).padStart(2,'0')).join('');
const nonce=()=>Array.from(crypto.getRandomValues(new Uint8Array(32)),n=>n.toString(16).padStart(2,'0')).join('');
const one=(db,sql,...args)=>db.prepare(sql).bind(...args).first();
const all=async(db,sql,...args)=>(await db.prepare(sql).bind(...args).all()).results;
const run=(db,sql,...args)=>db.prepare(sql).bind(...args).run();
const changed=result=>Number(result.meta?.changes||0)>0;
const allowedOrigins=new Set(['https://yumin0117.github.io','https://muse-yumin-2601110285.yuminkim9815.chatgpt.site','http://localhost:8787','http://127.0.0.1:8787']);

function response(request,value,status=200){
  const origin=request.headers.get('Origin');
  const headers={'Content-Type':'application/json; charset=utf-8','Cache-Control':'no-store','X-Content-Type-Options':'nosniff','Vary':'Origin'};
  if(origin&&allowedOrigins.has(origin))headers['Access-Control-Allow-Origin']=origin;
  headers['Access-Control-Allow-Methods']='GET, POST, OPTIONS';
  headers['Access-Control-Allow-Headers']='Content-Type, Authorization, X-Muse-Token, X-Muse-Metadata';
  headers['Access-Control-Max-Age']='600';
  return new Response(status===204?null:JSON.stringify(value),{status,headers});
}

async function bodyOf(request){
  const text=await request.text();if(text.length>32768)fail(413,'입력 내용이 너무 길어요.');
  try{const body=JSON.parse(text);if(!body||typeof body!=='object'||Array.isArray(body))throw Error();return body;}catch{fail(400,'입력 내용을 확인해 주세요.');}
}

async function session(request,db){
  const raw=request.headers.get('Authorization')?.match(/^Bearer ([a-f0-9]{64})$/)?.[1];
  if(raw){const member=await one(db,'SELECT id FROM web_members WHERE session_hash=?',await hash(raw));if(!member)fail(401,'보관함 연결이 만료되었어요. 페이지를 새로고침해 주세요.');return {id:member.id,csrf:await hash('csrf:'+raw)};}
  if(request.method!=='GET'||new URL(request.url).pathname!=='/api/state')fail(401,'보관함을 먼저 열어 주세요.');
  const count=await one(db,'SELECT count(*) count FROM web_members');if(count.count>=10000)fail(429,'잠시 후 다시 접속해 주세요.');
  const token=nonce(),id=crypto.randomUUID();
  await run(db,'INSERT INTO web_members(id,session_hash) VALUES(?,?)',id,await hash(token));
  return {id,csrf:await hash('csrf:'+token),sessionToken:token};
}

async function pass(db,member){
  const result=await one(db,"SELECT MAX(valid_until) expiresAt,strftime('%Y-%m-%dT%H:%M:%fZ','now') databaseNow FROM web_orders WHERE member_id=? AND status='PAID'",member);
  const remaining=result.expiresAt?Math.max(0,Math.floor((Date.parse(result.expiresAt)-Date.parse(result.databaseNow))/1000)):0;
  return {active:remaining>0,remainingSeconds:remaining,expiresAt:result.expiresAt||''};
}

const playlistSelect="SELECT p.*, (SELECT count(*) FROM web_playlist_likes l WHERE l.playlist_id=p.id) likes, EXISTS(SELECT 1 FROM web_playlist_likes l WHERE l.playlist_id=p.id AND l.member_id=?) liked FROM web_playlists p ";
const playlistObject=p=>({id:p.id,title:p.title,description:p.description,isPublic:!!p.is_public,owner:p.member_id,nickname:'나의 보관함',createdAt:p.created_at,likes:p.likes||0,liked:!!p.liked});
const trackObject=t=>({id:t.id,title:t.title,artists:t.artists,album:t.album,genre:t.genre||'',seconds:t.seconds,coverUrl:t.cover_url,hasAudio:false});
async function track(db,id){const row=await one(db,'SELECT * FROM web_tracks WHERE id=?',id);if(!row)fail(404,'곡을 찾을 수 없어요.');return row;}
async function owner(db,member,id){const row=await one(db,'SELECT * FROM web_playlists WHERE id=? AND member_id=?',id,member);if(!row)fail(404,'본인이 만든 플레이리스트만 변경할 수 있어요.');return row;}

async function seed(request,env){
  if(request.method!=='POST'||!env.MUSE_GATEWAY_SECRET||request.headers.get('X-Muse-Gateway')!==env.MUSE_GATEWAY_SECRET)fail(403,'Forbidden');
  const text=await request.text();if(text.length>1000000)fail(413,'Seed too large');
  const data=JSON.parse(text);if(!Array.isArray(data.tracks)||data.tracks.length>20)fail(400,'Up to 20 tracks per request');
  const statements=data.tracks.map(t=>{
    integer(t.id);if(!t.title||!t.artists||!t.albumDetail||!t.video?.videoId?.match(/^[a-zA-Z0-9_-]{11}$/))fail(400,'Invalid public metadata');
    const values=[t.id,t.title,t.artists,t.album,t.genre||'',Math.max(0,t.seconds||0),t.coverUrl||null,t.sortOrder,JSON.stringify(t.albumDetail),JSON.stringify(t.video)];
    if(values.some(v=>typeof v==='string'&&(v.includes('local-audio/')||v.includes('member.secret'))))fail(400,'Private metadata is forbidden');
    return env.DB.prepare('INSERT INTO web_tracks(id,title,artists,album,genre,seconds,cover_url,sort_order,album_json,video_json) VALUES(?,?,?,?,?,?,?,?,?,?) ON CONFLICT(id) DO UPDATE SET title=excluded.title,artists=excluded.artists,album=excluded.album,genre=excluded.genre,seconds=excluded.seconds,cover_url=excluded.cover_url,sort_order=excluded.sort_order,album_json=excluded.album_json,video_json=excluded.video_json').bind(...values);
  });
  if(statements.length)await env.DB.batch(statements);
  return response(request,{ok:true,count:data.tracks.length});
}

export async function cloudApi(request,env){
  try{
    const url=new URL(request.url),path=url.pathname,origin=request.headers.get('Origin'),db=env.DB;
    if(origin&&!allowedOrigins.has(origin))fail(403,'허용되지 않은 요청입니다.');
    if(path==='/__muse/seed')return await seed(request,env);
    if(request.method==='OPTIONS')return response(request,null,204);
    if(path==='/api/health'&&request.method==='GET')return response(request,{application:'muse',backend:'cloud',database:'Cloudflare D1',localServerRequired:false,catalogCount:(await one(db,'SELECT count(*) count FROM web_tracks')).count});
    if(!['GET','POST'].includes(request.method))fail(405,'지원하지 않는 요청입니다.');
    const user=await session(request,db);
    if(request.method==='POST'&&request.headers.get('X-Muse-Token')!==user.csrf)fail(403,'페이지를 새로고침한 뒤 다시 시도해 주세요.');
    if(request.method==='GET'){
      const id=()=>integer(url.searchParams.get('id'));
      if(path==='/api/state'){
        const tracks=(await all(db,'SELECT id,title,artists,album,genre,seconds,cover_url FROM web_tracks ORDER BY sort_order,id')).map(trackObject);
        const mine=await all(db,playlistSelect+'WHERE p.member_id=? ORDER BY p.created_at DESC,p.id DESC',user.id,user.id);
        const shared=await all(db,playlistSelect+'WHERE p.is_public=1 AND p.member_id<>? ORDER BY p.created_at DESC,p.id DESC',user.id,user.id);
        return response(request,{backend:'cloud',tracks,favorites:(await all(db,'SELECT song_id FROM web_favorites WHERE member_id=?',user.id)).map(r=>r.song_id),playlists:mine.map(playlistObject),publicPlaylists:shared.map(playlistObject),pass:await pass(db,user.id),nickname:'나의 보관함',csrfToken:user.csrf,...(user.sessionToken?{sessionToken:user.sessionToken}:{})});
      }
      if(path==='/api/pass')return response(request,await pass(db,user.id));
      if(path==='/api/album')return response(request,JSON.parse((await track(db,id())).album_json));
      if(path==='/api/play'){const t=await track(db,id());return response(request,{track:trackObject(t),video:JSON.parse(t.video_json),pass:await pass(db,user.id)});}
      if(path==='/api/playlist'){
        const p=await one(db,playlistSelect+'WHERE p.id=? AND(p.member_id=? OR p.is_public=1)',user.id,id(),user.id);if(!p)fail(404,'조회할 수 없는 플레이리스트입니다.');
        const songs=await all(db,'SELECT t.*,s.play_order FROM web_playlist_songs s JOIN web_tracks t ON t.id=s.song_id WHERE s.playlist_id=? ORDER BY s.play_order,t.id',p.id);
        return response(request,{playlist:playlistObject(p),songs:songs.map(t=>({...trackObject(t),order:t.play_order}))});
      }
      fail(404,'요청을 찾을 수 없어요.');
    }
    if(path==='/api/upload')fail(400,'웹 업로드는 현재 탭에서만 임시 재생하며 DB에 저장하지 않습니다.');
    const body=await bodyOf(request),id=()=>integer(body.id);
    if(path==='/api/favorite'){
      const song=id();await track(db,song);const value=checked(body.value);
      if(value)await run(db,'INSERT OR IGNORE INTO web_favorites(member_id,song_id) VALUES(?,?)',user.id,song);
      else await run(db,'DELETE FROM web_favorites WHERE member_id=? AND song_id=?',user.id,song);
    }else if(path==='/api/playlist'){
      const action=field(body,'action',15,true);
      if(action==='create'){
        const count=await one(db,'SELECT count(*) count FROM web_playlists WHERE member_id=?',user.id);if(count.count>=100)fail(400,'플레이리스트는 100개까지 만들 수 있어요.');
        const result=await run(db,'INSERT INTO web_playlists(member_id,title,description,is_public) VALUES(?,?,?,?)',user.id,field(body,'title',150,true),field(body,'description',1000),checked(body.isPublic)?1:0);
        return response(request,{id:result.meta.last_row_id});
      }
      if(action==='like'){
        const p=await one(db,'SELECT id FROM web_playlists WHERE id=? AND is_public=1',id());if(!p)fail(404,'공개 플레이리스트를 찾을 수 없어요.');
        if(checked(body.value))await run(db,'INSERT OR IGNORE INTO web_playlist_likes(member_id,playlist_id) VALUES(?,?)',user.id,id());
        else await run(db,'DELETE FROM web_playlist_likes WHERE member_id=? AND playlist_id=?',user.id,id());
      }else{
        const p=await owner(db,user.id,id());
        if(action==='edit')await run(db,'UPDATE web_playlists SET title=?,description=?,is_public=?,revision=revision+1 WHERE id=? AND member_id=?',field(body,'title',150,true),field(body,'description',1000),checked(body.isPublic)?1:0,p.id,user.id);
        else if(action==='delete')await run(db,'DELETE FROM web_playlists WHERE id=? AND member_id=?',p.id,user.id);
        else if(action==='add'){
          const song=integer(body.songId);await track(db,song);
          const result=await run(db,'INSERT OR IGNORE INTO web_playlist_songs(playlist_id,song_id,play_order) SELECT ?,?,COALESCE(MAX(play_order),0)+1 FROM web_playlist_songs WHERE playlist_id=?',p.id,song,p.id);
          if(!changed(result))fail(400,'이미 추가한 곡입니다.');
        }else if(action==='remove')await run(db,'DELETE FROM web_playlist_songs WHERE playlist_id=? AND song_id=?',p.id,integer(body.songId));
        else if(action==='move'){
          const direction=Number(body.direction);if(![-1,1].includes(direction))fail(400,'이동 방향을 확인해 주세요.');
          const songs=await all(db,'SELECT song_id,play_order FROM web_playlist_songs WHERE playlist_id=? ORDER BY play_order',p.id);
          const index=songs.findIndex(s=>s.song_id===integer(body.songId)),other=index+direction;
          if(index<0)fail(404,'목록에서 곡을 찾을 수 없어요.');
          if(other>=0&&other<songs.length){
            const a=songs[index],b=songs[other],temp=Math.max(...songs.map(s=>s.play_order))+1,op=crypto.randomUUID();
            const condition=' AND EXISTS(SELECT 1 FROM web_playlists WHERE id=? AND operation_token=?)';
            const results=await db.batch([
              db.prepare('UPDATE web_playlists SET operation_token=?,revision=revision+1 WHERE id=? AND member_id=? AND revision=?').bind(op,p.id,user.id,p.revision),
              db.prepare('UPDATE web_playlist_songs SET play_order=? WHERE playlist_id=? AND song_id=?'+condition).bind(temp,p.id,a.song_id,p.id,op),
              db.prepare('UPDATE web_playlist_songs SET play_order=? WHERE playlist_id=? AND song_id=?'+condition).bind(a.play_order,p.id,b.song_id,p.id,op),
              db.prepare('UPDATE web_playlist_songs SET play_order=? WHERE playlist_id=? AND song_id=?'+condition).bind(b.play_order,p.id,a.song_id,p.id,op),
              db.prepare('UPDATE web_playlists SET operation_token=NULL WHERE id=? AND operation_token=?').bind(p.id,op)
            ]);
            if(!changed(results[0]))fail(409,'목록이 바뀌었어요. 다시 열고 이동해 주세요.');
          }
        }else fail(400,'목록 작업을 확인해 주세요.');
      }
    }else if(path==='/api/membership'){
      const action=field(body,'action',12,true);
      if(action==='purchase'){
        const requestId=field(body,'requestId',36,true);if(!/^[a-f0-9]{8}-[a-f0-9]{4}-4[a-f0-9]{3}-[89ab][a-f0-9]{3}-[a-f0-9]{12}$/i.test(requestId))fail(400,'모의 구매 요청을 확인해 주세요.');
        await run(db,"INSERT OR IGNORE INTO web_orders(id,member_id,valid_until,status) VALUES(?,?,strftime('%Y-%m-%dT%H:%M:%fZ',MAX(COALESCE((SELECT MAX(valid_until) FROM web_orders WHERE member_id=? AND status='PAID'),'1970-01-01T00:00:00.000Z'),strftime('%Y-%m-%dT%H:%M:%fZ','now')),'+30 days'),'PAID')",requestId,user.id,user.id);
        const order=await one(db,'SELECT member_id FROM web_orders WHERE id=?',requestId);if(order.member_id!==user.id)fail(409,'모의 구매 요청이 일치하지 않아요.');
      }else if(action==='cancel'){
        const result=await run(db,"UPDATE web_orders SET status='CANCELLED' WHERE id=(SELECT id FROM web_orders WHERE member_id=? AND status='PAID' ORDER BY valid_until DESC,created_at DESC,id DESC LIMIT 1)",user.id);
        if(!changed(result))fail(400,'취소할 모의 이용권이 없어요.');
      }else fail(400,'이용권 작업을 확인해 주세요.');
      return response(request,await pass(db,user.id));
    }else fail(404,'요청을 찾을 수 없어요.');
    return response(request,{ok:true});
  }catch(error){
    if(!(error instanceof ApiError))console.error('muse cloud:',error.name);
    return response(request,{error:error instanceof ApiError?error.message:'요청을 저장하지 못했어요. 잠시 후 다시 시도해 주세요.'},error instanceof ApiError?error.status:500);
  }
}
