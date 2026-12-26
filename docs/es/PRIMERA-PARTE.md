# Primera parte: el mapa

**Pulsa en una localidad para ir a ella**, y luego en sus salidas para moverte por el juego. En naranja, los pasos que piden algo; de puntos, los que no tienen vuelta.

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
<a href="#a10" style="left:182px;top:14px"><img src="../imagenes/loc_a_10.png" alt="La base">10. La base</a>
<a href="#a11" style="left:182px;top:166px"><img src="../imagenes/loc_a_11.png" alt="La carlinga de la nave">11. La carlinga de la nave</a>
<a href="#a12" style="left:350px;top:166px"><img src="../imagenes/loc_a_12.png" alt="El depósito">12. El depósito</a>
<a href="#a13" style="left:14px;top:318px"><img src="../imagenes/loc_a_13.png" alt="Durolitia">13. Durolitia</a>
<a href="#a15" style="left:182px;top:318px"><img src="../imagenes/loc_a_15.png" alt="Tecnodia">15. Tecnodia</a>
<a href="#a17" style="left:350px;top:318px"><img src="../imagenes/loc_a_17.png" alt="Paradiso">17. Paradiso</a>
<a href="#a19" style="left:518px;top:318px"><img src="../imagenes/loc_a_19.png" alt="Viperia">19. Viperia</a>
</div></div>
<p><button id="todas-a" hidden data-una="Ver una sola pantalla" data-todas="Ver todas las pantallas">Ver todas las pantallas</button></p>
<div id="sitios-a">
<div class="sitio" id="a10"><p><strong>10. La base</strong></p>
<p><img src="../imagenes/loc_a_10.png" alt="La base"></p>
<p>Sector 0 - ZOCE Estás en la Zona de Contacto Exterior. De aquí parten y llegan todas las misiones. La UA-V se cierra aislándote. Ves un reluciente VEECO</p>
<p class="salidas"><a href="#a11">Subir: La carlinga de la nave</a> <em>(con la UA-E-VEECO abierta: USAR TIGA)</em></p>
</div>
<div class="sitio" id="a11"><p><strong>11. La carlinga de la nave</strong></p>
<p><img src="../imagenes/loc_a_11.png" alt="La carlinga de la nave"></p>
<p>La carlinga no tiene descripción, solo sus ocho botones: 1 despegar, 2 bajar, 3 coordenadas, 4 salto, 5 combate, 6 reparar, 7 el depósito, 8 salir de la nave.</p>
<p><em>La misma carlinga enseña la base, los planetas desde el cielo y su suelo. Con naves enemigas delante no se puede saltar.</em></p>
<p class="salidas"><a href="#a10">Salir: La base</a> <em>(botón 8, en la base)</em><br><a href="#a12">Depósito: El depósito</a> <em>(botón 7)</em><br><a href="#a13">Salir: Durolitia</a> <em>(botón 8, tras IR a 145 196 006 y bajar)</em><br><a href="#a15">Salir: Tecnodia</a> <em>(botón 8, tras IR a 093 107 134 y bajar)</em><br><a href="#a17">Salir: Paradiso</a> <em>(botón 8, tras IR a 112 085 137 y bajar)</em><br><a href="#a19">Salir: Viperia</a> <em>(botón 8, tras IR a 140 003 061 y bajar)</em></p>
</div>
<div class="sitio" id="a12"><p><strong>12. El depósito</strong></p>
<p><img src="../imagenes/loc_a_12.png" alt="El depósito"></p>
<p>DEPO - VEECO El Depósito tiene gran importancia en un pequeño vehículo. Está atiborrado de paneles defensores y material de vital importancia. A un lado hay una alargada caja supersellada</p>
<p>Aquí hay: un brillante CAFU central, un COSASU, dentro del CAFU: un DIPAS, un ELSON, un MAPUL y un PRILU.</p>
<p class="salidas"><a href="#a11">Carlinga: La carlinga de la nave</a></p>
</div>
<div class="sitio" id="a13"><p><strong>13. Durolitia</strong></p>
<p><img src="../imagenes/loc_a_13.png" alt="Durolitia"></p>
<p>Este planeta está formado por truncados cañones pétreos. La ausencia de vegetación es total. Destacan bellas formaciones de durísimo cristal. Algunos emiten débiles secuencias lumínicas</p>
<p><em>Aquí está PIRITO: con el PRILU hay que acertar tres colores; con el DIPAS, llevárselo.</em></p>
<p class="salidas"><a href="#a11">Subir: La carlinga de la nave</a> <em>(con la UA-E-VEECO abierta: USAR TIGA)</em></p>
</div>
<div class="sitio" id="a15"><p><strong>15. Tecnodia</strong></p>
<p><img src="../imagenes/loc_a_15.png" alt="Tecnodia"></p>
<p>Bajas de la nave y caminas entre los rascacielos de la ciudad. En un FOCOEX cercano subes a una RAMAUT</p>
<p><em>Aquí está XI-KA+. Antes, el CHAPO en ROMI y ESCUCHAR: los pitidos son unas coordenadas en binario.</em></p>
<p class="salidas"><a href="#a11">Subir: La carlinga de la nave</a> <em>(con la UA-E-VEECO abierta: USAR TIGA)</em></p>
</div>
<div class="sitio" id="a17"><p><strong>17. Paradiso</strong></p>
<p><img src="../imagenes/loc_a_17.png" alt="Paradiso"></p>
<p>PARADISO es famoso por sus cúpulas. Estás frente a una de ellas. De una abertura superior salen unos bellos seres alados que te contemplan fijamente</p>
<p><em>Aquí está NIMBUS: con el ELSON hay que acertar cinco notas.</em></p>
<p class="salidas"><a href="#a11">Subir: La carlinga de la nave</a> <em>(con la UA-E-VEECO abierta: USAR TIGA)</em></p>
</div>
<div class="sitio" id="a19"><p><strong>19. Viperia</strong></p>
<p><img src="../imagenes/loc_a_19.png" alt="Viperia"></p>
<p>Humeantes charcos excavados en inertes rocas sirven de habitat a los seres de ésta civilización. Del pútrido légamo salen a curiosear unos grandes saurios</p>
<p><em>Aquí está DINUS: con el MAPUL hay que acertar tres olores. El tercero es siempre el sulfhídrico.</em></p>
<p class="salidas"><a href="#a11">Subir: La carlinga de la nave</a> <em>(con la UA-E-VEECO abierta: USAR TIGA)</em></p>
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

Qué quiere decir cada palabreja está en [las siglas](LAS-SIGLAS.html).
