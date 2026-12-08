	const_def 2 ; object constants
	const NAGO_CHARMANDER_HOUSE_NPC1
	const NAGO_CHARMANDER_HOUSE_NPC2
	const NAGO_CHARMANDER_HOUSE_NPC3
	const NAGO_CHARMANDER_HOUSE_NPC4
	const NAGO_CHARMANDER_HOUSE_NPC5
	const NAGO_CHARMANDER_HOUSE_NPC6

GetLanguage_NagoCharmanderHouse:
	ld a, [wGBPrinter]
	ld [wScriptVar], a
	ret

NagoCharmanderHouse_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

NagoCharmanderHouseCharmander:
	opentext
	callasm GetLanguage_NagoCharmanderHouse
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext NagoCharmanderHouseCharmanderText_ENG
	jump .Continue
.Spanish:
	writetext NagoCharmanderHouseCharmanderText_ESP
	jump .Continue
.Japanese:
	writetext NagoCharmanderHouseCharmanderText_JPN
	jump .Continue

.Continue:
	cry CHARMANDER
	waitbutton
	closetext
	end

NagoCharmanderHouseTeacher:
	faceplayer
	opentext
	checkevent EVENT_NAGO_VILLAGE_RECEIVED_CHARMANDER
	iftrue .AlreadyGotCharmander
	callasm GetLanguage_NagoCharmanderHouse
	ifequal GBPRINTER_NORMAL, .Spanish3
	ifequal GBPRINTER_DARKER, .Spanish3
	ifequal GBPRINTER_DARKEST, .Japanese3
.English3:
	writetext ILoveCharmanderText_ENG
	jump .Continue3
.Spanish3:
	writetext ILoveCharmanderText_ESP
	jump .Continue3
.Japanese3:
	writetext ILoveCharmanderText_JPN
	jump .Continue3

.Continue3:
	yesorno
	iffalse .DontTakeCharmander
	checkcode VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, .PartyFullCharmander
	callasm GetLanguage_NagoCharmanderHouse
	ifequal GBPRINTER_NORMAL, .Spanish2
	ifequal GBPRINTER_DARKER, .Spanish2
	ifequal GBPRINTER_DARKEST, .Japanese2
.English2:
	writetext UnknownText_0x7e355a_ENG
	jump .Continue2
.Spanish2:
	writetext UnknownText_0x7e355a_ESP
	jump .Continue2
.Japanese2:
	writetext UnknownText_0x7e355a_JPN
	jump .Continue2

.Continue2:
	playsound SFX_CAUGHT_MON
	waitsfx
	givepoke CHARMANDER, 5
	writetext GiveCharmanderText
	waitbutton
	disappear NAGO_CHARMANDER_HOUSE_NPC1
	closetext
	setevent EVENT_NAGO_VILLAGE_RECEIVED_CHARMANDER
	end

.AlreadyGotCharmander:
	callasm GetLanguage_NagoCharmanderHouse
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext AlreadyGotCharmanderText_ENG
	jump .Continue
.Spanish:
	writetext AlreadyGotCharmanderText_ESP
	jump .Continue
.Japanese:
	writetext AlreadyGotCharmanderText_JPN
	jump .Continue

.Continue:
	waitbutton
	closetext
	end

.DontTakeCharmander:
	writetext NoCharmanderText
	waitbutton
	closetext
	end

.PartyFullCharmander:
	writetext PartyFullCharmanderText
	waitbutton
	closetext
	end

UnknownText_0x7e355a_ENG:
	text "<PLAYER> recibió a"
	line "CHARMANDER."
	done

UnknownText_0x7e355a_ESP:
	text "<PLAYER> recibió a"
	line "SALAMECHA."
	done

UnknownText_0x7e355a_JPN:
	text "<PLAYER> recibió a"
	line "HITOKAGE."
	done

PartyFullCharmanderText:
	text "¡Ya llevas muchos"
	line "#MON en tu"
	cont "equipo!"
	done

NoCharmanderText:
	text "¿No te gustan"
	line "tanto como a mí?"
	done

AlreadyGotCharmanderText_ENG:
	text "¡Mis queridos"
	line "CHARMANDER son lo"
	cont "que más me gusta!"
	done

AlreadyGotCharmanderText_ESP:
	text "¡Mis queridos"
	line "SALAMECHAS son lo"
	cont "que más me gusta!"
	done

AlreadyGotCharmanderText_JPN:
	text "¡Mis queridos"
	line "HITOKAGE son lo"
	cont "que más me gusta!"
	done

NagoCharmanderHouseCharmanderText_ENG:
	text "CHARMANDER: ¡Char!"
	done

NagoCharmanderHouseCharmanderText_ESP:
	text "SALAMECHA: ¡Sala!"
	done

NagoCharmanderHouseCharmanderText_JPN:
	text "HITOKAGE: ¡Hito!"
	done

ILoveCharmanderText_ENG:
	text "¡Adoro a los"
	line "CHARMANDER!"
	para "¡Son lo más mono"
	line "de este mundo!"
	para "Mi objetivo en la"
	line "vida es compartir"
	para "mi amor por los"
	line "CHARMANDER con el"
	cont "resto del mundo."
	para "¿Quieres uno?"
	done

ILoveCharmanderText_ESP:
	text "¡Adoro a los"
	line "SALAMECHAS!"
	para "¡Son lo más mono"
	line "de este mundo!"
	para "Mi objetivo en la"
	line "vida es compartir"
	para "mi amor por los"
	line "SALAMECHAS con el"
	cont "resto del mundo."
	para "¿Quieres uno?"
	done

ILoveCharmanderText_JPN:
	text "¡Adoro a los"
	line "HITOKAGE!"
	para "¡Son lo más mono"
	line "de este mundo!"
	para "Mi objetivo en la"
	line "vida es compartir"
	para "mi amor por los"
	line "HITOKAGE con el"
	cont "resto del mundo."
	para "¿Quieres uno?"
	done

GiveCharmanderText:
	text "¡Cuídalo mucho,"
	line "cielo!"
	done

NagoCharmanderHouse_MapEvents:
	db 0, 0 ; filler

	db 2 ; warp events
	warp_event  4,  7, NAGO_VILLAGE, 3
	warp_event  5,  7, NAGO_VILLAGE, 3

	db 0 ; coord events

	db 0 ; bg events

	db 7 ; object events
	object_event  9,  7, SPRITE_CHARMANDER, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, NagoCharmanderHouseCharmander, EVENT_NAGO_VILLAGE_RECEIVED_CHARMANDER
	object_event  6,  2, SPRITE_CHARMANDER, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, NagoCharmanderHouseCharmander, -1
	object_event  8,  1, SPRITE_CHARMANDER, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, NagoCharmanderHouseCharmander, -1
	object_event  4,  5, SPRITE_CHARMANDER, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, NagoCharmanderHouseCharmander, -1
	object_event  2,  3, SPRITE_CHARMANDER, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, NagoCharmanderHouseCharmander, -1
	object_event  1,  4, SPRITE_CHARMANDER, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, NagoCharmanderHouseCharmander, -1
	object_event  7,  4, SPRITE_TEACHER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, NagoCharmanderHouseTeacher, -1
