	const_def 2 
	const SAFARIFATMAN
	const SAFARIPOKEFAN1
	const SAFARIPOKEFAN2
	const SAFARITRAINER
	const SAFARIITEM
GetLanguage_SafariZoneBeta:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

SafariZoneBeta_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks


SafariFatman:
	faceplayer
	opentext
	callasm GetLanguage_SafariZoneBeta
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext SafariFatmanText_ENG
	return
.Spanish:
	writetext SafariFatmanText_ESP
	return
.Japanese:
	writetext SafariFatmanText_JPN
	return
SafariFatmanText_ENG:
	text "Ahora que el"
	line "programa de cría"
	cont "ha terminado,"
	cont "se puede entrar"
	cont "gratis."
	
	para "El programa ayudó"
	line "a devolver #MON"
	cont "como RHYHORN y"
	cont "EXEGGCUTE a sus"
	cont "hábitats"
	cont "naturales."
	done
SafariFatmanText_ESP:
	text "Ahora que el"
	line "programa de cría"
	cont "ha terminado,"
	cont "se puede entrar"
	cont "gratis."
	
	para "El programa ayudó"
	line "a devolver #MON"
	cont "como RINOCORNIO y"
	cont "CLUECOCO a sus"
	cont "hábitats"
	cont "naturales."
	done
SafariFatmanText_JPN:
	text "Ahora que el"
	line "programa de cría"
	cont "ha terminado,"
	cont "se puede entrar"
	cont "gratis."
	
	para "El programa ayudó"
	line "a devolver #MON"
	cont "como SAIHORN y"
	cont "TAMATAMA a sus"
	cont "hábitats"
	cont "naturales."
	done

SafariPokefan1:
	jumptextfaceplayer SafariPokefan1Text
	
SafariPokefan1Text:
	text "He oído que el"
	line "GUARDA se dedica"
	
	para "ahora a invertir"
	line "en negocios por"
	cont "todo NIHON."

	para "Al parecer, el"
	line "ZOO de CIUDAD"
	cont "ENHIESTA es una de"
	
	para "sus inversiones"
	line "más recientes."
	done

SafariPokefan2:
	callasm GetLanguage_SafariZoneBeta
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	jumptextfaceplayer SafariPokefan2Text_ENG
.Spanish:
	jumptextfaceplayer SafariPokefan2Text_ESP
.Japanese:
	jumptextfaceplayer SafariPokefan2Text_JPN
	
SafariPokefan2Text_ENG:
	text "¡EXEGGUTOR es"
	line "mi #MON"
	cont "favorito!"

	para "¡Ojalá consiga"
	line "que uno crezca"
	cont "lo bastante para"
	cont "dar sombra a"
	cont "todo mi patio!"
	done

SafariPokefan2Text_ESP:
	text "¡COCOTERROR es"
	line "mi #MON"
	cont "favorito!"

	para "¡Ojalá consiga"
	line "que uno crezca"
	cont "lo bastante para"
	cont "dar sombra a"
	cont "todo mi patio!"
	done

SafariPokefan2Text_JPN:
	text "¡NASSY es"
	line "mi #MON"
	cont "favorito!"

	para "¡Ojalá consiga"
	line "que uno crezca"
	cont "lo bastante para"
	cont "dar sombra a"
	cont "todo mi patio!"
	done

SafariCooltrainer:
	jumptextfaceplayer SafariCooltrainerText
	
SafariCooltrainerText:
	text "La ZONA SAFARI"
	line "es un gran lugar"
	cont "para conseguir"
	cont "un equipo fuerte"
	cont "y variado."
	done
	
SafariItem:
	itemball ULTRA_BALL
	
SafarizoneSign:
	jumptext SafarizoneSignText
	
SafarizoneSignText:
	text "¡BIENVENIDOS A LA"
	line "ZONA SAFARI!"

	para "POR FAVOR,"
	line "RESPETAD EL"
	cont "ENTORNO."
	cont "¡NO TIRÉIS"
	cont "BASURA!"
	done

SafariTrash:
	jumptext SafariTrashtext
	
SafariTrashtext:
	text "Por suerte,"
	line "la papelera no"
	cont "está vacía."
	done

SafariZoneBeta_MapEvents:
	db 0, 0 ; filler

	db 2 ; warp events
	warp_event 10, 31, SAFARI_ZONE_FUCHSIA_GATE_BETA, 1
	warp_event 11, 31, SAFARI_ZONE_FUCHSIA_GATE_BETA, 2

	db 0 ; coord events

	db 2 ; bg events
	bg_event 11, 19, BGEVENT_READ, SafarizoneSign
	bg_event  8, 26, BGEVENT_READ, SafariTrash

	db 5 ; object events
	object_event  4, 20, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SafariFatman, -1
	object_event 11, 11, SPRITE_POKEFAN_M, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SafariPokefan1, -1
	object_event  3, 16, SPRITE_TEACHER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SafariPokefan2, -1
	object_event  6,  9, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SafariCooltrainer, -1
	object_event 17, 25, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SafariItem, EVENT_SAFARI_ITEMBALL
