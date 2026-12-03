'use strict';
(async () => {
  const assetScript=document.currentScript?.src || new URL("web-common-assets/repertoar.js",location.href).href;
  if(!window.GojdicovciI18n){
    const root=new URL('.',assetScript);
    await (window.__gojdicovciI18nReady ||= new Promise((resolve,reject)=>{
      const script=document.createElement('script');const url=new URL('i18n.js',root);
      url.searchParams.set('_fresh',Date.now().toString());script.src=url.href;
      script.onload=resolve;script.onerror=()=>reject(new Error(script.src));document.head.append(script);
    }));
  }
  const t=window.GojdicovciI18n.text;

if (!window.__gojdicovciFresh && !window.__gojdicovciRefreshing && location.protocol!=='file:') {
  const loader=document.createElement('script');
  loader.src=new URL('fresh-assets.js?_fresh='+Date.now()+'-'+Math.random().toString(36).slice(2),assetScript).href;
  document.head.append(loader);
}

// Load the same icon font as the players, with a fresh URL on every opening.
// Keep the CSS-drawn icons if loading fails.
if (window.FontFace && document.fonts) {
  const fontUrl=new URL('webPlayer.ttf',assetScript);
  fontUrl.searchParams.set('_fresh',Date.now()+'-'+Math.random().toString(36).slice(2));
  const font=new FontFace('webPlayerRepertoire','url('+JSON.stringify(fontUrl.href)+')');
  font.load().then(loaded => {
    document.fonts.add(loaded);
    document.documentElement.classList.add('repertoire-font-ready');
  }).catch(error => console.warn(t('logRepertoireFont'),error));
}

function enhanceLinks(root=document) {
for (const playerLink of root.querySelectorAll('a.play')) {
  if(playerLink.dataset.launchBound==='1')continue;
  playerLink.dataset.launchBound='1';
  playerLink.addEventListener('click',guardPlayerLaunch);
  playerLink.addEventListener('auxclick',guardPlayerLaunch);
  // Google Sites blocks navigation of the parent tab from embedded cards.
  playerLink.target = window.self === window.top ? '_self' : '_blank';
  playerLink.rel = 'noopener';
  for (const event of ['click', 'auxclick', 'contextmenu']) {
    playerLink.addEventListener(event, () => {
      const url = new URL(playerLink.href);
      url.searchParams.set('_open', Date.now().toString());
      playerLink.href = url.href;
    });
  }
}
}
function isInAppBrowser() {
  const ua = navigator.userAgent || '';
  return /FBAN|FBAV|FB_IAB|FB4A|FBSS|FBIOS|Instagram|Messenger|Line\/|MicroMessenger|WeChat|TikTok|BytedanceWebview|Snapchat|LinkedInApp|Pinterest|Twitter|GSA\/|; wv\)/i.test(ua);
}

const externalBrowserAddress='https://sites.google.com/view/gojdicovci';
let externalBrowserNoticeBusy=false;
async function copyExternalBrowserAddress() {
  try {
    if (navigator.clipboard?.writeText) {
      await navigator.clipboard.writeText(externalBrowserAddress);
      return true;
    }
  } catch { /* Try selection-based copying when clipboard permission is denied. */ }
  const previousFocus=document.activeElement;
  const field=document.createElement('textarea');
  field.value=externalBrowserAddress;
  field.readOnly=true;
  field.style.cssText='position:fixed;left:0;top:0;width:1px;height:1px;opacity:0;font-size:16px';
  document.body.append(field);
  try {
    field.focus();field.select();field.setSelectionRange(0,field.value.length);
    return Boolean(document.execCommand?.('copy'));
  } catch {return false;}
  finally {field.remove();previousFocus?.focus({preventScroll:true});}
}

async function guardPlayerLaunch(event) {
  if (!isInAppBrowser() || (event.type==='auxclick' && event.button!==1)) return;
  // Stop navigation synchronously, before waiting for clipboard access.
  event.preventDefault();
  event.stopImmediatePropagation();
  if(externalBrowserNoticeBusy)return;
  externalBrowserNoticeBusy=true;
  const copied=await copyExternalBrowserAddress();
  document.getElementById('external-browser-popup')?.remove();
  const previousFocus=document.activeElement;
  const overlay=document.createElement('div');
  overlay.id='external-browser-popup';overlay.className='external-browser-overlay';
  overlay.innerHTML='<div class="external-browser-dialog" role="alertdialog" aria-modal="true" aria-labelledby="external-browser-title" aria-describedby="external-browser-message"><h3 id="external-browser-title" data-i18n="externalTitle"></h3><p id="external-browser-message"></p><label for="external-browser-url" data-i18n="pageAddress"></label><textarea id="external-browser-url" rows="3" readonly></textarea><button type="button" data-i18n="dismiss"></button></div>';
  window.GojdicovciI18n.applyBindings(overlay);
  overlay.querySelector('p').textContent=t(copied?'externalCopied':'externalNotCopied');
  const field=overlay.querySelector('#external-browser-url'),close=overlay.querySelector('button');
  field.value=externalBrowserAddress;
  const background=document.querySelector('main'),wasInert=background?.inert;
  if(background)background.inert=true;
  const dismiss=()=>{overlay.remove();externalBrowserNoticeBusy=false;if(background)background.inert=wasInert;previousFocus?.focus({preventScroll:true});};
  close.onclick=dismiss;
  field.onclick=()=>field.select();
  overlay.addEventListener('keydown',key=>{
    if(key.key==='Escape'){key.preventDefault();dismiss();}
    if(key.key==='Tab'){key.preventDefault();(document.activeElement===field?close:field).focus();}
  });
  document.body.append(overlay);
  if(copied)close.focus();else{field.focus();field.select();}
}


window.GojdicovciRepertoire={enhanceLinks};
if(!document.getElementById('contents-data') && document.querySelector('a.play'))document.title=t('repertoireTitle');
const repertoireRoot=document.getElementById('repertoire-root') || (!document.getElementById('contents-data')?document.querySelector('main'):null);if(repertoireRoot)repertoireRoot.setAttribute('aria-label',t('repertoireAria'));
for(const link of document.querySelectorAll('a.play')){const key=link.classList.contains('alpha-play')?'playerV2':'playerV1';link.title=t(key);link.setAttribute('aria-label',t(key));}
for(const label of document.querySelectorAll('.player-version'))label.textContent=t(label.closest('.alpha-play')?'versionV2':'versionV1');
for(const link of document.querySelectorAll('a[download]')){link.title=t('downloadPdf');link.setAttribute('aria-label',t('downloadPdf'));}
enhanceLinks();
})();
