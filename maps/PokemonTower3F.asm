	const_def 2
	const TOWER3MED1
	const TOWER3MED2
	const TOWER3MED3
	const TOWER3MED4
	const TOWER3PANGSHI
	const TOWER3TRAINERSAGE
	const TOWER3ITEMBALL
GetLanguage_PokemonTower3F:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

PokemonTower3F_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

GengarTombScript:
	checkevent EVENT_BEAT_TOWER_GENGAR
	iftrue defeatedGengar
	opentext
	writetext GengarAttackingText
	cry GENGAR
	pause 15
	closetext
	loadwildmon GENGAR, 45
	startbattle
	if_equal $1, DidntBeatGengar
	if_equal $2, DidntBeatGengar
	setevent EVENT_BEAT_TOWER_GENGAR
	reloadmapafterbattle
	end
	
DidntBeatGengar:
	reloadmapafterbattle
	end
	
defeatedGengar:
	opentext
	writetext GengarTombAfterText
	waitbutton
	closetext
	end

GengarAttackingText:
	text "Algo está"
	line "emanando desde"
	cont "el interior del"
	cont "viejo mausoleo…"

	para "¡GARÁ!"
	done

GengarTombAfterText:
	text "El mausoleo"
	line "ha quedado"
	cont "en silencio…"
	done

;----------------------------------------------------------------------------------------------------

Tower3Medium1:
	checkevent EVENT_BEAT_TOWER_GENGAR
	iftrue Tower3Medium1After
	jumptextfaceplayer Tower3Medium1WearyText
	
Tower3Medium1After:
	jumptextfaceplayer Tower3Medium1AfterText
	
Tower3Medium1WearyText:
	text "El espíritu…"
	line "Es muy poderoso…"
	done
	
Tower3Medium1AfterText:
	text "¡Gracias por"
	line "liberarnos!"
	done

Tower3Medium2:
	checkevent EVENT_BEAT_TOWER_GENGAR
	iftrue Tower3Medium2After
	jumptextfaceplayer Tower3Medium2WearyText
	
Tower3Medium2After:
	jumptextfaceplayer Tower3Medium2AfterText
	
Tower3Medium2WearyText:
	text "No podremos"
	line "aguantar esta"
	cont "fuerza mucho más…"
	done
	
Tower3Medium2AfterText:
	text "Los espíritus des-"
	line "cansan de nuevo…"
	done

Tower3Medium3:
	checkevent EVENT_BEAT_TOWER_GENGAR
	iftrue Tower3Medium3After
	jumptextfaceplayer Tower3Medium3WearyText
	
Tower3Medium3After:
	jumptextfaceplayer Tower3Medium3AfterText
	
Tower3Medium3WearyText:
	text "¡Si nos detenemos,"
	line "el espíritu podría"
	cont "liberarse y"
	cont "atacar el pueblo!"
	done
	
Tower3Medium3AfterText:
	text "¡Te estamos muy a-"
	line "gradecidos, joven!"
	done

Tower3Medium4:
	checkevent EVENT_BEAT_TOWER_GENGAR
	iftrue Tower3Medium4After
	jumptextfaceplayer Tower3Medium4WearyText
	
Tower3Medium4After:
	jumptextfaceplayer Tower3Medium4AfterText
	
Tower3Medium4WearyText:
	text "¡Aaagh…!"
	line "¡La energía"
	cont "sobrenatural me"
	cont "está superando!"
	done
	
Tower3Medium4AfterText:
	text "Los espíritus de"
	line "la TORRE #MON"

	para "descansan en paz"
	line "gracias a tu"
	cont "ayuda…"
	done


Tower3Pangshi:
	checkevent EVENT_BEAT_TOWER_GENGAR
	iftrue Tower3PangshiAfter
	faceplayer
	opentext
	callasm GetLanguage_PokemonTower3F
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext Tower3PangshiWearyText_ENG
	jump .Continue
.Spanish:
	writetext Tower3PangshiWearyText_ESP
	jump .Continue
.Japanese:
	writetext Tower3PangshiWearyText_JPN
	jump .Continue
.Continue:
	writebyte PANGSHI
	special PlaySlowCry
	waitbutton
	closetext
	end
	
Tower3PangshiAfter:
	faceplayer
	opentext
	callasm GetLanguage_PokemonTower3F
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext Tower3PangshiAfterText_ENG
	jump .Done
.Spanish:
	writetext Tower3PangshiAfterText_ESP
	jump .Done
.Japanese:
	writetext Tower3PangshiAfterText_JPN
.Done:
	cry PANGSHI
	waitbutton
	closetext
	end
	
Tower3PangshiWearyText_ENG:
	text "PANGSHI: Shii…"
	
	para "Parece muy"
	line "cansado…"
	done
Tower3PangshiWearyText_ESP:
	text "PANTASMA: Maa…"
	
	para "Parece muy"
	line "cansado…"
	done
Tower3PangshiWearyText_JPN:
	text "KYONPAN: Paan…"
	
	para "Parece muy"
	line "cansado…"
	done
	
Tower3PangshiAfterText_ENG:
	text "PANGSHI: ¡Shii!"

	para "¡Se ve entumecido"
	line "pero feliz!"
	done

Tower3PangshiAfterText_ESP:
	text "PANTASMA: ¡Maa!"

	para "¡Se ve entumecido"
	line "pero feliz!"
	done

Tower3PangshiAfterText_JPN:
	text "KYONPAN: ¡Paan!"

	para "¡Se ve entumecido"
	line "pero feliz!"
	done


TrainerSageWang:
	trainer SAGE, WANG, EVENT_BEAT_SAGE_WANG, SageWangSeenText, SageWangBeatenText, 0, .Script

.Script:
	endifjustbattled
	checkevent EVENT_BEAT_TOWER_GENGAR
	iftrue SageWangAfterGengar
	opentext
	writetext SageWangAfterBattleText
	waitbutton
	closetext
	end

SageWangAfterGengar:
	opentext
	writetext SageWangAfterGengarText
	waitbutton
	closetext
	end
	
SageWangAfterGengarText:
	text "¡Perdón por haber"
	line "dudado antes de"
	cont "tu destreza!"
	done


SageWangSeenText:
	text "¡Hay actividad"
	line "paranormal aquí!"

	para "¡Por favor,"
	line "márchate ahora"
	cont "mismo!"
	done

SageWangBeatenText:
	text "Qué fuerza…"
	done

SageWangAfterBattleText:
	text "Quizá seas lo"
	line "bastante fuerte"
	cont "para ayudarnos a"
	cont "contener al"
	cont "espíritu."

	para "¡Por favor!"
	line "¡Ve a ayudarnos!"
	done


Tower3Itemball:
	itemball ESCAPE_ROPE


PokemonTower3F_MapEvents:
	db 0, 0 ; filler

	db 1 ; warp events
	warp_event  3,  9, POKEMON_TOWER_2F, 2

	db 0 ; coord events

	db 2 ; bg events
	bg_event 10,  7, BGEVENT_READ, GengarTombScript
	bg_event 11,  7, BGEVENT_READ, GengarTombScript

	db 7 ; object events
	object_event  8, 11, SPRITE_GRANNY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, Tower3Medium1, -1
	object_event  8,  9, SPRITE_GRANNY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, Tower3Medium2, -1
	object_event 13,  9, SPRITE_GRANNY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, Tower3Medium3, -1
	object_event 13, 11, SPRITE_GRANNY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, Tower3Medium4, -1
	object_event 11, 10, SPRITE_MONSTER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, Tower3Pangshi, -1
	object_event  5,  7, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerSageWang, -1
	object_event 12,  2, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Tower3Itemball, EVENT_TOWER3_ITEMBALL
	
