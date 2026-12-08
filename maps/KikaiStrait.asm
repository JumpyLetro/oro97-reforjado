	const_def 2
	const KIKAISTRAIT_SWIMMER1
	const KIKAISTRAIT_SWIMMER2

GetLanguage_KikaiStrait:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

KikaiStrait_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

TrainerSwimmerfDenise:
	trainer SWIMMERF, DENISE, EVENT_BEAT_SWIMMERF_DENISE, SwimmerfDeniseSeenText, SwimmerfDeniseBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfDeniseAfterBattleText
	waitbutton
	closetext
	end


TrainerSwimmerfWendy:
	trainer SWIMMERF, WENDY, EVENT_BEAT_SWIMMERF_WENDY, SwimmerfWendySeenText, SwimmerfWendyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	callasm GetLanguage_KikaiStrait
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext SwimmerfWendyAfterBattleText_ENG
	jump .Done
.Spanish:
	writetext SwimmerfWendyAfterBattleText_ESP
	jump .Done
.Japanese:
	writetext SwimmerfWendyAfterBattleText_JPN
.Done:
	waitbutton
	closetext
	end

SwimmerfDeniseSeenText:
	text "¡No me puedo creer"
	line "el buen día que"
	cont "hace!"
	done

SwimmerfDeniseBeatenText:
	text "¡Oooh!"
	done

SwimmerfDeniseAfterBattleText:
	text "Quemarse al sol es"
	line "muy malo para la"
	cont "piel."
	para "Pero yo no uso"
	line "protección solar."
	para "No quiero ensuciar"
	line "el agua."
	done


SwimmerfWendySeenText:
	text "Por la noche,"
	line "ciertos #MON se"
	para "reúnen cerca de"
	line "la superficie."
	done

SwimmerfWendyBeatenText:
	text "¡Oh, vaya…!"
	done

SwimmerfWendyAfterBattleText_ENG:
	text "Los grupos de"
	line "STARYU se iluminan"
	cont "al mismo tiempo."
	para "Es muy bonito,"
	line "pero da miedo."
	done

SwimmerfWendyAfterBattleText_ESP:
	text "Los grupos de"
	line "EZTRELLA se ilumi-"
	cont "nan a la vez."
	para "Es muy bonito,"
	line "pero da miedo."
	done

SwimmerfWendyAfterBattleText_JPN:
	text "Los grupos de"
	line "HITODEMAN brillan"
	cont "al mismo tiempo."
	para "Es muy bonito,"
	line "pero da miedo."
	done


KikaiStrait_MapEvents:
	db 0, 0 ; filler

	db 0 ; warp events

	db 0 ; coord events

	db 0 ; bg events

	db 2 ; object events
	object_event  8,  9, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerSwimmerfDenise, -1
	object_event 11, 14, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerSwimmerfWendy, -1
