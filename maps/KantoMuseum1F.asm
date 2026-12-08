	const_def 2 ; object constants
	const MUSEUM_NPC_1
	const MUSEUM_NPC_2
	const MUSEUM_NPC_3
	const MUSEUM_NPC_4
	const MUSEUM_NPC_5
GetLanguage_KantoMuseum1F:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

KantoMuseum1F_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

MuseumCounterScientist:
	turnobject MUSEUM_NPC_1, LEFT
	jumptext MuseumCounterScientistText
	
MuseumCounterScientistBottom:
	turnobject MUSEUM_NPC_1, DOWN
	jumptext MuseumCounterScientistText
	
MuseumCounterScientistText:
	text "¡Bienvenidos al"
	line "MUSEO DE LA"
	cont "CIENCIA!"
	
	para "¡Disfrutad!"
	done
	
MuseumCounterScientistBehind:
	jumptextfaceplayer MuseumCounterScientistBehindText
	
MuseumCounterScientistBehindText:
	text "Eh… Preferiría"
	line "que entraras"
	cont "por la puerta"
	cont "principal."
	done

MuseumGramps:
	jumptextfaceplayer MuseumGrampsText

MuseumGrampsText:
	text "Solo soy el"
	line "conserje, pero"
	cont "paso tanto tiempo"
	cont "entre huesos que"
	cont "casi podría"
	cont "decir que soy"
	cont "paleontólogo."
	done

MuseumScientistAmber:
	callasm GetLanguage_KantoMuseum1F
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	checkevent EVENT_PICKED_UP_OLD_AMBER
	iftrue .aftertext_ENG_16
	jumptextfaceplayer MuseumScientistAmberText_ENG
	jump .Continue
.Spanish:
	checkevent EVENT_PICKED_UP_OLD_AMBER
	iftrue .aftertext_ESP_16
	jumptextfaceplayer MuseumScientistAmberText_ESP
	jump .Continue
.Japanese:
	checkevent EVENT_PICKED_UP_OLD_AMBER
	iftrue .aftertext_JPN_16
	jumptextfaceplayer MuseumScientistAmberText_JPN
.aftertext_ENG_16
	jumptextfaceplayer ScientistAfterAmberTakenText_ESP
.aftertext_ESP_16
	jumptextfaceplayer ScientistAfterAmberTakenText_ENG
.aftertext_JPN_16
	jumptextfaceplayer ScientistAfterAmberTakenText_JPN

.Continue:
MuseumScientistAmberText_ENG:
	text "¡Eh! ¡Tienes pinta"
	line "de entrenar"
	cont "#MON!"

	para "¡Hoy es tu día"
	line "de suerte!"

	para "Acabo de terminar"
	line "de investigar"
	cont "este ÁMBAR VIEJO"
	cont "y no hay duda de"
	cont "que contiene ADN"
	cont "de un #MON"
	cont "prehistórico."

	para "¡Si lo llevas al"
	line "LABORATORIO de"
	cont "ISLA CANELA,"
	cont "obtendrás un"
	cont "AERODACTYL!"

	para "¿Cómo lo sé?"
	line "¡Yo lo descubrí!"
	done
MuseumScientistAmberText_ESP:
	text "¡Eh! ¡Tienes pinta"
	line "de entrenar"
	cont "#MON!"

	para "¡Hoy es tu día"
	line "de suerte!"

	para "Acabo de terminar"
	line "de investigar"
	cont "este ÁMBAR VIEJO"
	cont "y no hay duda de"
	cont "que contiene ADN"
	cont "de un #MON"
	cont "prehistórico."

	para "¡Si lo llevas al"
	line "LABORATORIO de"
	cont "ISLA CANELA,"
	cont "obtendrás un"
	cont "PTERANO!"

	para "¿Cómo lo sé?"
	line "¡Yo lo descubrí!"
	done
MuseumScientistAmberText_JPN:
	text "¡Eh! ¡Tienes pinta"
	line "de entrenar"
	cont "#MON!"

	para "¡Hoy es tu día"
	line "de suerte!"

	para "Acabo de terminar"
	line "de investigar"
	cont "este ÁMBAR VIEJO"
	cont "y no hay duda de"
	cont "que contiene ADN"
	cont "de un #MON"
	cont "prehistórico."

	para "¡Si lo llevas al"
	line "LABORATORIO de"
	cont "ISLA CANELA,"
	cont "obtendrás un"
	cont "PTERA!"

	para "¿Cómo lo sé?"
	line "¡Yo lo descubrí!"
	done

ScientistAfterAmberTakenText_ENG:
	text "¿Te lo llevas?"

	para "Bueno, mucha"
	line "suerte. He oído"
	cont "que criar un"
	cont "AERODACTYL no"
	cont "es nada fácil."

	para "¡Son muy"
	line "feroces!"
	done

ScientistAfterAmberTakenText_ESP:
	text "¿Te lo llevas?"

	para "Bueno, mucha"
	line "suerte. He oído"
	cont "que criar un"
	cont "PTERANO no"
	cont "es nada fácil."

	para "¡Son muy"
	line "feroces!"
	done

ScientistAfterAmberTakenText_JPN:
	text "¿Te lo llevas?"

	para "Bueno, mucha"
	line "suerte. He oído"
	cont "que criar un"
	cont "PTERA no"
	cont "es nada fácil."

	para "¡Son muy"
	line "feroces!"
	done

MuseumOtherScientist:
	jumptextfaceplayer MuseumOtherScientistText
	
MuseumOtherScientistText:
	text "¿Qué pasa con los"
	line "críos que se"
	cont "cuelan por aquí?"

	para "¡Bah! Pero no"
	line "rompas ni robes"
	cont "nada, ¿entendido?"
	done

OldAmberItemSprite:
	itemball OLD_AMBER

KabutopsFossil:
	callasm GetLanguage_KantoMuseum1F
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	jumptext KabutopsFossilText_ENG
.Spanish:
	jumptext KabutopsFossilText_ESP
.Japanese:
	jumptext KabutopsFossilText_ENG

KabutopsFossilText_ENG:
	text "¡Uau! ¡Es un"
	line "esqueleto completo"
	cont "de un KABUTOPS!"
	done

KabutopsFossilText_ESP:
	text "¡Uau! ¡Es un"
	line "esqueleto completo"
	cont "de un KABUTOPE!"
	done

AerodactylFossil:
	callasm GetLanguage_KantoMuseum1F
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	jumptext AerodactylFossilText_ENG
.Spanish:
	jumptext AerodactylFossilText_ESP
.Japanese:
	jumptext AerodactylFossilText_JPN

AerodactylFossilText_ENG:
	text "¡Uau! ¡Es un"
	line "esqueleto completo"
	cont "de un AERODACTYL!"
	done

AerodactylFossilText_ESP:
	text "¡Uau! ¡Es un"
	line "esqueleto completo"
	cont "de un PTERANO!"
	done

AerodactylFossilText_JPN:
	text "¡Uau! ¡Es un"
	line "esqueleto completo"
	cont "de un PTERA!"
	done


KantoMuseum1F_MapEvents:
	db 0, 0 ; filler

	db 5 ; warp events
	warp_event 10,  7, KANTO_REGION, 39
	warp_event 11,  7, KANTO_REGION, 39
	warp_event 16,  7, KANTO_REGION, 40
	warp_event 17,  7, KANTO_REGION, 40
	warp_event  7,  7, KANTO_MUSEUM_2F,1

	db 0 ; coord events

	db 4 ; bg events
	bg_event 2,  3, BGEVENT_READ, KabutopsFossil
	bg_event 2,  6, BGEVENT_READ, AerodactylFossil
	bg_event 11,  4, BGEVENT_READ, MuseumCounterScientist
	bg_event 12,  5, BGEVENT_READ, MuseumCounterScientistBottom

	db 5 ; object events
	object_event  $c, $4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MuseumCounterScientistBehind, -1
	object_event  $1, $4, SPRITE_GRAMPS, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MuseumGramps, -1
	object_event  $f, $2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MuseumScientistAmber, -1
	object_event  $11, $4, SPRITE_SCIENTIST, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MuseumOtherScientist, -1
	object_event  $10, $2, SPRITE_OLD_AMBER, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, OldAmberItemSprite, EVENT_PICKED_UP_OLD_AMBER

