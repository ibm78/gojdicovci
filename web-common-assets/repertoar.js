'use strict';
(() => {
if (!window.__gojdicovciFresh && !window.__gojdicovciRefreshing && location.protocol!=='file:') {
  const loader=document.createElement('script');
  loader.src=new URL('fresh-assets.js?_fresh='+Date.now()+'-'+Math.random().toString(36).slice(2),document.currentScript.src).href;
  document.head.append(loader);
}

// Load the same icon font as the players, with a fresh URL on every opening.
// Keep the CSS-drawn icons if loading fails.
if (window.FontFace && document.fonts) {
  const fontUrl=new URL('webPlayer.ttf',document.currentScript.src);
  fontUrl.searchParams.set('_fresh',Date.now()+'-'+Math.random().toString(36).slice(2));
  const font=new FontFace('webPlayerRepertoire','url('+JSON.stringify(fontUrl.href)+')');
  font.load().then(loaded => {
    document.fonts.add(loaded);
    document.documentElement.classList.add('repertoire-font-ready');
  }).catch(error => console.warn('Gojdičovci: písmo ikon repertoára sa nenačítalo.',error));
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
  overlay.innerHTML='<div class="external-browser-dialog" role="alertdialog" aria-modal="true" aria-labelledby="external-browser-title" aria-describedby="external-browser-message"><h3 id="external-browser-title">Otvorte externý prehliadač</h3><p id="external-browser-message"></p><label for="external-browser-url">Adresa stránky</label><input id="external-browser-url" readonly><button type="button">Zavrieť</button></div>';
  overlay.querySelector('p').textContent=copied
    ? 'Pre správne fungovanie stránky ju otvorte v externom internetovom prehliadači. Do schránky bola skopírovaná adresa, ktorú vložte do internetového prehliadača.'
    : 'Pre správne fungovanie stránky ju otvorte v externom internetovom prehliadači. Adresu sa nepodarilo skopírovať automaticky. Skopírujte ju z poľa nižšie a vložte do internetového prehliadača.';
  const field=overlay.querySelector('input'),close=overlay.querySelector('button');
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
enhanceLinks();
})();
