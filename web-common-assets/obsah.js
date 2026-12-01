'use strict';
(() => {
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
    radios.innerHTML='<label><input type="radio" name="contents-sort" value="title"> Názvu skladby</label><label><input type="radio" name="contents-sort" value="composer"> Mena autora</label>';
    radios.querySelector('input[value="'+(previous==='composer'?'composer':'title')+'"]').checked=true;
    sort.replaceWith(radios);sort=radios;
  }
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
  function render() {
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
      const heading=document.createElement('h2');heading.textContent=letter==='#'&&byAuthor?'Autor neuvedený':letter;section.append(heading);
      const cards=document.createElement('div');cards.className='contents-cards';section.append(cards);
      for(const entry of items)cards.append(window.GojdicovciRepertoireShell.createCard(entry,'contents-song-'+index+'-'+cards.children.length));
      root.append(section);
      const link=document.createElement('a');link.href='#'+section.id;link.textContent=letter;link.setAttribute('aria-label','Prejsť na '+heading.textContent);alphabet.append(link);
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
    if(!entries.length){const empty=document.createElement('p');empty.textContent='V repertoári zatiaľ nie sú žiadne skladby.';root.append(empty);}
    document.getElementById('contents-count').textContent='Počet skladieb: '+entries.length;
    window.GojdicovciRepertoire?.enhanceLinks(root);
    updateOffset();
  }
  sort.addEventListener('change',()=>{render();window.scrollTo({top:0,behavior:'instant'});});
  render();
  window.addEventListener('resize',updateOffset);
  if(window.ResizeObserver){const observer=new ResizeObserver(updateOffset);observer.observe(toolbar);observer.observe(root);}
  document.fonts?.ready.then(updateOffset);
})();
