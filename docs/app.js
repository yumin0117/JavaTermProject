'use strict';
const $ = s => document.querySelector(s);
const esc = value => String(value ?? '').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const paths = {
  home:'M3 10l9-7 9 7M5 9v12h5v-7h4v7h5V9',music:'M9 18V5l12-2v13M9 8l12-2M9 18c0 2-2 3-4 3s-3-1-3-2 2-3 4-3 3 1 3 2M21 16c0 2-2 3-4 3s-3-1-3-2 2-3 4-3 3 1 3 2',
  star:'M12 3l2.8 5.8 6.4.9-4.6 4.5 1.1 6.3-5.7-3-5.7 3 1.1-6.3-4.6-4.5 6.4-.9z',list:'M8 5h13M8 11h13M8 17h8M3 5h.1M3 11h.1M3 17h.1',globe:'M21 12a9 9 0 1 1-18 0 9 9 0 0 1 18 0M3 12h18M12 3c5 5 5 13 0 18-5-5-5-13 0-18',
  plus:'M12 5v14M5 12h14',search:'M16 16l5 5M18 10a8 8 0 1 1-16 0 8 8 0 0 1 16 0',upload:'M12 16V3M7 8l5-5 5 5M4 15v6h16v-6',close:'M6 6l12 12M18 6 6 18',
  play:'M8 4l13 8-13 8z',pause:'M6 4h4v16H6zM14 4h4v16h-4z',previous:'M5 5v14M19 5 7 12l12 7z',next:'M19 5v14M5 5l12 7-12 7z',shuffle:'M3 7h3l12 12h3M17 15l4 4-4 4M3 19h3l4-4M14 9l4-4h3M17 1l4 4-4 4',
  repeat:'M4 9V6h15l-3-3M20 15v3H5l3 3M19 6l-3 3M5 18l3-3',volume:'M4 9h4l5-4v14l-5-4H4zM17 8c2 2 2 6 0 8M20 5c4 4 4 10 0 14',edit:'M4 20l4-1 12-12-4-4L4 15zM13 6l4 4',trash:'M3 6h18M9 6V3h6v3M6 6l1 15h10l1-15M10 10v7M14 10v7',up:'M6 15l6-6 6 6',down:'M6 9l6 6 6-6',headphones:'M4 14v-3a8 8 0 0 1 16 0v3M4 12H2v8h5v-8zM20 12h2v8h-5v-8z',heart:'M20 5c-3-3-7-1-8 1-1-2-5-4-8-1-4 4 2 10 8 15 6-5 12-11 8-15z'
};
const icon = name => `<svg viewBox="0 0 24 24" aria-hidden="true"><path d="${paths[name] || paths.music}"></path></svg>`;
document.querySelectorAll('[data-icon]').forEach(el=>el.innerHTML=icon(el.dataset.icon));
const app = {state:null,view:'home',filter:'all',query:'',visible:[],detail:null,current:null,kind:null,csrf:'',premiumUntil:0,repeat:'all',shuffle:false,order:[],original:[],index:-1,generation:0,endHandled:false,limited:false,playing:false};
const API_BASE=document.querySelector('meta[name="muse-api"]')?.content?.trim()||location.origin;
const SESSION_KEY='muse.JavaTermProject.cloud.session';
let sessionToken='';try{sessionToken=localStorage.getItem(SESSION_KEY)||'';}catch{}
const cloudMode=()=>app.state?.backend==='cloud';
app.tempTracks=[];app.tempFavorites=new Set();app.tempAlbums={};app.tempPlaylistSongs={};
const audio = $('#audio');
let yt = null, ytReady = null, toastTimer, queryTimer;
const trackById = id => app.state?.tracks.find(t=>t.id===Number(id));
const favorite = id => app.state?.favorites.includes(Number(id));
const premium = () => performance.now()<app.premiumUntil;
const secondsText = n => Number.isFinite(n) && n>=0 ? `${Math.floor(n/60)}:${String(Math.floor(n%60)).padStart(2,'0')}` : '0:00';
function notify(message,error=false){clearTimeout(toastTimer);$('#toast').textContent=message;$('#toast').classList.toggle('error',error);$('#toast').hidden=false;toastTimer=setTimeout(()=>$('#toast').hidden=true,error?7000:2800);}
async function api(path,body,options={}){
  const init={credentials:new URL(API_BASE).origin===location.origin?'same-origin':'omit',...options};
  init.headers={...init.headers};if(sessionToken)init.headers.Authorization='Bearer '+sessionToken;
  if(body!==undefined){init.method='POST';init.headers={'Content-Type':'application/json','X-Muse-Token':app.csrf,...init.headers};init.body=JSON.stringify(body);}
  const url=new URL(path,API_BASE).href;
  let response=await fetch(url,init),result=await response.json().catch(()=>({error:'서버 응답을 확인할 수 없어요. 잠시 후 다시 시도해 주세요.'}));
  if(response.status===401&&path==='/api/state'&&sessionToken){sessionToken='';try{localStorage.removeItem(SESSION_KEY);}catch{}delete init.headers.Authorization;response=await fetch(url,init);result=await response.json();}
  if(!response.ok)throw new Error(result.error||'요청을 완료하지 못했어요.');
  if(result.sessionToken){sessionToken=result.sessionToken;try{localStorage.setItem(SESSION_KEY,sessionToken);}catch{}}
  return result;
}
function art(track,cls=''){
  return track?.coverUrl && /^https:\/\//.test(track.coverUrl) ? `<img class="${cls}" src="${esc(track.coverUrl)}" alt="${esc(track.album||track.title)} 앨범 커버" loading="lazy" referrerpolicy="no-referrer">` : `<div class="cover-fallback ${cls}">${icon('music')}</div>`;
}
document.addEventListener('error',e=>{if(e.target instanceof HTMLImageElement){const box=document.createElement('div');box.className='cover-fallback';box.innerHTML=icon('music');e.target.replaceWith(box);}},true);
function star(id){return `<button class="icon-button star ${favorite(id)?'active':''}" data-act="star" data-id="${id}" aria-label="${favorite(id)?'즐겨찾기 해제':'즐겨찾기'}" aria-pressed="${favorite(id)}">${icon('star')}</button>`;}
function empty(title,text,button=''){return `<div class="empty">${icon('headphones')}<h2>${esc(title)}</h2><p>${esc(text)}</p>${button}</div>`;}
function rows(tracks,{playlist=false,owner=false,context='list'}={}){
  return `<div class="table-scroll"><table class="song-table"><thead><tr><th class="rank">#</th><th>곡 / 가수</th><th class="album-cell">앨범</th><th></th></tr></thead><tbody>${tracks.map((t,i)=>`<tr class="${app.current?.id===t.id?'current':''}"><td class="rank">${i+1}</td><td><div class="song-cell"><button class="art-button" data-act="album" data-id="${t.id}" aria-label="${esc(t.album)} 앨범 정보">${art(t)}</button><button class="track-text" data-act="play" data-id="${t.id}" data-context="${context}"><strong>${esc(t.title)}</strong><small>${esc(t.artists)}</small></button></div></td><td class="album-cell">${esc(t.album)}</td><td><div class="row-buttons"><button class="icon-button row-play" data-act="play" data-id="${t.id}" data-context="${context}" aria-label="${esc(t.title)} 재생">${icon('play')}</button>${owner?`<button class="icon-button reorder" data-act="move-up" data-id="${t.id}" aria-label="위로 이동">${icon('up')}</button><button class="icon-button reorder" data-act="move-down" data-id="${t.id}" aria-label="아래로 이동">${icon('down')}</button><button class="icon-button" data-act="remove" data-id="${t.id}" aria-label="목록에서 곡 제거">${icon('trash')}</button>`:`<button class="icon-button" data-act="add" data-id="${t.id}" aria-label="플레이리스트에 담기">${icon('plus')}</button>`}${star(t.id)}</div></td></tr>`).join('')}</tbody></table></div>`;
}
function card(t){return `<article class="song-card"><button class="art-card" data-act="album" data-id="${t.id}" aria-label="${esc(t.album)} 앨범 정보">${art(t)}<span class="card-play" data-act="play" data-id="${t.id}">${icon('play')}</span></button><h3>${esc(t.title)}</h3><p>${esc(t.artists)}</p></article>`;}
function renderHome(){
  const tracks=app.state.tracks;
  app.visible=tracks;
  $('#content').innerHTML=`<div class="section-head"><div><h1>오늘, 어떤 음악을 들을까요?</h1><p>좋아하는 음악이 모이는 곳, muse.</p></div></div><section class="hero"><div><span class="eyebrow">YOUR DAILY SOUNDTRACK</span><h2>좋아하는 음악을<br>한곳에 모아보세요.</h2><p>당신의 취향으로 완성하는 플레이리스트.</p><button class="button" data-view="library">음악 보관함 열기</button></div><div class="hero-art">${tracks.slice(0,4).map(t=>art(t)).join('')}</div></section><div class="section-label"><h2>지금 만나볼 음악</h2><button class="text-button" data-view="library">전체 보기</button></div><div class="song-grid">${tracks.slice(0,6).map(card).join('')}</div><div class="section-label"><h2>취향이 쌓이는 플레이리스트</h2><button class="text-button" data-view="playlists">내 목록 보기</button></div>${app.state.playlists.length?playlistCards(app.state.playlists.slice(0,3),true):empty('첫 플레이리스트를 만들어 보세요','좋아하는 곡을 담아 나만의 분위기를 완성해 보세요.','<button class="button secondary" data-act="new-list">새 플레이리스트</button>')}`;
}
function renderLibrary(){
  const isFav=app.view==='favorites';
  const q=app.query.toLocaleLowerCase();
  const tracks=app.state.tracks.filter(t=>(!isFav||favorite(t.id))&&(app.filter!=='favorites'||favorite(t.id))&&(app.filter!=='audio'||t.hasAudio)&&(!q||`${t.title} ${t.artists} ${t.album}`.toLocaleLowerCase().includes(q)));
  app.visible=tracks;
  $('#content').innerHTML=`<div class="section-head"><div><h1>${isFav?'즐겨찾기 곡':'음악 보관함'}</h1><p>${isFav?'마음에 든 음악을 별로 모아두세요.':'앨범 커버를 눌러 자세히 살펴보고, 좋아하는 곡을 모아보세요.'}</p></div></div>${!isFav?`<div class="pills"><button class="pill ${app.filter==='all'?'active':''}" data-filter="all">전체</button><button class="pill ${app.filter==='favorites'?'active':''}" data-filter="favorites">즐겨찾기</button><button class="pill ${app.filter==='audio'?'active':''}" data-filter="audio">내가 올린 음악</button></div>`:''}<div class="section-head"><h2>${isFav?'좋아하는 곡':'모든 곡'} <span class="count">${tracks.length}</span></h2><button class="button secondary small" data-act="play-all" ${!tracks.length?'disabled':''}>${icon('play')}전체 재생</button></div>${tracks.length?rows(tracks):empty('아직 음악이 없어요',q?'다른 검색어로 찾아보세요.':'마음에 드는 곡의 별을 누르거나 음악을 올려 보세요.')}`;
}
function playlistCards(lists,own){return `<div class="playlist-grid">${lists.map(p=>`<article class="playlist-card"><div class="playlist-art">${icon('music')}</div><h3>${esc(p.title)}<span class="badge">${p.isPublic?'공개':'나만'}</span></h3><p>${esc(p.description||'좋아하는 음악을 담은 플레이리스트')}</p><div class="actions"><button class="button primary small" data-act="open-list" data-id="${p.id}">열기</button><button class="button secondary small" data-act="play-list" data-id="${p.id}">재생</button>${own?`<button class="icon-button" data-act="edit-list" data-id="${p.id}" aria-label="플레이리스트 수정">${icon('edit')}</button><button class="icon-button" data-act="delete-list" data-id="${p.id}" aria-label="플레이리스트 삭제">${icon('trash')}</button>`:`<button class="icon-button ${p.liked?'active':''}" data-act="like-list" data-id="${p.id}" aria-label="공개 목록 좋아요">${icon('heart')}</button>`}</div></article>`).join('')}</div>`;}
function renderPlaylists(){const own=app.view==='playlists',lists=own?app.state.playlists:app.state.publicPlaylists;$('#content').innerHTML=`<div class="section-head"><div><h1>${own?'내 플레이리스트':'공개 플레이리스트'}</h1><p>${own?'좋아하는 음악으로 채우는 나만의 공간.':'다른 취향에서 새로운 음악을 발견해 보세요.'}</p></div>${own?'<button class="button primary" data-act="new-list">새 플레이리스트</button>':''}</div>${lists.length?playlistCards(lists,own):empty(own?'아직 플레이리스트가 없어요':'공개된 플레이리스트가 없어요',own?'새 플레이리스트를 만들고 음악을 담아 보세요.':'내 목록을 공개하여 취향을 나눠 보세요.')}`;}
async function openPlaylist(id,play=false){
  app.detail=await api(`/api/playlist?id=${id}`);
  if(cloudMode())app.detail.songs.push(...(app.tempPlaylistSongs[id]||[]).map(trackById).filter(Boolean));
  const tracks=app.detail.songs.map(s=>trackById(s.id)||{...s,coverUrl:null,hasAudio:false});
  app.visible=tracks;
  if(play){if(!tracks.length)return notify('먼저 플레이리스트에 곡을 담아 주세요.');startFrom(tracks[0].id);return;}
  navigate('detail',false);
}
function renderDetail(){
  const p=app.detail.playlist,own=app.state.playlists.some(x=>x.id===p.id);
  app.visible=app.detail.songs.map(s=>trackById(s.id)||{...s,coverUrl:null,hasAudio:false});
  $('#content').innerHTML=`<div class="playlist-banner"><div class="playlist-art">${icon('music')}</div><div><span class="eyebrow">${p.isPublic?'PUBLIC PLAYLIST':'MY PLAYLIST'}</span><h1>${esc(p.title)}</h1><p>${esc(p.description||'좋아하는 음악을 모아두는 곳')} · ${app.visible.length}곡</p><div class="actions"><button class="button primary" data-act="play-all" ${!app.visible.length?'disabled':''}>${icon('play')}전체 재생</button>${own?`<button class="button secondary" data-act="edit-list" data-id="${p.id}">목록 수정</button><button class="button secondary" data-view="library">곡 담으러 가기</button>`:''}</div></div></div>${app.visible.length?rows(app.visible,{playlist:true,owner:own}):empty('음악을 담아 보세요','보관함의 + 버튼을 눌러 이 목록에 곡을 추가할 수 있어요.')}`;
}
function render(){if(!app.state)return;document.querySelectorAll('.nav-item[data-view]').forEach(b=>b.classList.toggle('active',b.dataset.view===app.view));$('#breadcrumb').textContent=({home:'홈',library:'전체 곡',favorites:'즐겨찾기 곡',playlists:'내 플레이리스트',public:'공개 플레이리스트',player:'지금 재생 중',detail:'플레이리스트'})[app.view]||'muse';$('#now-playing').hidden=app.view!=='player';$('#content').hidden=app.view==='player';if(app.view==='home')renderHome();else if(['library','favorites'].includes(app.view))renderLibrary();else if(['playlists','public'].includes(app.view))renderPlaylists();else if(app.view==='detail')renderDetail();else if(app.view==='player')renderQueue();renderFooter();}
function navigate(view,pause=true){if(pause&&view!=='player')pausePlayback();app.view=view;render();if(view!=='player')$('#main').scrollIntoView({block:'start'});}
async function refresh(){const state=await api('/api/state');if(state.backend==='cloud'){state.tracks.push(...app.tempTracks);state.favorites.push(...app.tempFavorites);}app.state=state;app.csrf=state.csrfToken;applyPass(state.pass,false);render();}
function applyPass(status,reload=false){const was=premium();app.state.pass=status;app.premiumUntil=status.active?performance.now()+status.remainingSeconds*1000:0;const is=premium();$('#footer-plus').textContent=is?'Plus 이용 중':'Plus 알아보기';if(reload&&app.current&&was!==is){const position=getPosition();if(!is&&position>=60){limitReached();}else playCurrent(app.current,{position,paused:!app.playing});}}
function showModal(html){$('#modal-content').innerHTML=html;if(!$('#modal').open)$('#modal').showModal();}
const closeButton=()=>`<button type="button" class="icon-button" data-act="close" aria-label="닫기">${icon('close')}</button>`;
function modalHeader(title,small=''){return `<div class="modal-head"><div>${small?`<span class="eyebrow">${small}</span>`:''}<h2>${esc(title)}</h2></div>${closeButton()}</div>`;}
function editPlaylist(p=null){showModal(`<form id="playlist-form" class="modal-inner" data-id="${p?.id||''}">${modalHeader(p?'플레이리스트 수정':'새 플레이리스트')}<p class="modal-description">이름과 설명으로 나만의 음악 공간을 만들어 보세요.</p><div class="form-grid"><label class="field full">플레이리스트 이름<span class="required">*</span><input name="title" required maxlength="150" value="${esc(p?.title||'')}" placeholder="플레이리스트 이름"></label><label class="field full">설명<textarea name="description" maxlength="1000" placeholder="어떤 음악을 담을까요?">${esc(p?.description||'')}</textarea></label></div><label class="form-check"><input type="checkbox" name="isPublic" ${p?.isPublic?'checked':''}>공개 플레이리스트로 공유</label><div class="modal-actions"><button type="button" class="button secondary" data-act="close">취소</button><button class="button primary" type="submit">저장</button></div></form>`);}
async function addToPlaylist(id){if(!app.state.playlists.length){notify('곡을 담을 플레이리스트를 먼저 만들어 주세요.');editPlaylist();return;}showModal(`<div class="modal-inner">${modalHeader('플레이리스트에 담기')}<p class="modal-description">${esc(trackById(id)?.title||'선택한 곡')}</p><div class="add-list-options">${app.state.playlists.map(p=>`<button data-act="add-to" data-id="${p.id}" data-song="${id}">${esc(p.title)}<span>담기</span></button>`).join('')}</div></div>`);}
async function toggleFavorite(id){
  if(cloudMode()&&id<0){if(app.tempFavorites.has(id))app.tempFavorites.delete(id);else app.tempFavorites.add(id);app.state.favorites=app.state.favorites.filter(x=>x>=0).concat([...app.tempFavorites]);render();}
  else{await api('/api/favorite',{id:Number(id),value:!favorite(id)});await refresh();}
  if($('#modal').open&&$('#modal').dataset.album===String(id))openAlbum(id);
}
async function openAlbum(id){
  showModal(`<div class="modal-inner">${modalHeader('앨범 정보')}<div class="loading"><span class="spinner"></span></div></div>`);
  const a=cloudMode()&&id<0?app.tempAlbums[id]:await api(`/api/album?id=${id}`),t=trackById(id)||{...a.track.song,coverUrl:a.coverUrl};
  $('#modal').dataset.album=String(id);
  const people=role=>(a.credits||[]).filter(c=>c.role===role).map(c=>c.name).filter((v,i,all)=>all.indexOf(v)===i).join(', ')||'제공 정보 없음';
  showModal(`<div class="modal-inner">${modalHeader('앨범 정보')}<div class="album-top">${art({...t,coverUrl:a.coverUrl||t.coverUrl})}<div><span class="eyebrow">ALBUM</span><h2>${esc(a.title)}</h2><p>${esc(a.artists||t.artists)}</p><div class="actions"><button class="button primary small" data-act="album-play" data-id="${id}">${icon('play')}재생</button>${star(id)}</div></div></div><dl class="album-facts"><dt>발매일</dt><dd>${esc(a.releaseDate||'제공 정보 없음')}</dd><dt>장르</dt><dd>${esc(a.genre||'제공 정보 없음')}</dd><dt>유형</dt><dd>${esc(a.type||'제공 정보 없음')}</dd><dt>발매사</dt><dd>${esc(a.distributor||'제공 정보 없음')}</dd><dt>기획사</dt><dd>${esc(a.agency||'제공 정보 없음')}</dd></dl>${a.description?`<div class="album-description">${esc(a.description)}</div>`:''}<h3>${esc(t.title)} 크레딧</h3><table class="credit-table"><tbody>${['작사','작곡','편곡'].map(role=>`<tr><td>${role}</td><td>${esc(people(role))}</td></tr>`).join('')}</tbody></table></div>`);
}
function openPlus(){showModal(`<div class="modal-inner plus-modal">${modalHeader('음악을 끝까지')}<div class="plus-wordmark">muse plus</div><h3>좋아하는 음악,<br>이제 끝까지 들어보세요.</h3><p>${premium()?'Plus 이용권이 적용되어 있어요.':'무료로 1분, Plus로 곡 전체를 감상하세요.'}</p><div class="price-panel"><strong>4,900원</strong><span>/ 30일 모의 이용권</span><small>과제용 모의 결제 · 실제 청구액 0원</small></div><p>${premium()?`이용 기간: ${esc(app.state.pass.expiresAt?.replace('T',' ').slice(0,16))}`:'카드 정보 입력 없이 모의 구매를 체험할 수 있어요.'}</p><div class="modal-actions">${premium()?'<button class="button secondary" data-act="cancel-pass">최근 모의 결제 취소</button>':''}<button class="button primary" data-act="purchase">${premium()?'30일 추가 모의 구매':'모의 구매하기'}</button></div></div>`);}
function openUpload(){const fields=[['title','곡 제목',200],['artist','아티스트',120],['album','앨범명',200],['albumType','앨범 유형',80],['genre','장르',80],['releaseDate','발매일',10],['lyricist','작사',200],['composer','작곡',200],['arranger','편곡',200]];showModal(`<form id="upload-form" class="modal-inner">${modalHeader('음악 업로드','YOUR OWN MUSIC')}<p class="modal-description">MP3와 모든 정보를 작성해 나의 보관함에 올려보세요.</p>${cloudMode()?'<p class="inline-notice"><strong>웹 업로드는 DB에 저장되지 않습니다.</strong><br>파일은 서버로 보내지 않고 현재 탭에서만 임시 재생합니다. 새로고침하거나 탭을 닫으면 사라집니다. Oracle 저장은 Java 앱에서 가능합니다.</p>':''}<div class="upload-zone">${icon('upload')}<label><strong>음원 파일 · MP3</strong><small>재생 가능한 MP3 · 최대 100MB</small><input type="file" name="file" accept=".mp3,audio/mpeg" required aria-label="MP3 파일"></label></div><div class="form-grid">${fields.map(([key,label,max])=>`<label class="field">${label}<span class="required">*</span><input name="${key}" required maxlength="${max}" type="${key==='releaseDate'?'date':'text'}" placeholder="${key==='albumType'?'싱글 / EP / 정규':key==='genre'?'장르':key==='releaseDate'?'YYYY-MM-DD':label}"></label>`).join('')}<label class="field full">곡 설명<span class="required">*</span><textarea name="description" required maxlength="2000" placeholder="어떤 곡인지 소개해 주세요."></textarea><span class="hint">해당하지 않는 크레딧은 ‘해당 없음’으로 작성해 주세요.</span></label></div><div class="modal-actions"><button class="button secondary" type="button" data-act="close">취소</button><button class="button primary" type="submit">${cloudMode()?'임시로 추가':'음악 등록'}</button></div></form>`);}
let confirmation=null;
function confirmAction(title,message,callback){confirmation=callback;showModal(`<div class="modal-inner">${modalHeader(title)}<p class="modal-description">${esc(message)}</p><div class="modal-actions"><button class="button secondary" data-act="close">취소</button><button class="button danger" data-act="confirm">삭제</button></div></div>`);}
function shuffled(items){const copy=[...items];for(let i=copy.length-1;i>0;i--){const j=Math.floor(Math.random()*(i+1));[copy[i],copy[j]]=[copy[j],copy[i]];}return copy;}
function setQueue(items,id){app.original=[...new Set(items.map(t=>t.id))];app.order=[...app.original];app.index=app.order.indexOf(Number(id));if(app.index<0){app.original.push(Number(id));app.order.push(Number(id));app.index=app.order.length-1;}if(app.shuffle){const current=app.order[app.index];app.order=[current,...shuffled(app.original.filter(t=>t!==current))];app.index=0;}}
function queueNext(automatic=false){if(!app.order.length)return null;if(automatic&&app.repeat==='one')return app.order[app.index];if(app.index+1<app.order.length)return app.order[++app.index];if(app.repeat==='off')return null;const last=app.order[app.index];app.order=app.shuffle?shuffled(app.original):[...app.original];if(app.shuffle&&app.order.length>1&&app.order[0]===last){[app.order[0],app.order[1]]=[app.order[1],app.order[0]];}app.index=0;return app.order[0];}
function queuePrevious(){if(!app.order.length)return null;if(app.index>0)app.index--;else if(app.repeat!=='off')app.index=app.order.length-1;return app.order[app.index];}
async function startFrom(id,context='list'){const source=context==='queue'?app.order.map(trackById).filter(Boolean):app.visible.length?app.visible:app.state.tracks;setQueue(source,Number(id));await playCurrent(trackById(id)||source.find(t=>t.id===Number(id)));}
function ytApi(){if(window.YT?.Player)return Promise.resolve();if(window.museYtApi)return window.museYtApi;window.museYtApi=new Promise((resolve,reject)=>{window.onYouTubeIframeAPIReady=resolve;const script=document.createElement('script');script.src='https://www.youtube.com/iframe_api';script.onerror=()=>reject(new Error('영상 플레이어를 불러오지 못했어요. 인터넷 연결을 확인해 주세요.'));document.head.appendChild(script);});return window.museYtApi;}
async function youtube(){await ytApi();if(ytReady)return ytReady;ytReady=new Promise(resolve=>{yt=new YT.Player('youtube-player',{width:'100%',height:'100%',playerVars:{playsinline:1,origin:location.origin,rel:0},events:{onReady:()=>{yt.setVolume(Number($('#volume').value));resolve(yt);},onStateChange:e=>{if(app.kind!=='video')return;const loadedId=yt?.getVideoData?.()?.video_id;if(loadedId&&loadedId!==app.expectedVideo)return;app.playing=e.data===YT.PlayerState.PLAYING;if(app.playing)app.endHandled=false;renderPlayButton();if(e.data===YT.PlayerState.ENDED){if(!premium()&&getDuration()>60&&getPosition()>=59)limitReached();else naturalEnd();}},onError:()=>{app.playing=false;renderPlayButton();$('#player-notice').classList.add('error');$('#player-notice').innerHTML='이 영상은 현재 외부 사이트에서 재생할 수 없어요. 게시자의 공개 설정을 확인하거나 다음 곡을 선택해 주세요. <button class="button secondary small" data-act="next">다음 곡</button>';},onAutoplayBlocked:()=>notify('영상 안의 재생 버튼을 눌러 주세요.')}});});return ytReady;}
function pausePlayback(){audio.pause();if(yt?.pauseVideo)yt.pauseVideo();app.playing=false;renderPlayButton();}
function getPosition(){return app.kind==='audio'?audio.currentTime||0:yt?.getCurrentTime?.()||0;}
function getDuration(){const duration=app.kind==='audio'?(app.current?.seconds||audio.duration):yt?.getDuration?.();return Number.isFinite(duration)?duration:app.current?.seconds||0;}
function renderPlayButton(){$('#play-pause').innerHTML=icon(app.playing?'pause':'play');$('#play-pause').setAttribute('aria-label',app.playing?'일시정지':'재생');}
async function playCurrent(track,{position=0,paused=false}={}){
  if(!track)return;
  const ticket=++app.generation;pausePlayback();app.current=track;app.endHandled=true;app.limited=false;app.kind='loading';
  navigate('player',false);$('#video-title').textContent=track.title;$('#video-artist').textContent=track.artists;$('#player-notice').textContent='재생 정보를 불러오고 있어요.';$('#player-notice').className='player-notice';renderFooter();
  try{
    const result=cloudMode()&&track.id<0?{audioUrl:track.audioUrl,pass:await api('/api/pass')}:await api(`/api/play?id=${track.id}`);if(ticket!==app.generation)return;applyPass(result.pass,false);
    if(result.audioUrl){app.kind='audio';$('#video-wrap').hidden=true;$('#audio-art').hidden=false;$('#audio-cover').src=track.coverUrl||new URL('./favicon.svg',location.href).href;$('#audio-title').textContent=track.title;$('#audio-artist').textContent=track.artists;audio.src=result.audioUrl.startsWith('blob:')?result.audioUrl:new URL(result.audioUrl+'&v='+ticket,API_BASE).href;audio.volume=Number($('#volume').value)/100;audio.onloadedmetadata=()=>{if(ticket===app.generation)audio.currentTime=Math.min(position,premium()?audio.duration:Math.min(60,audio.duration));};if(!paused)await audio.play();}
    else{app.kind='video';app.expectedVideo=result.video.videoId;$('#video-wrap').hidden=false;$('#audio-art').hidden=true;const player=await youtube();if(ticket!==app.generation)return;const request={videoId:result.video.videoId,startSeconds:premium()?position:Math.min(position,60)};if(!premium())request.endSeconds=60;player.loadVideoById(request);if(paused)player.pauseVideo();else player.playVideo();}
    if(ticket!==app.generation)return;$('#player-notice').textContent=premium()?'Plus · 전체 재생':'무료 · 1분 미리듣기';renderQueue();renderFooter();
  }catch(error){if(ticket!==app.generation)return;app.playing=false;renderPlayButton();$('#player-notice').className='player-notice error';$('#player-notice').textContent=error.message;notify(error.message,true);}
}
function limitReached(){if(app.limited)return;app.limited=true;app.endHandled=true;pausePlayback();if(app.kind==='video'&&yt?.seekTo)yt.seekTo(Math.min(60,getDuration()||60),true);$('#player-notice').className='player-notice';$('#player-notice').innerHTML='1분 미리듣기가 끝났어요. Plus로 음악을 끝까지 들어보세요. <button class="button secondary small" data-act="plus">이용권 알아보기</button>';}
async function naturalEnd(){if(app.endHandled||app.limited)return;app.endHandled=true;const id=queueNext(true);if(id)await playCurrent(trackById(id));else{app.playing=false;renderPlayButton();}}
function renderQueue(){if(!app.state)return;const ids=app.order.slice(app.index+1,app.index+6);$('#queue-description').textContent=`${app.shuffle?'순서 섞기 켜짐':'목록 순서대로 재생'} · ${{all:'전체 반복',one:'한 곡 반복',off:'반복 끄기'}[app.repeat]}`;$('#queue-list').innerHTML=ids.length?rows(ids.map(trackById).filter(Boolean),{context:'queue'}):`<p class="inline-notice">${app.repeat==='all'?'마지막 곡이 끝나면 첫 곡부터 다시 재생해요.':app.repeat==='one'?'현재 곡을 반복해서 재생해요.':'재생 대기열의 마지막 곡이에요.'}</p>`;}
function renderFooter(){const t=app.current;$('#footer-title').textContent=t?.title||'오늘은 어떤 음악을 들을까요?';$('#footer-artist').textContent=t?.artists||'muse와 함께 취향을 찾아보세요';$('#footer-cover').innerHTML=t?art(t):icon('music');$('#footer-star').disabled=!t;$('#footer-star').classList.toggle('active',!!t&&favorite(t.id));$('#footer-star').setAttribute('aria-pressed',String(!!t&&favorite(t.id)));$('#shuffle').classList.toggle('active',app.shuffle);$('#shuffle').setAttribute('aria-pressed',String(app.shuffle));$('#repeat').classList.toggle('active',app.repeat!=='off');$('#repeat').setAttribute('aria-label',({all:'전체 반복',one:'한 곡 반복',off:'반복 끄기'})[app.repeat]);$('#repeat').setAttribute('aria-pressed',String(app.repeat!=='off'));$('#repeat-one').hidden=app.repeat!=='one';$('#footer-plus').textContent=premium()?'Plus 이용 중':'Plus 알아보기';renderPlayButton();}
audio.addEventListener('play',()=>{if(app.kind==='audio'){app.playing=true;app.endHandled=false;renderPlayButton();}});audio.addEventListener('pause',()=>{if(app.kind==='audio'){app.playing=false;renderPlayButton();}});audio.addEventListener('ended',()=>{if(app.kind!=='audio'||!audio.ended)return;if(!premium()&&(app.current?.seconds||0)>60)limitReached();else naturalEnd();});audio.addEventListener('error',()=>{if(app.kind==='audio'&&audio.src){$('#player-notice').textContent='음원을 불러오지 못했어요. 다시 재생해 주세요.';app.playing=false;renderPlayButton();}});
setInterval(()=>{if(!app.current)return;const position=getPosition(),duration=getDuration();$('#position').textContent=secondsText(position);$('#duration').textContent=secondsText(duration);$('#seek').max=duration||100;$('#seek').value=Math.min(position,duration||100);if(!premium()&&duration>60&&position>=60&&!app.limited)limitReached();},200);
setInterval(async()=>{if(!app.state)return;try{const pass=await api('/api/pass');applyPass(pass,true);}catch{}},15000);
async function togglePlayback(){if(!app.current){if(app.visible.length)await startFrom(app.visible[0].id);return;}if(app.limited&&!premium())return openPlus();navigate('player',false);if(app.playing)pausePlayback();else if(app.kind==='audio')await audio.play();else if(yt?.playVideo)yt.playVideo();else await playCurrent(app.current);}
$('#play-pause').addEventListener('click',()=>togglePlayback().catch(e=>notify(e.message,true)));
$('#previous').addEventListener('click',()=>{const id=queuePrevious();if(id)playCurrent(trackById(id));});
$('#next').addEventListener('click',()=>{const id=queueNext();if(id)playCurrent(trackById(id));});
$('#shuffle').addEventListener('click',()=>{app.shuffle=!app.shuffle;const current=app.order[app.index];if(current){app.order=app.shuffle?[current,...shuffled(app.original.filter(t=>t!==current))]:[...app.original];app.index=app.order.indexOf(current);}renderFooter();renderQueue();notify(app.shuffle?'순서 섞기를 켰어요.':'원래 순서로 재생해요.');});
$('#repeat').addEventListener('click',()=>{app.repeat=({all:'one',one:'off',off:'all'})[app.repeat];renderFooter();renderQueue();notify(({all:'전체 반복',one:'한 곡 반복',off:'반복 끄기'})[app.repeat]);});
$('#seek').addEventListener('input',e=>{if(!app.current)return;const value=premium()?Number(e.target.value):Math.min(60,Number(e.target.value));if(app.kind==='audio')audio.currentTime=Math.min(value,audio.duration||value);else yt?.seekTo?.(value,true);if(value<60){app.limited=false;app.endHandled=false;}});
$('#volume').addEventListener('input',e=>{audio.volume=Number(e.target.value)/100;yt?.setVolume?.(Number(e.target.value));});
$('#footer-star').addEventListener('click',()=>app.current&&toggleFavorite(app.current.id).catch(e=>notify(e.message,true)));
$('#current-album').addEventListener('click',()=>app.current&&openAlbum(app.current.id).catch(e=>notify(e.message,true)));
$('#show-current-album').addEventListener('click',()=>app.current&&openAlbum(app.current.id).catch(e=>notify(e.message,true)));
$('#new-playlist').addEventListener('click',()=>editPlaylist());
$('#upload-open').addEventListener('click',openUpload);$('#side-plus').addEventListener('click',openPlus);$('#footer-plus').addEventListener('click',openPlus);
$('#back-library').addEventListener('click',()=>navigate('library'));
$('#search').addEventListener('input',e=>{clearTimeout(queryTimer);app.query=e.target.value;queryTimer=setTimeout(()=>{if(app.state)navigate(app.view==='favorites'?'favorites':'library');},120);});
$('#modal').addEventListener('close',()=>{delete $('#modal').dataset.album;confirmation=null;});
document.addEventListener('click',async e=>{
  const nav=e.target.closest('[data-view]');if(nav&&app.state){navigate(nav.dataset.view);return;}
  const filter=e.target.closest('[data-filter]');if(filter){app.filter=filter.dataset.filter;renderLibrary();return;}
  const button=e.target.closest('[data-act]');if(!button)return;
  const {act,id,song,context}=button.dataset;
  try{
    if(act==='close')$('#modal').close();
    else if(act==='new-list')editPlaylist();
    else if(act==='album')await openAlbum(Number(id));
    else if(act==='star')await toggleFavorite(Number(id));
    else if(act==='play')await startFrom(Number(id),context);
    else if(act==='album-play'){$('#modal').close();await startFrom(Number(id));}
    else if(act==='play-all'&&app.visible.length)await startFrom(app.visible[0].id);
    else if(act==='add')await addToPlaylist(Number(id));
    else if(act==='add-to'){if(cloudMode()&&Number(song)<0){const list=app.tempPlaylistSongs[id]||[];if(list.includes(Number(song)))throw new Error('이미 임시로 추가한 곡입니다.');list.push(Number(song));app.tempPlaylistSongs[id]=list;$('#modal').close();notify('현재 탭에서만 임시로 담았어요. DB에는 저장되지 않아요.');}else{await api('/api/playlist',{action:'add',id:Number(id),songId:Number(song)});$('#modal').close();notify('플레이리스트에 담았어요.');await refresh();}}
    else if(act==='open-list')await openPlaylist(Number(id));
    else if(act==='play-list')await openPlaylist(Number(id),true);
    else if(act==='edit-list')editPlaylist(app.state.playlists.find(p=>p.id===Number(id)));
    else if(act==='delete-list')confirmAction('플레이리스트 삭제','이 플레이리스트를 삭제할까요? 원본 음악은 보관함에 남아 있어요.',async()=>{await api('/api/playlist',{action:'delete',id:Number(id)});navigate('playlists');await refresh();notify('플레이리스트를 삭제했어요.');});
    else if(act==='like-list'){const p=app.state.publicPlaylists.find(p=>p.id===Number(id));await api('/api/playlist',{action:'like',id:Number(id),value:!p.liked});await refresh();}
    else if(act==='remove'){if(cloudMode()&&Number(id)<0)app.tempPlaylistSongs[app.detail.playlist.id]=(app.tempPlaylistSongs[app.detail.playlist.id]||[]).filter(x=>x!==Number(id));else await api('/api/playlist',{action:'remove',id:app.detail.playlist.id,songId:Number(id)});await openPlaylist(app.detail.playlist.id);notify('목록에서 곡을 제거했어요.');}
    else if(act==='move-up'||act==='move-down'){if(cloudMode()&&Number(id)<0){notify('임시 곡은 현재 탭의 목록 끝에 재생됩니다.');return;}await api('/api/playlist',{action:'move',id:app.detail.playlist.id,songId:Number(id),direction:act==='move-up'?-1:1});await openPlaylist(app.detail.playlist.id);}
    else if(act==='confirm'){const callback=confirmation;$('#modal').close();if(callback)await callback();}
    else if(act==='plus')openPlus();
    else if(act==='purchase'){button.disabled=true;const pass=await api('/api/membership',{action:'purchase',requestId:crypto.randomUUID()});applyPass(pass,true);$('#modal').close();notify('모의 Plus 이용권이 적용되었어요. 실제 청구액은 0원이에요.');}
    else if(act==='cancel-pass'){button.disabled=true;const pass=await api('/api/membership',{action:'cancel'});applyPass(pass,true);$('#modal').close();notify('최근 모의 결제를 취소했어요.');}
    else if(act==='next'){const next=queueNext();if(next)await playCurrent(trackById(next));}
    else if(act==='retry')await load();
  }catch(error){button.disabled=false;notify(error.message,true);}
});
document.addEventListener('submit',async e=>{
  const form=e.target;if(!['playlist-form','upload-form'].includes(form.id))return;e.preventDefault();
  const button=form.querySelector('[type=submit]');button.disabled=true;const label=button.textContent;button.textContent='저장 중…';
  try{
    const f=new FormData(form);
    if(form.id==='playlist-form'){
      await api('/api/playlist',{action:form.dataset.id?'edit':'create',id:Number(form.dataset.id),title:f.get('title'),description:f.get('description'),isPublic:f.get('isPublic')==='on'});
      $('#modal').close();await refresh();if(app.view==='detail'&&app.detail)await openPlaylist(app.detail.playlist.id);else navigate('playlists');notify('플레이리스트를 저장했어요.');
    }else{
      const file=f.get('file');if(!file||!file.size||file.size>100000000)throw new Error('100MB 이하의 MP3 파일을 선택해 주세요.');
      const draft=Object.fromEntries([...f].filter(([key])=>key!=='file'));
      if(cloudMode()){await addTemporaryMusic(file,draft);$('#modal').close();app.filter='all';app.query=String(draft.title);$('#search').value=app.query;navigate('library');notify('임시 보관함에 추가했어요. DB에는 저장되지 않아요.');return;}
      const metadata=btoa(String.fromCharCode(...new TextEncoder().encode(JSON.stringify(draft))));
      await api('/api/upload',undefined,{method:'POST',headers:{'X-Muse-Token':app.csrf,'X-Muse-Metadata':metadata,'Content-Type':'audio/mpeg'},body:file});
      $('#modal').close();app.filter='all';app.query=String(draft.title);$('#search').value=app.query;await refresh();navigate('library');notify('음악을 보관함에 등록했어요.');
    }
  }catch(error){button.disabled=false;button.textContent=label;notify(error.message,true);}
});
async function addTemporaryMusic(file,draft){
  const limits={title:200,artist:120,album:200,albumType:80,genre:80,releaseDate:10,description:2000,lyricist:200,composer:200,arranger:200};
  for(const [key,max] of Object.entries(limits)){draft[key]=String(draft[key]||'').trim();if(!draft[key]||draft[key].length>max)throw new Error('모든 필수 정보를 글자 수에 맞게 작성해 주세요.');}
  const date=new Date(draft.releaseDate+'T00:00:00Z');if(!/^[0-9]{4}-[0-9]{2}-[0-9]{2}$/.test(draft.releaseDate)||!Number.isFinite(date.getTime())||date.toISOString().slice(0,10)!==draft.releaseDate)throw new Error('실제 발매일을 YYYY-MM-DD로 입력해 주세요.');
  if(!/\.mp3$/i.test(file.name)||!file.size||file.size>100000000)throw new Error('100MB 이하의 재생 가능한 MP3를 선택해 주세요.');
  const audioUrl=URL.createObjectURL(file);
  let seconds;
  try{seconds=await new Promise((resolve,reject)=>{const probe=new Audio(),timeout=setTimeout(()=>{probe.src='';reject(new Error('음원 길이를 확인하지 못했어요. 다른 MP3 파일을 선택해 주세요.'));},15000);probe.preload='metadata';probe.onloadedmetadata=()=>{clearTimeout(timeout);const duration=probe.duration;probe.src='';if(Number.isFinite(duration)&&duration>0)resolve(Math.ceil(duration));else reject(new Error('음원 길이를 확인하지 못했어요.'));};probe.onerror=()=>{clearTimeout(timeout);reject(new Error('재생 가능한 MP3 파일이 아닙니다.'));};probe.src=audioUrl;});}
  catch(error){URL.revokeObjectURL(audioUrl);throw error;}
  const id=-Date.now()-app.tempTracks.length;
  const track={id,title:draft.title,artists:draft.artist,album:draft.album,genre:draft.genre,seconds,coverUrl:null,hasAudio:true,audioUrl,temporary:true};
  app.tempTracks.push(track);app.state.tracks.push(track);
  app.tempAlbums[id]={track:{song:track},albumId:id,title:draft.album,artists:draft.artist,releaseDate:draft.releaseDate,type:draft.albumType,genre:draft.genre,distributor:'임시 재생',agency:'현재 탭',coverUrl:null,sourceUrl:'local:temporary',description:draft.description+'\n웹 업로드는 DB에 저장되지 않습니다. 새로고침하면 사라집니다.',credits:[{role:'작사',name:draft.lyricist},{role:'작곡',name:draft.composer},{role:'편곡',name:draft.arranger}],songs:[track]};
}

async function load(){try{await refresh();}catch(error){$('#content').innerHTML=empty('잠시 연결을 기다리고 있어요',error.message,'<button class="button primary" data-act="retry">다시 연결</button>');}}
load();
