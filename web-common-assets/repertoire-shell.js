'use strict';

(async () => {
  const assetScript=document.currentScript?.src || new URL("web-common-assets/repertoire-shell.js",location.href).href;
  if(!window.GojdicovciI18n){
    const root=new URL('.',assetScript);
    await (window.__gojdicovciI18nReady ||= new Promise((resolve,reject)=>{
      const script=document.createElement('script');const url=new URL('i18n.js',root);
      url.searchParams.set('_fresh',Date.now().toString());script.src=url.href;
      script.onload=resolve;script.onerror=()=>reject(new Error(script.src));document.head.append(script);
    }));
  }
  const t=window.GojdicovciI18n.text;

  function createCard(data,titleId='repertoire-song-title') {
    const root=document.createElement('div');
    const linkUrl=value=>{
      const url=new URL(value,location.href);
      if (!['https:','http:','file:'].includes(url.protocol)) throw Error(t('errorLink'));
      return url.href;
    };
    // Validate every link before inserting a partially built card.
    const pdf=linkUrl(data.pdf),player=linkUrl(data.player),playerAlpha=linkUrl(data.playerAlpha);
    root.innerHTML=`<article aria-labelledby="repertoire-song-title">
<div class="song-info"><h2 id="repertoire-song-title"></h2></div>
<nav>
<a data-download data-i18n-aria="downloadPdf" data-i18n-title="downloadPdf"><span class="icon download-icon" aria-hidden="true"></span></a>
<a class="play versioned-play" target="_blank" rel="noopener" data-i18n-aria="playerV1" data-i18n-title="playerV1"><span class="icon play-icon" aria-hidden="true"></span><span class="player-version" aria-hidden="true" data-i18n="versionV1"></span></a>
<a class="play alpha-play versioned-play" target="_blank" rel="noopener" data-i18n-aria="playerV2" data-i18n-title="playerV2"><span class="icon play-icon" aria-hidden="true"></span><span class="player-version" aria-hidden="true" data-i18n="versionV2"></span></a>
</nav></article>`;
    window.GojdicovciI18n.applyBindings(root);
    root.querySelector('h2').textContent=data.title;
    root.querySelector('h2').id=titleId;
    root.querySelector('article').setAttribute('aria-labelledby',titleId);
    root.querySelector('nav').setAttribute('aria-label',data.title);
    if (data.composer) {
      const author=document.createElement('p');author.textContent=data.composer;
      root.querySelector('.song-info').append(author);
    }
    const download=root.querySelector('[data-download]');
    download.href=pdf;download.download=data.pdfName;
    root.querySelector('a.play:not(.alpha-play)').href=player;
    root.querySelector('a.alpha-play').href=playerAlpha;
    return root.firstElementChild;
  }
  function mount() {
    const root=document.getElementById('repertoire-root');
    if (!root || root.dataset.shellReady==='1') return;
    const data=JSON.parse(document.getElementById('repertoire-data').textContent);
    root.replaceChildren(createCard(data));
    root.dataset.shellReady='1';
  }
  window.GojdicovciRepertoireShell={mount,createCard};
  mount();
})();
