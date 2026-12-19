const $=id=>document.getElementById(id);
try{document.documentElement.dataset.theme=localStorage.getItem('sports-theme')||'light'}catch(e){}
$('themeToggle').onclick=()=>{let t=document.documentElement.dataset.theme==='dark'?'light':'dark';document.documentElement.dataset.theme=t;try{localStorage.setItem('sports-theme',t)}catch(e){}};
$('navToggle').onclick=()=>document.body.classList.toggle('nav-hidden');
const d=$('recordDialog');if(d){$('openForm').onclick=()=>d.showModal();$('closeForm').onclick=()=>{if(d.dataset.edit)location.href=location.pathname;else d.close()};d.addEventListener('cancel',e=>{if(d.dataset.edit){e.preventDefault();location.href=location.pathname}});if(d.dataset.edit)d.showModal()}
