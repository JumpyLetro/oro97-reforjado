GetLanguage_JadeForestSnorlaxRoom:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

	const_def 2 ; object constants
	const JADE_FOREST_SNORLAX_ROOM_SNORLAX

JadeForestSnorlaxRoom_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks


JadeForestSnorlax:
	opentext
	callasm GetLanguage_JadeForestSnorlaxRoom
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext SnorlaxText_ENG
	yesorno
	iffalse DontDisturbSnorlaxScript
	writetext SnorlaxText2_ENG
	waitbutton
	closetext
	pause 10
	opentext
	writetext SnorlaxText3_ENG
	jump .Continue
.Spanish:
	writetext SnorlaxText_ESP
	yesorno
	iffalse DontDisturbSnorlaxScript
	writetext SnorlaxText2_ESP
	waitbutton
	closetext
	pause 10
	opentext
	writetext SnorlaxText3_ESP
	jump .Continue
.Japanese:
	writetext SnorlaxText_JPN
	yesorno
	iffalse DontDisturbSnorlaxScript
	writetext SnorlaxText2_JPN
	waitbutton
	closetext
	pause 10
	opentext
	writetext SnorlaxText3_JPN
	jump .Continue

.Continue:
	cry SNORLAX
	pause 15
	closetext
	setevent EVENT_JADE_FOREST_SNORLAX
	loadwildmon SNORLAX, 30
	startbattle
	disappear JADE_FOREST_SNORLAX_ROOM_SNORLAX
	reloadmapafterbattle
	end
	
DontDisturbSnorlaxScript:
	writetext SnorlaxAloneText
	waitbutton
	closetext
	end
	
SnorlaxAloneText:
	text "Mejor dejarlo"
	line "solo…"
	done
	
SnorlaxText_ENG:
	text "Este SNORLAX"
	line "parece inquieto…"
	para "¿Quieres"
	line "molestarlo?"
	done
SnorlaxText_ESP:
	text "Este RONQUILÓN"
	line "parece inquieto…"
	para "¿Quieres"
	line "molestarlo?"
	done
SnorlaxText_JPN:
	text "Este KABIGON"
	line "parece inquieto…"
	para "¿Quieres"
	line "molestarlo?"
	done
	
SnorlaxText2_ENG:
	text "Has empujado al"
	line "SNORLAX…"
	para "¡Se ha despertado!"
	done

SnorlaxText2_ESP:
	text "Has empujado al"
	line "RONQUILÓN…"
	para "¡Se ha despertado!"
	done

SnorlaxText2_JPN:
	text "Has empujado al"
	line "KABIGON…"
	para "¡Se ha despertado!"
	done

SnorlaxText3_ENG:
	text "SNORLAX:"
	line "¿Snor?"
	done

SnorlaxText3_ESP:
	text "RONQUILÓN:"
	line "¿Lón?"
	done

SnorlaxText3_JPN:
	text "KABIGON:"
	line "¿Gon?"
	done

JadeForestSnorlaxRoom_MapEvents:
	db 0, 0 ; filler

	db 2 ; warp events
	warp_event  4, 15, JADE_FOREST, 5
	warp_event  5, 15, JADE_FOREST, 6

	db 0 ; coord events

	db 0 ; bg events

	db 1 ; object events
	object_event  3,  3, SPRITE_BIG_SNORLAX, SPRITEMOVEDATA_BIGDOLLSYM, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JadeForestSnorlax, EVENT_JADE_FOREST_SNORLAX

