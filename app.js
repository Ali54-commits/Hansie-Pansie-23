
const defaults = {
  home:{titel:"Hansie Pansie",ondertitel:"Dom, maar blij.",tekst:"Welkom op de officiële Hansie Pansie-site.",cover:"cover-hansie.png",knop1:"Lees strips",knop2:"Top 10 moppen"},
  populair:{datum:"Deze maand",titel:"De Grote Pauzeknop",tekst:"De populairste strip van deze maand.",img:"cover-hansie.png",link:"strips.html"},
  strips:[{datum:"#1",titel:"De Grote Pauzeknop",tekst:"Hansie noemt niets doen een talent.",img:"cover-hansie.png"}],
  moppen:["Ik ben niet lui. Ik sta op energiebesparing.","Waarom is een wiskundeboek somber? Omdat het vol problemen staat."],
  nieuws:[],archief:[],kalender:[],hall:[],wereld:[],personages:[],makers:[]
};
let db = null;

function supabaseReady(){
  return window.HP_CONFIG &&
         window.HP_CONFIG.supabaseUrl &&
         window.HP_CONFIG.supabaseKey &&
         !window.HP_CONFIG.supabaseUrl.includes("PLAK_HIER") &&
         !window.HP_CONFIG.supabaseKey.includes("PLAK_HIER") &&
         window.supabase;
}
function initSupabase(){
  if(supabaseReady()){
    db = window.supabase.createClient(window.HP_CONFIG.supabaseUrl, window.HP_CONFIG.supabaseKey);
  }
}
function esc(s){
  return String(s ?? "").replace(/[&<>'"]/g, m => ({ "&":"&amp;", "<":"&lt;", ">":"&gt;", "'":"&#39;", '"':"&quot;" }[m]));
}
async function getData(section){
  if(db){
    const {data, error} = await db.from("hp_content").select("data").eq("section", section).single();
    if(!error && data) return data.data;
  }
  const local = localStorage.getItem("hp_" + section);
  return local ? JSON.parse(local) : defaults[section];
}
async function setData(section, data){
  if(db){
    const {error} = await db.from("hp_content").upsert(
      {section, data, updated_at:new Date().toISOString()},
      {onConflict:"section"}
    );
    if(error){
      alert("Supabase fout: " + error.message);
      return false;
    }
    return true;
  }
  localStorage.setItem("hp_" + section, JSON.stringify(data));
  alert("Opgeslagen op dit toestel. Voor iedereen zichtbaar maken? Vul config.js in en voer supabase-setup.sql uit.");
  return true;
}
function cardHTML(x,i){
  return `<article class="card">
    ${x.img ? `<div class="thumb"><img src="${esc(x.img)}"></div>` : `<div class="thumb placeholder">${esc(x.datum || "#"+(i+1))}</div>`}
    <span class="meta">${esc(x.datum || "")}</span>
    <h2>${esc(x.titel)}</h2>
    <p>${esc(x.tekst)}</p>
  </article>`;
}
function navHTML(){
  return `<nav class="nav">
    <a class="brand" href="index.html">HANSIE PANSIE</a>
    <a href="index.html">Home</a>
    <a href="strips.html">Strips</a>
    <a href="moppen.html">Top 10</a>
    <a href="nieuws.html">Nieuws</a>
    <a href="archief.html">Archief</a>
    <a href="kalender.html">Kalender</a>
    <a href="hall.html">Hall of Fame</a>
    <a href="wereld.html">Wereld</a>
    <a href="personages.html">Personages</a>
    <a href="makers.html">Makers</a>
    <a class="edit" href="bewerk.html">Bewerk</a>
  </nav>`;
}
document.addEventListener("DOMContentLoaded", () => {
  initSupabase();
  document.getElementById("siteNav").innerHTML = navHTML();
  document.getElementById("siteFooter").innerHTML = "Hansie Pansie — officiële fansite • Alistair • Jeff • Maurice";
});
