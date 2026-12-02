'use strict';
(async () => {
  const assetScript=document.currentScript?.src || new URL("web-common-assets/obsah.js",location.href).href;
  if(!window.GojdicovciI18n){
    const root=new URL('.',assetScript);
    await (window.__gojdicovciI18nReady ||= new Promise((resolve,reject)=>{
      const script=document.createElement('script');const url=new URL('i18n.js',root);
      url.searchParams.set('_fresh',Date.now().toString());script.src=url.href;
      script.onload=resolve;script.onerror=()=>reject(new Error(script.src));document.head.append(script);
    }));
  }
  const t=window.GojdicovciI18n.text;

  const {entries}=JSON.parse(document.getElementById('contents-data').textContent);
  function surnameFirst(value) {
  const name=(value || '').trim().replace(/\s+/g,' ');
  if(!name || name.includes(','))return name;
  const parts=name.split(' ');
  return parts.length>1 ? parts.pop()+', '+parts.join(' ') : name;
}
  for(const entry of entries)entry.composer=surnameFirst(entry.composer);
  const root=document.getElementById('contents-root'),alphabet=document.getElementById('contents-alphabet');
  let sort=document.getElementById('contents-sort');
  const toolbar=document.getElementById('contents-toolbar');
  // Upgrade already published contents pages without regenerating their data.
  if(sort.tagName==='SELECT') {
    const previous=sort.value;
    const oldLabel=document.querySelector('label[for="contents-sort"]');
    if(oldLabel){const label=document.createElement('span');label.id='contents-sort-label';label.textContent=oldLabel.textContent;oldLabel.replaceWith(label);}
    const radios=document.createElement('div');radios.id='contents-sort';
    radios.setAttribute('role','radiogroup');radios.setAttribute('aria-labelledby','contents-sort-label');
    radios.innerHTML='<label><input type="radio" name="contents-sort" value="title"><span data-i18n="sortTitle"></span></label><label><input type="radio" name="contents-sort" value="composer"><span data-i18n="sortAuthor"></span></label>';
    radios.querySelector('input[value="'+(previous==='composer'?'composer':'title')+'"]').checked=true;
    sort.replaceWith(radios);sort=radios;
  }
  document.title=t('contentsTitle');
  root.setAttribute('aria-label',t('contentsAria'));alphabet.setAttribute('aria-label',t('alphabetAria'));
  const sortLabel=document.getElementById('contents-sort-label');if(sortLabel)sortLabel.textContent=t('sortBy');
  for(const input of sort.querySelectorAll('input[type="radio"]')){
    const label=input.parentElement;label.replaceChildren(input,document.createTextNode(' '+t(input.value==='composer'?'sortAuthor':'sortTitle')));
  }
  window.GojdicovciI18n.applyBindings();
  const collator=new Intl.Collator('sk',{sensitivity:'base',numeric:true});
  // A short final group needs extra scroll room inside the embedded document.
  const scrollSpace=document.createElement('div');
  scrollSpace.id='contents-scroll-space';scrollSpace.setAttribute('aria-hidden','true');
  scrollSpace.style.cssText='height:0;pointer-events:none;overflow:hidden';
  root.after(scrollSpace);
  const updateOffset=()=>{
    const toolbarHeight=toolbar.getBoundingClientRect().height;
    document.documentElement.style.setProperty('--contents-toolbar-height',toolbarHeight+'px');
    const lastHeading=root.querySelector('.contents-group:last-of-type>h2');
    const needed=lastHeading ? lastHeading.getBoundingClientRect().top-toolbarHeight-8+window.innerHeight-scrollSpace.getBoundingClientRect().top : 0;
    scrollSpace.style.height=Math.max(0,Math.ceil(needed))+'px';
  };
  let finishIntro=()=>{};
  function visibleIntroArea(){
    if(window.self===window.top){
      const view=window.visualViewport;
      return Promise.resolve(view?.width>0 && view?.height>0 ? {left:view.offsetLeft,top:view.offsetTop,width:view.width,height:view.height} : {left:0,top:0,width:window.innerWidth,height:window.innerHeight});
    }
    if(!window.IntersectionObserver)return Promise.resolve(null);
    // intersectionRect is in this frame's coordinates and is clipped by ancestor viewports.
    // rootBounds can be null across origins; no parent DOM access is needed.
    return new Promise(resolve=>{
      const probe=document.createElement('div');probe.setAttribute('aria-hidden','true');
      probe.style.cssText='position:fixed;inset:0;pointer-events:none;opacity:0;z-index:-1';document.body.append(probe);
      const stop=()=>{observer.disconnect();probe.remove();window.removeEventListener('pagehide',cancel);};
      const cancel=()=>{stop();resolve(null);};
      const observer=new IntersectionObserver(entries=>{
        const entry=entries[entries.length-1],rect=entry?.intersectionRect;
        if(entry?.isIntersecting && rect?.width>0 && rect?.height>0){const area={left:rect.left,top:rect.top,width:rect.width,height:rect.height};stop();resolve(area);}
      },{root:null,threshold:[0]});
      window.addEventListener('pagehide',cancel,{once:true});observer.observe(probe);
    });
  }
  async function startAlphabetIntro(){
    if(window.__gojdicovciAlphabetIntroShown || !alphabet.children.length ||
      (location.protocol!=='file:' && !window.__gojdicovciFresh) || window.matchMedia?.('(prefers-reduced-motion: reduce)').matches)return;
    const area=await visibleIntroArea();
    if(!area || window.__gojdicovciAlphabetIntroShown || !alphabet.isConnected)return;
    const buttons=[...alphabet.querySelectorAll('a')],rects=buttons.map(button=>button.getBoundingClientRect());
    if(rects.some(rect=>!rect.width || !rect.height))return;
    window.__gojdicovciAlphabetIntroShown=true;
    const left=Math.min(...rects.map(rect=>rect.left)),right=Math.max(...rects.map(rect=>rect.right));
    const top=Math.min(...rects.map(rect=>rect.top)),bottom=Math.max(...rects.map(rect=>rect.bottom));
    const overlay=document.createElement('div');overlay.id='contents-alphabet-intro';
    overlay.setAttribute('role','group');overlay.setAttribute('aria-label',t('alphabetAria'));
    overlay.style.setProperty('--intro-x',(area.left+(area.width-(right-left))/2-left)+'px');
    overlay.style.setProperty('--intro-y',(area.top+(area.height-(bottom-top))/2-top-20)+'px');
    overlay.style.setProperty('--intro-hint-left',(area.left+area.width/2)+'px');
    overlay.style.setProperty('--intro-hint-top',(area.top+area.height/2+(bottom-top)/2-8)+'px');
    let timer;
    finishIntro=()=>{
      clearTimeout(timer);overlay.remove();alphabet.classList.remove('contents-intro-running');
      finishIntro=()=>{};
    };
    for(const [index,button] of buttons.entries()){
      const clone=button.cloneNode(true),rect=rects[index];clone.removeAttribute('id');
      clone.style.cssText='left:'+rect.left+'px;top:'+rect.top+'px;width:'+rect.width+'px;height:'+rect.height+'px';
      clone.addEventListener('click',event=>{event.preventDefault();finishIntro();button.focus({preventScroll:true});button.click();});
      clone.addEventListener('animationend',event=>{if(event.animationName==='contents-alphabet-highlight')finishIntro();});
      overlay.append(clone);
    }
    const hint=document.createElement('p');hint.className='contents-alphabet-hint';hint.textContent=t('alphabetIntroHint');overlay.append(hint);
    alphabet.classList.add('contents-intro-running');document.body.append(overlay);
    // Also remove the hint if animations are disabled by browser settings or extensions.
    timer=setTimeout(()=>finishIntro(),3300);
  }
  function render() {
    finishIntro();
    const byAuthor=[...sort.querySelectorAll('input[type="radio"]')].find(input=>input.checked)?.value==='composer';
    const key=entry=>byAuthor?(entry.composer || ''):entry.title;
    const ordered=[...entries].sort((a,b)=>{
      const first=key(a),second=key(b);
      if(!first!==!second)return first?-1:1;
      return collator.compare(first,second)||collator.compare(a.title,b.title);
    });
    const groups=new Map();
    for(const entry of ordered){const letter=key(entry).trim().match(/\p{L}/u)?.[0].toLocaleUpperCase('sk') || '#';if(!groups.has(letter))groups.set(letter,[]);groups.get(letter).push(entry);}
    root.replaceChildren();alphabet.replaceChildren();let index=0;
    for(const [letter,items] of groups){
      const section=document.createElement('section');section.className='contents-group';section.id='contents-group-'+index++;
      const heading=document.createElement('h2');heading.textContent=letter==='#'&&byAuthor?t('unknownAuthor'):letter;section.append(heading);
      const cards=document.createElement('div');cards.className='contents-cards';section.append(cards);
      for(const entry of items)cards.append(window.GojdicovciRepertoireShell.createCard(entry,'contents-song-'+index+'-'+cards.children.length));
      root.append(section);
      const link=document.createElement('a');link.href='#'+section.id;link.textContent=letter;link.setAttribute('aria-label',t('goToLetter',{letter:heading.textContent}));alphabet.append(link);
      link.addEventListener('click',event=>{
        event.preventDefault();
        for(const initial of root.querySelectorAll('.contents-initial-highlight'))initial.replaceWith(document.createTextNode(initial.textContent));
        for(const label of cards.querySelectorAll(byAuthor?'.song-info>p':'.song-info>h2')){
          const text=label.textContent,match=text.match(/\p{L}/u);
          if(!match || match[0].toLocaleUpperCase('sk')!==letter)continue;
          const initial=document.createElement('span');initial.className='contents-initial-highlight';initial.textContent=match[0];
          label.replaceChildren(document.createTextNode(text.slice(0,match.index)),initial,document.createTextNode(text.slice(match.index+match[0].length)));
        }
        updateOffset();
        // Measure the heading itself so its margin cannot hide the letter under the sticky toolbar.
        const top=window.scrollY+heading.getBoundingClientRect().top-toolbar.getBoundingClientRect().height-8;
        window.scrollTo({top:Math.max(0,top),behavior:'instant'});
      });
    }
    if(!entries.length){const empty=document.createElement('p');empty.textContent=t('emptyContents');root.append(empty);}
    document.getElementById('contents-count').textContent=t('songCount',{count:entries.length});
    window.GojdicovciRepertoire?.enhanceLinks(root);
    updateOffset();
  }
  sort.addEventListener('change',()=>{render();window.scrollTo({top:0,behavior:'instant'});});
  render();
  (document.fonts?.ready || Promise.resolve()).then(()=>requestAnimationFrame(startAlphabetIntro));
  window.addEventListener('scroll',()=>finishIntro(),{passive:true});
  window.addEventListener('resize',()=>{finishIntro();updateOffset();});
  if(window.ResizeObserver){const observer=new ResizeObserver(updateOffset);observer.observe(toolbar);observer.observe(root);}
  document.fonts?.ready.then(updateOffset);
})();
