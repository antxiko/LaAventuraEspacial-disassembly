# Part one: the map

**Click on a place to go there**, then on its ways out to move around the game. In orange, the steps that ask for something; dotted, the ones with no way back. The original text comes first, then the translation.

<style>
.mapa{overflow:auto;border:1px solid #333;background:#07070c;max-height:560px}
.mapa .plano{position:relative}
.mapa svg{position:absolute;left:0;top:0}
.mapa a{position:absolute;width:128px;font-size:11px;line-height:1.25;text-align:center;text-decoration:none;color:#cfcfe6;background:#07070c}
.mapa img{display:block;width:128px;height:96px;border:2px solid #444;margin:0;image-rendering:pixelated}
.mapa a:hover img,.mapa a.aqui img{border-color:#ffd75f}
.mapa a.aqui{color:#ffd75f}
.sitio{border-top:1px solid #333;padding:14px 0}
.sitio img{width:512px;max-width:100%;image-rendering:pixelated}
.sitio .trad{color:#9a9ab4;font-style:italic}
.sitio .salidas a{display:inline-block;border:1px solid #555;padding:4px 10px;margin:3px 6px 3px 0;text-decoration:none}
.uno .sitio{display:none}
.uno .sitio.ver{display:block}
</style>
<div class="mapa" id="mapa-a"><div class="plano" style="width:664px;height:460px">
<svg width="664" height="460"><line x1="246" y1="62" x2="246" y2="214" stroke="#b8862f" stroke-width="3"/><line x1="246" y1="214" x2="414" y2="214" stroke="#b8862f" stroke-width="3"/><line x1="246" y1="214" x2="78" y2="366" stroke="#b8862f" stroke-width="3"/><line x1="246" y1="214" x2="246" y2="366" stroke="#b8862f" stroke-width="3"/><line x1="246" y1="214" x2="414" y2="366" stroke="#b8862f" stroke-width="3"/><line x1="246" y1="214" x2="582" y2="366" stroke="#b8862f" stroke-width="3"/></svg>
<a href="#a10" style="left:182px;top:14px"><img src="imagenes/loc_a_10.png" alt="The base">10. The base</a>
<a href="#a11" style="left:182px;top:166px"><img src="imagenes/loc_a_11.png" alt="The ship&#x27;s cockpit">11. The ship&#x27;s cockpit</a>
<a href="#a12" style="left:350px;top:166px"><img src="imagenes/loc_a_12.png" alt="The store">12. The store</a>
<a href="#a13" style="left:14px;top:318px"><img src="imagenes/loc_a_13.png" alt="Durolitia">13. Durolitia</a>
<a href="#a15" style="left:182px;top:318px"><img src="imagenes/loc_a_15.png" alt="Tecnodia">15. Tecnodia</a>
<a href="#a17" style="left:350px;top:318px"><img src="imagenes/loc_a_17.png" alt="Paradiso">17. Paradiso</a>
<a href="#a19" style="left:518px;top:318px"><img src="imagenes/loc_a_19.png" alt="Viperia">19. Viperia</a>
</div></div>
<p><button id="todas-a" hidden data-una="See a single screen" data-todas="See all the screens">See all the screens</button></p>
<div id="sitios-a">
<div class="sitio" id="a10"><p><strong>10. The base</strong></p>
<p><img src="imagenes/loc_a_10.png" alt="The base"></p>
<p>Sector 0 - ZOCE Estás en la Zona de Contacto Exterior. De aquí parten y llegan todas las misiones. La UA-V se cierra aislándote. Ves un reluciente VEECO</p>
<p class="trad">Sector 0 - ZOCE. You are in the Outer Contact Zone. All missions leave from here and come back here. The UA-V closes, cutting you off. You see a gleaming VEECO.</p>
<p class="salidas"><a href="#a11">Up: The ship&#x27;s cockpit</a> <em>(with the UA-E-VEECO open: USAR TIGA)</em></p>
</div>
<div class="sitio" id="a11"><p><strong>11. The ship&#x27;s cockpit</strong></p>
<p><img src="imagenes/loc_a_11.png" alt="The ship&#x27;s cockpit"></p>
<p>La carlinga no tiene descripción, solo sus ocho botones: 1 despegar, 2 bajar, 3 coordenadas, 4 salto, 5 combate, 6 reparar, 7 el depósito, 8 salir de la nave.</p>
<p class="trad">The cockpit has no description, only its eight buttons: 1 take off, 2 land, 3 coordinates, 4 jump, 5 combat, 6 repair, 7 the store, 8 leave the ship.</p>
<p><em>The same cockpit shows the base, the planets from the sky and their ground. With enemy ships around you cannot jump.</em></p>
<p class="salidas"><a href="#a10">Out: The base</a> <em>(button 8, at the base)</em><br><a href="#a12">Store: The store</a> <em>(button 7)</em><br><a href="#a13">Out: Durolitia</a> <em>(button 8, after going to 145 196 006 and landing)</em><br><a href="#a15">Out: Tecnodia</a> <em>(button 8, after going to 093 107 134 and landing)</em><br><a href="#a17">Out: Paradiso</a> <em>(button 8, after going to 112 085 137 and landing)</em><br><a href="#a19">Out: Viperia</a> <em>(button 8, after going to 140 003 061 and landing)</em></p>
</div>
<div class="sitio" id="a12"><p><strong>12. The store</strong></p>
<p><img src="imagenes/loc_a_12.png" alt="The store"></p>
<p>DEPO - VEECO El Depósito tiene gran importancia en un pequeño vehículo. Está atiborrado de paneles defensores y material de vital importancia. A un lado hay una alargada caja supersellada</p>
<p class="trad">DEPO - VEECO. The Store matters a great deal in a small vehicle. It is crammed with defence panels and vital equipment. On one side there is a long, tightly sealed box.</p>
<p>Here you find: a shiny central CAFU, a COSASU, inside the CAFU: a DIPAS, an ELSON, a MAPUL and a PRILU.</p>
<p class="salidas"><a href="#a11">Cockpit: The ship&#x27;s cockpit</a></p>
</div>
<div class="sitio" id="a13"><p><strong>13. Durolitia</strong></p>
<p><img src="imagenes/loc_a_13.png" alt="Durolitia"></p>
<p>Este planeta está formado por truncados cañones pétreos. La ausencia de vegetación es total. Destacan bellas formaciones de durísimo cristal. Algunos emiten débiles secuencias lumínicas</p>
<p class="trad">This planet is made of truncated stone canyons. There is no vegetation at all. Beautiful formations of extremely hard crystal stand out. Some give off faint sequences of light.</p>
<p><em>PIRITO is here: use the PRILU to guess three colours, then the DIPAS to take him.</em></p>
<p class="salidas"><a href="#a11">Up: The ship&#x27;s cockpit</a> <em>(with the UA-E-VEECO open: USAR TIGA)</em></p>
</div>
<div class="sitio" id="a15"><p><strong>15. Tecnodia</strong></p>
<p><img src="imagenes/loc_a_15.png" alt="Tecnodia"></p>
<p>Bajas de la nave y caminas entre los rascacielos de la ciudad. En un FOCOEX cercano subes a una RAMAUT</p>
<p class="trad">You leave the ship and walk among the skyscrapers of the city. In a nearby FOCOEX you get on a RAMAUT.</p>
<p><em>XI-KA+ is here. First put the CHAPO in ROMI and ESCUCHAR: the beeps are coordinates in binary.</em></p>
<p class="salidas"><a href="#a11">Up: The ship&#x27;s cockpit</a> <em>(with the UA-E-VEECO open: USAR TIGA)</em></p>
</div>
<div class="sitio" id="a17"><p><strong>17. Paradiso</strong></p>
<p><img src="imagenes/loc_a_17.png" alt="Paradiso"></p>
<p>PARADISO es famoso por sus cúpulas. Estás frente a una de ellas. De una abertura superior salen unos bellos seres alados que te contemplan fijamente</p>
<p class="trad">PARADISO is famous for its domes. You are in front of one of them. Out of an opening at the top come some beautiful winged beings, who stare at you.</p>
<p><em>NIMBUS is here: use the ELSON to guess five notes.</em></p>
<p class="salidas"><a href="#a11">Up: The ship&#x27;s cockpit</a> <em>(with the UA-E-VEECO open: USAR TIGA)</em></p>
</div>
<div class="sitio" id="a19"><p><strong>19. Viperia</strong></p>
<p><img src="imagenes/loc_a_19.png" alt="Viperia"></p>
<p>Humeantes charcos excavados en inertes rocas sirven de habitat a los seres de ésta civilización. Del pútrido légamo salen a curiosear unos grandes saurios</p>
<p class="trad">Steaming pools dug into lifeless rock are home to the beings of this civilisation. Some large saurians come out of the putrid slime to have a look at you.</p>
<p><em>DINUS is here: use the MAPUL to guess three smells. The third is always SULFíDRICO.</em></p>
<p class="salidas"><a href="#a11">Up: The ship&#x27;s cockpit</a> <em>(with the UA-E-VEECO open: USAR TIGA)</em></p>
</div>
</div>
<script>
(function(){
var c=document.getElementById('sitios-a'),m=document.getElementById('mapa-a'),b=document.getElementById('todas-a');
function ver(id,mueve){
var s=document.getElementById(id);if(!s||s.parentNode!==c)return false;
c.querySelectorAll('.sitio').forEach(function(x){x.classList.toggle('ver',x===s)});
m.querySelectorAll('a').forEach(function(a){var k=a.getAttribute('href')==='#'+id;a.classList.toggle('aqui',k);
if(k){m.scrollTo({left:a.offsetLeft-m.clientWidth/2+64,top:a.offsetTop-m.clientHeight/2+40,behavior:'smooth'})}});
if(mueve)history.replaceState(null,'','#'+id);
return true}
c.classList.add('uno');b.hidden=false;
b.addEventListener('click',function(){c.classList.toggle('uno');b.textContent=c.classList.contains('uno')?b.dataset.todas:b.dataset.una});
document.addEventListener('click',function(e){var a=e.target.closest('a[href^="#a"]');if(a&&c.classList.contains('uno')&&ver(a.getAttribute('href').slice(1),true))e.preventDefault()});
if(!ver(location.hash.slice(1),false))ver('a10',false);
})();
</script>

What each odd word means is in [the acronyms](THE-ACRONYMS.html).
