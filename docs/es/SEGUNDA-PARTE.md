# Segunda parte: el mapa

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
<div class="mapa" id="mapa-b"><div class="plano" style="width:1504px;height:1220px">
<svg width="1504" height="1220"><line x1="582" y1="214" x2="582" y2="366" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="214" x2="78" y2="62" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="214" x2="78" y2="214" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="214" x2="246" y2="366" stroke="#b8862f" stroke-width="3"/><line x1="78" y1="62" x2="78" y2="214" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="62" x2="246" y2="366" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="78" y1="214" x2="246" y2="366" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="246" y1="366" x2="414" y2="366" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="366" x2="582" y2="366" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="366" x2="750" y2="366" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="366" x2="750" y2="518" stroke="#b8862f" stroke-width="3"/><line x1="750" y1="518" x2="918" y2="518" stroke="#b8862f" stroke-width="3"/><line x1="750" y1="518" x2="918" y2="366" stroke="#b8862f" stroke-width="3"/><line x1="918" y1="366" x2="918" y2="518" stroke="#b8862f" stroke-width="3"/><line x1="918" y1="822" x2="1086" y2="822" stroke="#b8862f" stroke-width="3"/><line x1="918" y1="822" x2="918" y2="974" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="518" x2="918" y2="670" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="518" x2="1086" y2="518" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="670" x2="750" y2="670" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="518" x2="1254" y2="518" stroke="#b8862f" stroke-width="3"/><line x1="1254" y1="518" x2="1086" y2="670" stroke="#b8862f" stroke-width="3"/><line x1="1254" y1="518" x2="1254" y2="670" stroke="#b8862f" stroke-width="3"/><line x1="1254" y1="518" x2="1422" y2="670" stroke="#b8862f" stroke-width="3"/><line x1="1254" y1="518" x2="1422" y2="822" stroke="#b8862f" stroke-width="3"/><line x1="1422" y1="822" x2="1254" y2="822" stroke="#b8862f" stroke-width="3"/><line x1="1254" y1="822" x2="1086" y2="822" stroke="#b8862f" stroke-width="3"/><line x1="1254" y1="822" x2="918" y2="974" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="918" y1="974" x2="750" y2="974" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="822" x2="750" y2="822" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="822" x2="750" y2="974" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="974" x2="582" y2="974" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="974" x2="750" y2="1126" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="974" x2="414" y2="974" stroke="#6a6aa8" stroke-width="3"/></svg>
<a href="#b7" style="left:518px;top:166px"><img src="../imagenes/loc_b_07.png" alt="El techo de la cúpula">7. El techo de la cúpula</a>
<a href="#b8" style="left:182px;top:166px"><img src="../imagenes/loc_b_08.png" alt="Superficie: las antenas">8. Superficie: las antenas</a>
<a href="#b9" style="left:14px;top:14px"><img src="../imagenes/loc_b_09.png" alt="Superficie: los detectores">9. Superficie: los detectores</a>
<a href="#b10" style="left:14px;top:166px"><img src="../imagenes/loc_b_10.png" alt="Superficie: la maquinaria">10. Superficie: la maquinaria</a>
<a href="#b11" style="left:182px;top:318px"><img src="../imagenes/loc_b_11.png" alt="La esclusa">11. La esclusa</a>
<a href="#b12" style="left:350px;top:318px"><img src="../imagenes/loc_b_12.png" alt="El pasillo metálico">12. El pasillo metálico</a>
<a href="#b13" style="left:518px;top:318px"><img src="../imagenes/loc_b_13.png" alt="La cúpula">13. La cúpula</a>
<a href="#b14" style="left:686px;top:318px"><img src="../imagenes/loc_b_14.png" alt="El callejón sin salida">14. El callejón sin salida</a>
<a href="#b18" style="left:686px;top:470px"><img src="../imagenes/loc_b_18.png" alt="La sala de los cables">18. La sala de los cables</a>
<a href="#b19" style="left:854px;top:318px"><img src="../imagenes/loc_b_19.png" alt="Los conductos de ventilación">19. Los conductos de ventilación</a>
<a href="#b23" style="left:854px;top:774px"><img src="../imagenes/loc_b_23.png" alt="Encima de los paneles">23. Encima de los paneles</a>
<a href="#b24" style="left:854px;top:470px"><img src="../imagenes/loc_b_24.png" alt="La sala de los agujeros">24. La sala de los agujeros</a>
<a href="#b25" style="left:854px;top:622px"><img src="../imagenes/loc_b_25.png" alt="El conducto húmedo">25. El conducto húmedo</a>
<a href="#b26" style="left:686px;top:622px"><img src="../imagenes/loc_b_26.png" alt="La sala del botón">26. La sala del botón</a>
<a href="#b27" style="left:1022px;top:470px"><img src="../imagenes/loc_b_27.png" alt="La sala de mapas">27. La sala de mapas</a>
<a href="#b28" style="left:1190px;top:470px"><img src="../imagenes/loc_b_28.png" alt="La cámara de materia">28. La cámara de materia</a>
<a href="#b29" style="left:1022px;top:622px"><img src="../imagenes/loc_b_29.png" alt="La primera ZODE">29. La primera ZODE</a>
<a href="#b30" style="left:1190px;top:622px"><img src="../imagenes/loc_b_30.png" alt="La segunda ZODE">30. La segunda ZODE</a>
<a href="#b31" style="left:1358px;top:622px"><img src="../imagenes/loc_b_31.png" alt="La tercera ZODE">31. La tercera ZODE</a>
<a href="#b32" style="left:1358px;top:774px"><img src="../imagenes/loc_b_32.png" alt="La terminal de teletransporte">32. La terminal de teletransporte</a>
<a href="#b33" style="left:1190px;top:774px"><img src="../imagenes/loc_b_33.png" alt="La sala octogonal">33. La sala octogonal</a>
<a href="#b34" style="left:854px;top:926px"><img src="../imagenes/loc_b_34.png" alt="La sala de los paneles">34. La sala de los paneles</a>
<a href="#b35" style="left:1022px;top:774px"><img src="../imagenes/loc_b_35.png" alt="La sala de los cristales">35. La sala de los cristales</a>
<a href="#b36" style="left:518px;top:774px"><img src="../imagenes/loc_b_36.png" alt="El almacén vacío">36. El almacén vacío</a>
<a href="#b37" style="left:686px;top:774px"><img src="../imagenes/loc_b_37.png" alt="El viaducto">37. El viaducto</a>
<a href="#b38" style="left:686px;top:926px"><img src="../imagenes/loc_b_38.png" alt="La encrucijada">38. La encrucijada</a>
<a href="#b39" style="left:518px;top:926px"><img src="../imagenes/loc_b_39.png" alt="El pasillo opresivo">39. El pasillo opresivo</a>
<a href="#b40" style="left:350px;top:926px"><img src="../imagenes/loc_b_40.png" alt="El depósito de los ecos">40. El depósito de los ecos</a>
<a href="#b41" style="left:686px;top:1078px"><img src="../imagenes/loc_b_41.png" alt="La guarida del cerebelo">41. La guarida del cerebelo</a>
</div></div>
<p><button id="todas-b" hidden data-una="Ver una sola pantalla" data-todas="Ver todas las pantallas">Ver todas las pantallas</button></p>
<div id="sitios-b">
<div class="sitio" id="b7"><p><strong>7. El techo de la cúpula</strong></p>
<p><img src="../imagenes/loc_b_07.png" alt="El techo de la cúpula"></p>
<p>Estoy volando cerca del techo de la cúpula</p>
<p>Aquí hay: un ASPCHUP.</p>
<p class="salidas"><a href="#b13">Bajar: La cúpula</a></p>
</div>
<div class="sitio" id="b8"><p><strong>8. Superficie: las antenas</strong></p>
<p><img src="../imagenes/loc_b_08.png" alt="Superficie: las antenas"></p>
<p>Estoy en la superficie de la Oscura Amenaza. Hacia el cosmos apunta un caos de antenas para todo tipo de ondas</p>
<p class="salidas"><a href="#b9">Norte: Superficie: los detectores</a><br><a href="#b10">Oeste: Superficie: la maquinaria</a><br><a href="#b11">Bajar: La esclusa</a> <em>(con la UA-PP abierta)</em></p>
</div>
<div class="sitio" id="b9"><p><strong>9. Superficie: los detectores</strong></p>
<p><img src="../imagenes/loc_b_09.png" alt="Superficie: los detectores"></p>
<p>Estoy en la superficie de la Oscura Amenaza, rodeado de una muestra impresionante de detectores para toda clase de radiaciones</p>
<p class="salidas"><a href="#b8">Sur: Superficie: las antenas</a><br><a href="#b10">Oeste: Superficie: la maquinaria</a><br><a href="#b11">Bajar: La esclusa</a> <em>(con la UA-PP abierta)</em></p>
</div>
<div class="sitio" id="b10"><p><strong>10. Superficie: la maquinaria</strong></p>
<p><img src="../imagenes/loc_b_10.png" alt="Superficie: la maquinaria"></p>
<p>Estoy en la superficie de la Oscura Amenaza junto a un montón de maquinaria inidentificable</p>
<p class="salidas"><a href="#b9">Norte: Superficie: los detectores</a><br><a href="#b8">Este: Superficie: las antenas</a><br><a href="#b11">Bajar: La esclusa</a> <em>(con la UA-PP abierta)</em></p>
</div>
<div class="sitio" id="b11"><p><strong>11. La esclusa</strong></p>
<p><img src="../imagenes/loc_b_11.png" alt="La esclusa"></p>
<p>Ahora estoy en una pequeña habitación que en su tiempo debió ser una esclusa. Hacia el exterior queda la UA-PP y hacia el Este hay una UA-E</p>
<p class="salidas"><a href="#b8">Subir: Superficie: las antenas</a> <em>(con la UA-PP abierta)</em><br><a href="#b12">Entrar: El pasillo metálico</a> <em>(con la UA-E abierta)</em></p>
</div>
<div class="sitio" id="b12"><p><strong>12. El pasillo metálico</strong></p>
<p><img src="../imagenes/loc_b_12.png" alt="El pasillo metálico"></p>
<p>Avanzo por un tétrico pasillo metálico que nace en la UA-E y penetra aún más en el interior de la O.A. hasta desembocar en lo que parece ser una amplia estancia</p>
<p class="salidas"><a href="#b13">Este: La cúpula</a><br><a href="#b11">Salir: La esclusa</a> <em>(con la UA-E abierta)</em></p>
</div>
<div class="sitio" id="b13"><p><strong>13. La cúpula</strong></p>
<p><img src="../imagenes/loc_b_13.png" alt="La cúpula"></p>
<p>Esta espaciosa cúpula debió ser una sala de reuniones o un gimnasio. Al otro lado se ve una salida</p>
<p><em>Si NIMBUS llega antes de que PIRITO tapone el ASPCHUP, echa a volar y se lo traga.</em></p>
<p class="salidas"><a href="#b12">Oeste: El pasillo metálico</a><br><a href="#b14">Este: El callejón sin salida</a><br><a href="#b7">Volar: El techo de la cúpula</a> <em>(solo PIRITO y NIMBUS)</em></p>
</div>
<div class="sitio" id="b14"><p><strong>14. El callejón sin salida</strong></p>
<p><img src="../imagenes/loc_b_14.png" alt="El callejón sin salida"></p>
<p>La serie de habitaciones que venía siguiendo parece terminar aquí. No veo ninguna salida. ¡Oh, la, la, C&#x27;est le cul de sac! exclamaría un nativo de la antigua Francia</p>
<p class="salidas"><a href="#b13">Oeste: La cúpula</a><br><a href="#b18">Bajar: La sala de los cables</a> <em>(cuando XI-KA+ y DINUS han pisado el suelo de la 14)</em></p>
</div>
<div class="sitio" id="b18"><p><strong>18. La sala de los cables</strong></p>
<p><img src="../imagenes/loc_b_18.png" alt="La sala de los cables"></p>
<p>¡Vaya sitio más tétrico y oscuro! Las paredes oxidadas, el sucio conducto de ventilación en el techo y el montón de tubos rotos indican que ha sido abandonado hace tiempo. Hay una UA-E al fondo, pero dudo que algo funcione</p>
<p>Aquí hay: unos ELCABS.</p>
<p><em>Cuando los cuatro han pasado de aquí hacia dentro, se cierra y se llena de agua: a los veinte turnos mata.</em></p>
<p class="salidas"><a href="#b14">Subir: El callejón sin salida</a> <em>(PIRITO y NIMBUS, antes del agua)</em><br><a href="#b24">Este: La sala de los agujeros</a> <em>(con la UA-E abierta: solo se abre desde la 24, después de vaciar el agua)</em><br><a href="#b19">Volar: Los conductos de ventilación</a> <em>(solo PIRITO y NIMBUS)</em></p>
</div>
<div class="sitio" id="b19"><p><strong>19. Los conductos de ventilación</strong></p>
<p><img src="../imagenes/loc_b_19.png" alt="Los conductos de ventilación"></p>
<p>Ahora estoy metido en un verdadero laberinto de conductos de ventilación</p>
<p class="salidas"><a href="#b24">Pirito: usar intuicion: La sala de los agujeros</a> <em>(si NIMBUS está con él; una vez a la 24 y otra a la 18)</em><br><a href="#b18">Pirito: usar intuicion: La sala de los cables</a> <em>(si va solo, siempre aquí)</em></p>
</div>
<div class="sitio" id="b23"><p><strong>23. Encima de los paneles</strong></p>
<p><img src="../imagenes/loc_b_23.png" alt="Encima de los paneles"></p>
<p>Estoy volando sobre la sala de control de mapas</p>
<p>Aquí hay: un cristal roto.</p>
<p class="salidas"><a href="#b35">Por el cristal: La sala de los cristales</a> <em>(cuando NIMBUS rompe el cristal que toca)</em><br><a href="#b34">Bajar: La sala de los paneles</a></p>
</div>
<div class="sitio" id="b24"><p><strong>24. La sala de los agujeros</strong></p>
<p><img src="../imagenes/loc_b_24.png" alt="La sala de los agujeros"></p>
<p>Avanzo por una extraña habitación que tiene una UA-E a un lado, una salida normal hacia el otro, y sendos agujeros en techo y suelo</p>
<p class="salidas"><a href="#b19">Volar: Los conductos de ventilación</a> <em>(solo PIRITO y NIMBUS)</em><br><a href="#b25">Bajar: El conducto húmedo</a><br><a href="#b27">Este: La sala de mapas</a><br><a href="#b18">Oeste: La sala de los cables</a> <em>(con la UA-E abierta: solo se abre desde la 24, después de vaciar el agua)</em></p>
</div>
<div class="sitio" id="b25"><p><strong>25. El conducto húmedo</strong></p>
<p><img src="../imagenes/loc_b_25.png" alt="El conducto húmedo"></p>
<p>Me hallo bastante incómodo en una diminuta habitación. Diría más bien que es un húmedo y oscuro conducto con un agujero superior y otro hacia el Este por el que se ve la pared de otra habitación</p>
<p class="salidas"><a href="#b24">Volar: La sala de los agujeros</a> <em>(solo PIRITO y NIMBUS)</em><br><a href="#b26">Oeste: La sala del botón</a></p>
</div>
<div class="sitio" id="b26"><p><strong>26. La sala del botón</strong></p>
<p><img src="../imagenes/loc_b_26.png" alt="La sala del botón"></p>
<p>¡Vaya! Esta sala es aún más húmeda y oscura que el conducto. Las oxidadas paredes están hechas un asco y del techo llegan ruidos de chapoteos</p>
<p>Aquí hay: un PRETOTON.</p>
<p class="salidas"><a href="#b25">Este: El conducto húmedo</a></p>
</div>
<div class="sitio" id="b27"><p><strong>27. La sala de mapas</strong></p>
<p><img src="../imagenes/loc_b_27.png" alt="La sala de mapas"></p>
<p>Yo diría que este lugar fue originalmente una sala de mapas y navegación estelar de la Oscura Amenaza. Por doquier abundan los ignotos controles</p>
<p>Aquí hay: un ELPREPU, una MATETRA, un Holomapa-3D.</p>
<p class="salidas"><a href="#b24">Oeste: La sala de los agujeros</a><br><a href="#b28">Por el holomapa: La cámara de materia</a> <em>(cuando PIRITO usa su INTUICION)</em></p>
</div>
<div class="sitio" id="b28"><p><strong>28. La cámara de materia</strong></p>
<p><img src="../imagenes/loc_b_28.png" alt="La cámara de materia"></p>
<p>Esta misteriosa sala es parecida a las antiguas cámaras de emisión y recepción de materia</p>
<p>Aquí hay: un reluciente EMIMA central.</p>
<p class="salidas"><a href="#b27">Por el holomapa: La sala de mapas</a> <em>(cuando PIRITO usa su INTUICION)</em><br><a href="#b29">Usar el emima: La primera ZODE</a> <em>(la MATETRA encendida una vez)</em><br><a href="#b30">Usar el emima: La segunda ZODE</a> <em>(la segunda vez)</em><br><a href="#b31">Usar el emima: La tercera ZODE</a> <em>(la tercera)</em><br><a href="#b32">Usar el emima: La terminal de teletransporte</a> <em>(la cuarta; a la quinta se funde)</em></p>
</div>
<div class="sitio" id="b29"><p><strong>29. La primera ZODE</strong></p>
<p><img src="../imagenes/loc_b_29.png" alt="La primera ZODE"></p>
<p>Aparezco en una cómoda estancia, evidentemente usada como ZODE antes de que este mundo artificial fuera abandonado</p>
<p>Aquí hay: un ROZUMBO.</p>
<p class="salidas"><a href="#b28">Usar el emima: La cámara de materia</a></p>
</div>
<div class="sitio" id="b30"><p><strong>30. La segunda ZODE</strong></p>
<p><img src="../imagenes/loc_b_30.png" alt="La segunda ZODE"></p>
<p>Creo que he aterrizado en una de las antiguas ZODES. Está tal como quedó cuando todo el tinglado se vino abajo</p>
<p>Aquí hay: un BOLOREX.</p>
<p class="salidas"><a href="#b28">Usar el emima: La cámara de materia</a></p>
</div>
<div class="sitio" id="b31"><p><strong>31. La tercera ZODE</strong></p>
<p><img src="../imagenes/loc_b_31.png" alt="La tercera ZODE"></p>
<p>Veamos... la decoración, la iluminación y el refinado equipamiento me hacen pensar que esto fue una de las varias ZODES para el personal de alto rango</p>
<p>Aquí hay: un ROEMILAS.</p>
<p class="salidas"><a href="#b28">Usar el emima: La cámara de materia</a></p>
</div>
<div class="sitio" id="b32"><p><strong>32. La terminal de teletransporte</strong></p>
<p><img src="../imagenes/loc_b_32.png" alt="La terminal de teletransporte"></p>
<p>Esta terminal de teletransporte sólo tiene una salida hacia el Oeste</p>
<p>Aquí hay: una refulgente BALUM que no deja ver claramente qué hay trás la salida.</p>
<p class="salidas"><a href="#b33">Oeste: La sala octogonal</a> <em>(sin la BALUM: hay que volarla)</em><br><a href="#b28">Usar el emima: La cámara de materia</a></p>
</div>
<div class="sitio" id="b33"><p><strong>33. La sala octogonal</strong></p>
<p><img src="../imagenes/loc_b_33.png" alt="La sala octogonal"></p>
<p>Estamos en una cómoda sala octogonal en cuyo techo aprecio una UA-HO</p>
<p>Aquí hay: una UA-AB.</p>
<p class="salidas"><a href="#b32">Este: La terminal de teletransporte</a><br><a href="#b35">Volar: La sala de los cristales</a> <em>(PIRITO y NIMBUS, con la UA-HO abierta desde el TERMOR)</em><br><a href="#b34">Abrir la ua-ab: La sala de los paneles</a> <em>(XI-KA+ o DINUS: es un tobogán)</em></p>
</div>
<div class="sitio" id="b34"><p><strong>34. La sala de los paneles</strong></p>
<p><img src="../imagenes/loc_b_34.png" alt="La sala de los paneles"></p>
<p>Estoy en una sala llena de paneles con un techo muy elevado y una UA-S</p>
<p>Aquí hay: un TERMOR.</p>
<p class="salidas"><a href="#b38">Oeste: La encrucijada</a> <em>(con la UA-S abierta, desde el TERMOR)</em><br><a href="#b23">Volar: Encima de los paneles</a> <em>(solo PIRITO y NIMBUS)</em></p>
</div>
<div class="sitio" id="b35"><p><strong>35. La sala de los cristales</strong></p>
<p><img src="../imagenes/loc_b_35.png" alt="La sala de los cristales"></p>
<p>Esto debe haber sido un teatro o sala de orgías. Resulta que está todo lleno de incongruentes y multicrómicos cristales polimorfos. O a lo mejor fue el tocador de señoras, vete a saber..</p>
<p>Aquí hay: unos cristales.</p>
<p class="salidas"><a href="#b33">Bajar: La sala octogonal</a> <em>(PIRITO y NIMBUS, con la UA-HO abierta desde el TERMOR)</em><br><a href="#b23">Por el cristal: Encima de los paneles</a> <em>(cuando NIMBUS rompe el cristal que toca)</em></p>
</div>
<div class="sitio" id="b36"><p><strong>36. El almacén vacío</strong></p>
<p><img src="../imagenes/loc_b_36.png" alt="El almacén vacío"></p>
<p>Este enorme recinto, vacío y sin mobiliario, probablemente sirvió de almacén o depósito</p>
<p>Aquí hay: un SEMIBOM-07.</p>
<p class="salidas"><a href="#b37">Sur: El viaducto</a></p>
</div>
<div class="sitio" id="b37"><p><strong>37. El viaducto</strong></p>
<p><img src="../imagenes/loc_b_37.png" alt="El viaducto"></p>
<p>Estoy en un oscuro viaducto tuneliforme, palpitante de emoción y esperando el mordisco alevoso del baboso Alien</p>
<p class="salidas"><a href="#b36">Norte: El almacén vacío</a><br><a href="#b38">Sur: La encrucijada</a></p>
</div>
<div class="sitio" id="b38"><p><strong>38. La encrucijada</strong></p>
<p><img src="../imagenes/loc_b_38.png" alt="La encrucijada"></p>
<p>Me detengo en una oscurísima encrucijada formada por dos lúgubres y divergentes pasillos y una escalera que se pierde en las mismísimas entrañas de la Oscura Amenaza</p>
<p class="salidas"><a href="#b37">Norte: El viaducto</a><br><a href="#b34">Este: La sala de los paneles</a> <em>(con la UA-S abierta, desde el TERMOR)</em><br><a href="#b39">Oeste: El pasillo opresivo</a><br><a href="#b41">Bajar: La guarida del cerebelo</a></p>
</div>
<div class="sitio" id="b39"><p><strong>39. El pasillo opresivo</strong></p>
<p><img src="../imagenes/loc_b_39.png" alt="El pasillo opresivo"></p>
<p>Tétrico ambiente. Opresivas paredes de exóticas aleaciones metálicas rodeanme y danme un feo repelús</p>
<p class="salidas"><a href="#b38">Este: La encrucijada</a><br><a href="#b40">Oeste: El depósito de los ecos</a></p>
</div>
<div class="sitio" id="b40"><p><strong>40. El depósito de los ecos</strong></p>
<p><img src="../imagenes/loc_b_40.png" alt="El depósito de los ecos"></p>
<p>Profundos ecos resuenan por las vacías y enormes paredes de ésta sala. Me da que fue un depósito o almacén</p>
<p>Aquí hay: un RIN, un SEMIBOM-03.</p>
<p class="salidas"><a href="#b39">Este: El pasillo opresivo</a></p>
</div>
<div class="sitio" id="b41"><p><strong>41. La guarida del cerebelo</strong></p>
<p><img src="../imagenes/loc_b_41.png" alt="La guarida del cerebelo"></p>
<p>¡Fotones! He ido a parar a la mismísima guarida del terrible cerebelo. En su viscoso CUBICELO se halla instalado el maligno bichomonstruo</p>
<p>Aquí hay: un CUBICELO, un RAFOTON, una UA-VTD.</p>
<p><em>El RAFOTON apunta a uno de los que haya y dispara a los tres turnos.</em></p>
<p class="salidas"><a href="#b38">Subir: La encrucijada</a></p>
</div>
</div>
<script>
(function(){
var c=document.getElementById('sitios-b'),m=document.getElementById('mapa-b'),b=document.getElementById('todas-b');
function ver(id,mueve){
var s=document.getElementById(id);if(!s||s.parentNode!==c)return false;
c.querySelectorAll('.sitio').forEach(function(x){x.classList.toggle('ver',x===s)});
m.querySelectorAll('a').forEach(function(a){var k=a.getAttribute('href')==='#'+id;a.classList.toggle('aqui',k);
if(k){m.scrollTo({left:a.offsetLeft-m.clientWidth/2+64,top:a.offsetTop-m.clientHeight/2+40,behavior:'smooth'})}});
if(mueve)history.replaceState(null,'','#'+id);
return true}
c.classList.add('uno');b.hidden=false;
b.addEventListener('click',function(){c.classList.toggle('uno');b.textContent=c.classList.contains('uno')?b.dataset.todas:b.dataset.una});
document.addEventListener('click',function(e){var a=e.target.closest('a[href^="#b"]');if(a&&c.classList.contains('uno')&&ver(a.getAttribute('href').slice(1),true))e.preventDefault()});
if(!ver(location.hash.slice(1),false))ver('b10',false);
})();
</script>

El de la derecha de cada pantalla es quien te la está contando.
