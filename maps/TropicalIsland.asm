	const_def 2
	const MEW_SPOT_2
	const MEW_SPOT_3
	const MEW_SPOT_4
	const MEW_SPOT_6
	const MEW_SPOT_7
	const MEW_SPOT_8
	const TI_SLOWKING
GetLanguage_TropicalIsland:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

TropicalIsland_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

MewTextCommon2:
	text "Miu…"
	done

MewSpot2Script:
	opentext
	writetext MewTextCommon2
	cry MEW
	waitbutton
	closetext
	special FadeOutPalettes
	playsound SFX_WARP_TO
	pause 10
	special LoadMapPalettes
	special FadeInPalettes
	disappear MEW_SPOT_2
	setevent EVENT_MEW_SPOT_2_FOUND
	setevent EVENT_SLOWKING_HINT_3
	appear MEW_SPOT_3
	clearevent EVENT_MEW_SPOT_3_FOUND
	end

MewSpot3Script:
	opentext
	writetext MewTextCommon2
	cry MEW
	waitbutton
	closetext
	special FadeOutPalettes
	playsound SFX_WARP_TO
	pause 10
	special LoadMapPalettes
	special FadeInPalettes
	disappear MEW_SPOT_3
	setevent EVENT_MEW_SPOT_3_FOUND
	setevent EVENT_SLOWKING_HINT_4
	appear MEW_SPOT_4
	clearevent EVENT_MEW_SPOT_4_FOUND
	end

MewSpot4Script:
	opentext
	writetext MewTextCommon2
	cry MEW
	waitbutton
	closetext
	special FadeOutPalettes
	playsound SFX_WARP_TO
	pause 10
	special LoadMapPalettes
	special FadeInPalettes
	disappear MEW_SPOT_4
	setevent EVENT_MEW_SPOT_4_FOUND
	setevent EVENT_SLOWKING_HINT_5
	clearevent EVENT_MEW_SPOT_5_FOUND
	end

MewSpot6Script:
	opentext
	writetext MewTextCommon2
	cry MEW
	waitbutton
	closetext
	special FadeOutPalettes
	playsound SFX_WARP_TO
	pause 10
	special LoadMapPalettes
	special FadeInPalettes
	disappear MEW_SPOT_6
	setevent EVENT_MEW_SPOT_6_FOUND
	setevent EVENT_SLOWKING_HINT_7
	appear MEW_SPOT_7
	clearevent EVENT_MEW_SPOT_7_FOUND
	end

MewSpot7Script:
	opentext
	writetext MewTextCommon2
	cry MEW
	waitbutton
	closetext
	special FadeOutPalettes
	playsound SFX_WARP_TO
	pause 10
	special LoadMapPalettes
	special FadeInPalettes
	disappear MEW_SPOT_7
	setevent EVENT_MEW_SPOT_7_FOUND
	setevent EVENT_SLOWKING_HINT_8
	appear MEW_SPOT_8
	clearevent EVENT_MEW_SPOT_8_FOUND
	end

MewTextPrebattle:
	text "Miuu…"
	done

MewSpot8Script:
	opentext
	writetext MewTextPrebattle
	cry MEW
	waitbutton
	pause 15
	closetext
	setevent EVENT_MEW_FOUGHT
	setevent EVENT_MEW_SPOT_8_FOUND
	writecode VAR_BATTLETYPE, BATTLETYPE_LEGENDKANTO
	loadwildmon MEW, 50
	startbattle
	disappear MEW_SPOT_8
	reloadmapafterbattle
	end
	

SlowkingScript:
	faceplayer
	opentext
	checkevent EVENT_MEW_FOUGHT
	iftrue .SlowkingFinal
	checkevent EVENT_SLOWKING_HINT_8
	iftrue .Hint8
	checkevent EVENT_SLOWKING_HINT_7
	iftrue .Hint7
	checkevent EVENT_SLOWKING_HINT_6
	iftrue .Hint6
	checkevent EVENT_SLOWKING_HINT_5
	iftrue .Hint5
	checkevent EVENT_SLOWKING_HINT_4
	iftrue .Hint4
	checkevent EVENT_SLOWKING_HINT_3
	iftrue .Hint3
	checkevent EVENT_SLOWKING_HINT_2
	iftrue .Hint2
	callasm GetLanguage_TropicalIsland
	ifequal GBPRINTER_NORMAL, .Spanish10
	ifequal GBPRINTER_DARKER, .Spanish10
	ifequal GBPRINTER_DARKEST, .Japanese10
.English10:
	writetext SlowkingHint1IntroText_ENG
	jump .Continue10
.Spanish10:
	writetext SlowkingHint1IntroText_ESP
	jump .Continue10
.Japanese10:
	writetext SlowkingHint1IntroText_JPN
	jump .Continue10

.Continue10:
	waitbutton
	callasm GetLanguage_TropicalIsland
	ifequal GBPRINTER_NORMAL, .Spanish9
	ifequal GBPRINTER_DARKER, .Spanish9
	ifequal GBPRINTER_DARKEST, .Japanese9
.English9:
	writetext SlowkingPointsText_ENG
	jump .Continue9
.Spanish9:
	writetext SlowkingPointsText_ESP
	jump .Continue9
.Japanese9:
	writetext SlowkingPointsText_JPN
	jump .Continue9

.Continue9:
	waitbutton
	writetext SlowkingHint1Text
	jump .finish
.Hint8
	callasm GetLanguage_TropicalIsland
	ifequal GBPRINTER_NORMAL, .Spanish8
	ifequal GBPRINTER_DARKER, .Spanish8
	ifequal GBPRINTER_DARKEST, .Japanese8
.English8:
	writetext SlowkingPointsText_ENG
	jump .Continue8
.Spanish8:
	writetext SlowkingPointsText_ESP
	jump .Continue8
.Japanese8:
	writetext SlowkingPointsText_JPN
	jump .Continue8

.Continue8:
	waitbutton
	writetext SlowkingHint8Text
	jump .finish
.Hint7
	callasm GetLanguage_TropicalIsland
	ifequal GBPRINTER_NORMAL, .Spanish7
	ifequal GBPRINTER_DARKER, .Spanish7
	ifequal GBPRINTER_DARKEST, .Japanese7
.English7:
	writetext SlowkingPointsText_ENG
	jump .Continue7
.Spanish7:
	writetext SlowkingPointsText_ESP
	jump .Continue7
.Japanese7:
	writetext SlowkingPointsText_JPN
	jump .Continue7

.Continue7:
	waitbutton
	writetext SlowkingHint7Text
	jump .finish
.Hint6
	callasm GetLanguage_TropicalIsland
	ifequal GBPRINTER_NORMAL, .Spanish6
	ifequal GBPRINTER_DARKER, .Spanish6
	ifequal GBPRINTER_DARKEST, .Japanese6
.English6:
	writetext SlowkingPointsText_ENG
	jump .Continue6
.Spanish6:
	writetext SlowkingPointsText_ESP
	jump .Continue6
.Japanese6:
	writetext SlowkingPointsText_JPN
	jump .Continue6

.Continue6:
	waitbutton
	writetext SlowkingHint6Text
	jump .finish
.Hint5
	callasm GetLanguage_TropicalIsland
	ifequal GBPRINTER_NORMAL, .Spanish5
	ifequal GBPRINTER_DARKER, .Spanish5
	ifequal GBPRINTER_DARKEST, .Japanese5
.English5:
	writetext SlowkingHint5Text_ENG
	jump .Continued_79
.Spanish5:
	writetext SlowkingHint5Text_ESP
	jump .Continued_79
.Japanese5:
	writetext SlowkingHint5Text_JPN
	jump .Continued_79

.Continued_79:
	waitbutton
	writetext SlowkingHint5EndText
	jump .Continue5

.Continue5:
	jump .finish
.Hint4
	callasm GetLanguage_TropicalIsland
	ifequal GBPRINTER_NORMAL, .Spanish4
	ifequal GBPRINTER_DARKER, .Spanish4
	ifequal GBPRINTER_DARKEST, .Japanese4
.English4:
	writetext SlowkingPointsText_ENG
	jump .Continue4
.Spanish4:
	writetext SlowkingPointsText_ESP
	jump .Continue4
.Japanese4:
	writetext SlowkingPointsText_JPN
	jump .Continue4

.Continue4:
	waitbutton
	writetext SlowkingHint4Text
	jump .finish
.Hint3
	callasm GetLanguage_TropicalIsland
	ifequal GBPRINTER_NORMAL, .Spanish3
	ifequal GBPRINTER_DARKER, .Spanish3
	ifequal GBPRINTER_DARKEST, .Japanese3
.English3:
	writetext SlowkingPointsText_ENG
	jump .Continue3
.Spanish3:
	writetext SlowkingPointsText_ESP
	jump .Continue3
.Japanese3:
	writetext SlowkingPointsText_JPN
	jump .Continue3

.Continue3:
	waitbutton
	writetext SlowkingHint3Text
	jump .finish
.Hint2
	callasm GetLanguage_TropicalIsland
	ifequal GBPRINTER_NORMAL, .Spanish2
	ifequal GBPRINTER_DARKER, .Spanish2
	ifequal GBPRINTER_DARKEST, .Japanese2
.English2:
	writetext SlowkingPointsText_ENG
	jump .Continue2
.Spanish2:
	writetext SlowkingPointsText_ESP
	jump .Continue2
.Japanese2:
	writetext SlowkingPointsText_JPN
	jump .Continue2

.Continue2:
	waitbutton
	writetext SlowkingHint2Text
	jump .finish
.SlowkingFinal
	writetext SlowkingFinalIntroText
	waitbutton
	callasm GetLanguage_TropicalIsland
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext SlowkingFinalText_ENG
	jump .Continue
.Spanish:
	writetext SlowkingFinalText_ESP
	jump .Continue
.Japanese:
	writetext SlowkingFinalText_JPN
	jump .Continue

.Continue:
	waitbutton
	writetext SlowkingFinalText
.finish
	waitbutton
	closetext
	end
	
	
SlowkingPointsText_ENG:
	text "SLOWKING"
	line "señala…"
	done

SlowkingPointsText_ESP:
	text "FLEMONARCA"
	line "señala…"
	done

SlowkingPointsText_JPN:
	text "YADOKING"
	line "señala…"
	done

SlowkingHint5Text_ENG:
	text "SLOWKING"
	line "vuelve a señalar"
	done

SlowkingHint5Text_ESP:
	text "FLEMONARCA"
	line "vuelve a señalar"
	done

SlowkingHint5Text_JPN:
	text "YADOKING"
	line "vuelve a señalar"
	done

SlowkingFinalText_ENG:
	text "SLOWKING"
	line "asiente…"
	done

SlowkingFinalText_ESP:
	text "FLEMONARCA"
	line "asiente…"
	done

SlowkingFinalText_JPN:
	text "YADOKING"
	line "asiente…"
	done

SlowkingHint1IntroText_ENG:
	text "…"
	line "Slow…"
	done

SlowkingHint1IntroText_ESP:
	text "…"
	line "Flemo…"
	done

SlowkingHint1IntroText_JPN:
	text "…"
	line "Yado…"
	done

SlowkingHint1Text:
	text "la selva, como si"
	line "intentase decirte"
	cont "algo…"
	done

SlowkingHint2Text:
	text "un punto lejano"
	line "del noreste de la"
	cont "isla…"
	done

SlowkingHint3Text:
	text "la parte superior"
	line "de la isla…"
	done

SlowkingHint4Text:
	text "un punto lejano al"
	line "oeste de la isla…"
	done

SlowkingHint6Text:
	text "a lo largo de la"
	line "playa…"
	done

SlowkingHint7Text:
	text "un punto lejano al"
	line "norte de la isla…"
	done

SlowkingHint8Text:
	text "el punto más alto"
	line "de toda la isla…"
	done

SlowkingFinalIntroText:
	text "<……> <……>"
	done

SlowkingFinalText:
	text "en señal de"
	line "aprobación…"
	done

SlowkingHint5EndText:
	text "la selva…"
	done

TropicalIsland_MapEvents:
	db 0, 0 ; filler

	db 6 ; warp events
	warp_event 42, 36, TROPICAL_ISLAND_JUNGLE, 1
	warp_event 43, 36, TROPICAL_ISLAND_JUNGLE, 2
	warp_event 44, 22, TROPICAL_ISLAND_JUNGLE, 3
	warp_event 44, 23, TROPICAL_ISLAND_JUNGLE, 4
	warp_event 29, 44, TROPICAL_ISLAND_JUNGLE, 5
	warp_event 29, 45, TROPICAL_ISLAND_JUNGLE, 6

	db 0 ; coord events

	db 0 ; bg events

	db 7 ; object events
	object_event 55, 14, SPRITE_JYNX, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, MewSpot2Script, EVENT_MEW_SPOT_2_FOUND
	object_event 28, 20, SPRITE_JYNX, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, MewSpot3Script, EVENT_MEW_SPOT_3_FOUND
	object_event  3, 20, SPRITE_JYNX, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, MewSpot4Script, EVENT_MEW_SPOT_4_FOUND
	object_event 51, 34, SPRITE_JYNX, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, MewSpot6Script, EVENT_MEW_SPOT_6_FOUND
	object_event 37,  7, SPRITE_JYNX, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, MewSpot7Script, EVENT_MEW_SPOT_7_FOUND
	object_event 22,  4, SPRITE_JYNX, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, MewSpot8Script, EVENT_MEW_SPOT_8_FOUND
	object_event 49, 56, SPRITE_SLOWPOKE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SlowkingScript, -1
	
