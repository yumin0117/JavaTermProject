const assets = __MUSE_ASSETS__;
const headers = {
  'Cache-Control':'no-store',
  'X-Content-Type-Options':'nosniff',
  'Referrer-Policy':'strict-origin-when-cross-origin',
  'Content-Security-Policy':"default-src 'self'; script-src 'self' https://www.youtube.com https://s.ytimg.com; style-src 'self' 'unsafe-inline'; img-src 'self' https: data:; frame-src https://www.youtube.com https://www.youtube-nocookie.com; connect-src 'self' https://*.youtube.com https://*.google.com https://*.googlevideo.com; media-src 'self' blob:; frame-ancestors 'none'; base-uri 'none'; form-action 'self'"
};
const reply = (value,status=200) => new Response(JSON.stringify(value),{status,headers:{...headers,'Content-Type':'application/json; charset=utf-8'}});
export default {
  async fetch(request,env){
    const url=new URL(request.url);
    if(url.pathname==='/__muse/connect'){
      if(request.method!=='POST')return reply({error:'Not found'},404);
      if(!env.MUSE_GATEWAY_SECRET || request.headers.get('X-Muse-Gateway')!==env.MUSE_GATEWAY_SECRET)return reply({error:'Forbidden'},403);
      try{
        const text=await request.text();if(text.length>2000)return reply({error:'Invalid origin'},400);
        const body=JSON.parse(text),origin=new URL(body.origin);
        if(origin.protocol!=='https:'||! /^[a-z0-9-]+\.trycloudflare\.com$/.test(origin.hostname)||origin.username||origin.password||origin.port||origin.pathname!=='/'||origin.search||origin.hash)return reply({error:'Invalid origin'},400);
        await env.DB.prepare("INSERT INTO muse_runtime(name,value,updated_at) VALUES('backend',?,CURRENT_TIMESTAMP) ON CONFLICT(name) DO UPDATE SET value=excluded.value,updated_at=CURRENT_TIMESTAMP").bind(origin.origin).run();
        return reply({ok:true});
      }catch{return reply({error:'Connection registration failed'},500);}
    }
    if(url.pathname.startsWith('/api/')){
      try{
        const runtime=await env.DB.prepare("SELECT value FROM muse_runtime WHERE name='backend'").first();
        if(!runtime?.value)return reply({error:'현재 음악 서버가 꺼져 있어요. 서버가 켜진 뒤 다시 이용해 주세요.'},503);
        const outgoing=new Headers();
        for(const name of ['Content-Type','Range','X-Muse-Token','X-Muse-Metadata','Origin']){const value=request.headers.get(name);if(value)outgoing.set(name,value);}
        const cookie=request.headers.get('Cookie')?.split(';').map(p=>p.trim()).find(p=>/^muse_browser=[a-f0-9]{64}$/.test(p));
        if(cookie)outgoing.set('Cookie',cookie);
        outgoing.set('X-Muse-Gateway',env.MUSE_GATEWAY_SECRET);
        outgoing.set('X-Muse-Client-IP',request.headers.get('CF-Connecting-IP')||'unknown');
        const response=await fetch(runtime.value+url.pathname+url.search,{method:request.method,headers:outgoing,body:['GET','HEAD'].includes(request.method)?undefined:request.body,redirect:'manual'});
        const type=response.headers.get('Content-Type')||'';
        if(!type.startsWith('application/json')&&!type.startsWith('audio/'))return reply({error:'음악 서버와 연결할 수 없어요. 잠시 후 다시 시도해 주세요.'},503);
        const result=new Headers(response.headers);result.set('Cache-Control','no-store');
        return new Response(response.body,{status:response.status,headers:result});
      }catch{return reply({error:'음악 서버와 연결할 수 없어요. 서버를 켠 뒤 다시 시도해 주세요.'},503);}
    }
    const path=url.pathname==='/'?'/index.html':url.pathname;
    if(request.method!=='GET'||!Object.hasOwn(assets,path))return reply({error:'Not found'},404);
    const entry=assets[path];return new Response(entry.body,{headers:{...headers,'Content-Type':entry.type}});
  }
};
