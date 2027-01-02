return {
    descriptions = {
     -- Fabula's Decks   
        Back={
            b_fbl_gambler = {
                name = "Baraja Ludópata",
                text = {
                    '{C:red}-1{} Ranura de Consumible',
                    'Al {C:attention}Seleccionar{} u {C:attention}Omitir{}',
                    'una {C:attention}Ciega{} creas una',
                    '{C:tarot,T:c_wheel_of_fortune}Rueda de la Fortuna',
                    '{C:inactive,s:0.8}(Debe haber espacio)'
                },
            },
            b_fbl_collector = {
                name = "Baraja del Coleccionista",
                text = {
                    'Comienzas con {C:attention,T:v_hone}Perfección{}',
                    '{C:attention}+1{} Ranura de Tienda adicional.',
                    'Los Paquetes {C:planet}Celestiales{} y',
                    '{C:tarot}Arcanos{} ya no aparecen'
                },
            },
            b_fbl_embarrassed = {
                name = "Baraja Deudora",
                text = {
                    'Comienzas con {C:attention,T:v_seed_money}Siembra dinero{},',
                    'y una {C:attention,T:tag_coupon}Etiqueta de Cupón{}',
                    'tienes {C:red}-$5{} de {C:attention}deuda{}'
                },
            },
            b_fbl_glitched = {
                name = "Baraja Glitch",
                text = {
                    '{C:attention}+#1#{} Ranura de Comodín',
                    'Tras derrotar cada {C:attention}Ciega Jefe{}',
                    'altera la {C:attention}categoría{} y el {C:attention}palo{} de',
                    '{C:attention}todas las cartas de juego{}',
                    "en tu baraja",
                },
            },
            b_fbl_star = {
                name = "Baraja de la Carretera Estelar",
                text = {
                    '{C:red}-1{} Ranura de Consumible y',
                    '{C:red}-1{} Paquete Potenciador en la tienda',
                    'Al {C:attention}Omitir{} una {C:attention}Ciega{}',
                    '{C:planet}subes de nivel{} {C:attention}5{}',
                    "manos de póker al azar"
                },
            },
            b_fbl_roller = {
                name = "Baraja Giratoria",
                text = {
                    'Comienzas con',
                    '{C:attention,T:v_reroll_surplus}Excedente de renovaciones{}.',
                    '{C:red}-1{} Paquete Potenciador en la tienda'
                },
            },
            b_fbl_seance = {
                name = "Baraja Espiritista",
                text = {
                    '{C:attention}+2{} Ranuras de Tienda y',
                    '{C:red}-2{} Paquetes Potenciadores en la tienda',
                    'Las cartas {C:spectral}Espectrales{} pueden',
                    'aparecer en la tienda',
                },
            },
            b_fbl_terror = {
                name = "Baraja del Terror",
                text = {
                    'Después de cada {C:attention}Ciega Jefe{}',
                    '{C:attention}llena{} las ranuras de',
                    'consumibles con {C:tarot,T:c_hanged_man}El Colgado{}.',
                    'Las cartas con {C:dark_edition}Ediciones{} y',
                    'las Cartas del {C:tarot}Tarots{} ya no aparecen',
                },
            },
            b_fbl_devil = {
                name = "Baraja del Pacto",
                text = {
                    'Puedes tener hasta {C:red}-#1#{} en deuda',
                    'Obtienes un {C:spectral,T:c_wraith}Espectro{} {C:dark_edition}Negativo{}',
                    'cada {C:attention}#2#{} Apuestas',
                    'El dinero es {C:red}más difícil{} de encontrar',
                },
            },
            b_fbl_accelerator = {
                name = "Baraja Aceleradora",
                text = {
                    'Si {C:attention}omites{} una {C:attention}Ciega{}',
                    'dos veces seguidas, otorga una',
                    '{C:dark_edition}Negativa{} a un {C:attention}Comodín{} al azar',
                    'Debes ganar en la Apuesta {C:attention}#1#{}',
                },
            },
            b_fbl_caravan = {
                name = "Baraja de Caravana",
                text = {
                    'Comienzas con {C:money}$#1#{} extra',
                    'La {C:attention}Tienda{} solo abre al',
                    'inicio de cada {C:attention}Apuesta{}',
                    'con {C:attention}+#2#{} de cada artículo',
                },
            },
            b_fbl_jeopardy = {
                name = "Baraja Jeopardy",
                text = {
                    'Las {C:attention}Ciegas Jefe{} se pueden',
                    'renovar hasta {C:attention}#1#{} veces.',
                    'Cada renovación añade {C:red}+#2#%{} al tamaño',
                    'de la Ciega y {C:money}$#3#{} a la recompensa',
                },
            },
        },
   },
   misc = {
       dictionary = { fbl_highway = "5 Manos", },
   },
}
