	const_def 2 ; object constants
	const OAKS_KANTO_LAB_AIDE1
	const OAKS_KANTO_LAB_AIDE2

OaksLabKanto_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

OaksLabKantoBookshelf:
	jumpstd difficultbookshelf

OaksLabKantoPoster1:
	jumptext OaksLabKantoPoster1Text

OaksLabKantoPoster2:
	jumptext OaksLabKantoPoster2Text
	
OaksLabKantoPC:
	jumptext OaksLabKantoPCText

OaksLabKantoPoster1Text:
	text "Pulsa START para"
	line "acceder al MENÚ."
	done

OaksLabKantoPoster2Text:
	text "La opción GUARDAR"
	line "está en el MENÚ."
	para "Utilízala con"
	line "frecuencia."
	done

OaksLabKantoPCText:
	text "No está encendido…"
	done

KantoAide1:
	jumptextfaceplayer KantoAide1Text
	
KantoAide1Text:
	text "Cuando el PROF."
	line "se mudó a PUEBLO"
	cont "SILENTE, tuvimos"
	cont "quedarnos y empa-"
	cont "quetar las cosas"
	cont "del antiguo"
	cont "laboratorio."
	
	para "Supongo que es"
	line "mucho más fácil"
	cont "estudiar a los"
	cont "#MON en el"
	cont "campo que en la"
	cont "urbana KANTO."
	done

KantoAide2:
	checkevent EVENT_GIVEN_BALL_FROM_AIDE
	iftrue AideGivenLevelBall
	faceplayer
	opentext
	writetext AideGivingLevelBallText
	buttonsound
	verbosegiveitem LEVEL_BALL
	iffalse .noroom
	setevent EVENT_GIVEN_BALL_FROM_AIDE
	writetext AideGivenLevelBallText
.noroom
	waitbutton
	closetext
	end
	
AideGivenLevelBall:
	jumptextfaceplayer AideGivenLevelBallText

AideGivingLevelBallText:
	text "El PROF. OAK"
	line "encargó un montón"
	cont "de # BALLS"
	cont "especiales para su"
	cont "investigación."
	
	para "No paro de encon-"
	line "trarlas mientras"
	cont "recojo."
	
	para "Toma. Seguro"
	line "que tú les"
	cont "darás mejor"
	cont "uso que yo."
	done

AideGivenLevelBallText:
	text "Me dijo que muchas"
	line "de esas BALLS"
	cont "las fabricó el"
	cont "mismísimo KURT"
	cont "de CIUDAD PAGOTA."
	
	para "¡Dales buen uso!"
	done


OaksLabKanto_MapEvents:
	db 0, 0 ; filler

	db 2 ; warp events
	warp_event  3,  7, KANTO_REGION, 18
	warp_event  4,  7, KANTO_REGION, 19

	db 0 ; coord events

	db 7 ; bg events
	bg_event  0,  5, BGEVENT_READ, OaksLabKantoBookshelf
	bg_event  1,  5, BGEVENT_READ, OaksLabKantoBookshelf
	bg_event  7,  5, BGEVENT_READ, OaksLabKantoBookshelf
	bg_event  6,  5, BGEVENT_READ, OaksLabKantoBookshelf
	bg_event  2,  0, BGEVENT_READ, OaksLabKantoPoster1
	bg_event  4,  0, BGEVENT_READ, OaksLabKantoPoster2
	bg_event  0,  1, BGEVENT_READ, OaksLabKantoPC

	db 2 ; object events
	object_event  2,  3, SPRITE_SCIENTIST, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, KantoAide1, -1
	object_event  5,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, KantoAide2, -1
