const assets = __MUSE_ASSETS__;
__MUSE_CLOUD_API__
const assetHeaders={
  'Cache-Control':'no-store',
  'X-Content-Type-Options':'nosniff',
  'Referrer-Policy':'strict-origin-when-cross-origin',
  'Content-Security-Policy':"default-src 'self'; script-src 'self' https://www.youtube.com https://s.ytimg.com; style-src 'self' 'unsafe-inline'; img-src 'self' https: data:; frame-src https://www.youtube.com https://www.youtube-nocookie.com; connect-src 'self' https://*.youtube.com https://*.google.com https://*.googlevideo.com; media-src 'self' blob:; frame-ancestors 'none'; base-uri 'none'; form-action 'self'"
};
export default {
  async fetch(request,env){
    const url=new URL(request.url);
    if(url.pathname.startsWith('/api/')||url.pathname==='/__muse/seed')return cloudApi(request,env);
    const path=url.pathname==='/'?'/index.html':url.pathname;
    if(request.method!=='GET'||!Object.hasOwn(assets,path))return new Response('Not found',{status:404});
    const entry=assets[path];return new Response(entry.body,{headers:{...assetHeaders,'Content-Type':entry.type}});
  }
};
