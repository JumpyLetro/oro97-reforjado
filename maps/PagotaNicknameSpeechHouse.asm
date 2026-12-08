	const_def 2 ; object constants
	const PAGOTANICKNAMESPEECHHOUSE_TEACHER
	const PAGOTANICKNAMESPEECHHOUSE_LASS
	const PAGOTANICKNAMESPEECHHOUSE_BIRD

GetLanguage_PagotaNicknameSpeechHouse:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

PagotaNicknameSpeechHouse_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

PagotaNicknameSpeechHouseTeacherScript:
	jumptextfaceplayer PagotaNicknameSpeechHouseTeacherText

PagotaNicknameSpeechHouseLassScript:
	faceplayer 	
	opentext 	
	callasm GetLanguage_PagotaNicknameSpeechHouse
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext PagotaNicknameSpeechHouseLassText_ENG
	jump .Continue
.Spanish:
	writetext PagotaNicknameSpeechHouseLassText_ESP
	jump .Continue
.Japanese:
	writetext PagotaNicknameSpeechHouseLassText_JPN
	jump .Continue
.Continue:
	waitbutton 	
	closetext 	
	end

PagotaNicknameSpeechHouseBirdScript:
	faceplayer
	opentext
	callasm GetLanguage_PagotaNicknameSpeechHouse
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext PagotaNicknameSpeechHouseBirdText_ENG
	jump .Continue
.Spanish:
	writetext PagotaNicknameSpeechHouseBirdText_ESP
	jump .Continue
.Japanese:
	writetext PagotaNicknameSpeechHouseBirdText_JPN
	jump .Continue

.Continue:
	cry PIDGEY
	waitbutton
	closetext
	end

PagotaNicknameSpeechHouseTeacherText:
	text "Usa los nombres"
	line "de sus comidas"
	cont "favoritas."
	para "Quiero decir,"
	line "como motes para"
	cont "sus #MON."
	done

PagotaNicknameSpeechHouseLassText_ENG:
	text "¡A mi PIDGEY le"
	line "llamo FRESITA!"
	done
PagotaNicknameSpeechHouseLassText_ESP:
	text "¡A mi PICHOMINO le"
	line "llamo FRESITA!"
	done
PagotaNicknameSpeechHouseLassText_JPN:
	text "¡A mi POPPO le"
	line "llamo FRESITA!"
	done

PagotaNicknameSpeechHouseBirdText_ENG:
	text "FRESITA: ¡Pidgey!"
	done

PagotaNicknameSpeechHouseBirdText_ESP:
	text "FRESITA: ¡Pichomí!"
	done

PagotaNicknameSpeechHouseBirdText_JPN:
	text "FRESITA: ¡Poppo!"
	done

PagotaNicknameSpeechHouse_MapEvents:
	db 0, 0 ; filler

	db 2 ; warp events
	warp_event  3,  7, PAGOTA_CITY, 4
	warp_event  4,  7, PAGOTA_CITY, 4

	db 0 ; coord events

	db 0 ; bg events

	db 3 ; object events
	object_event  2,  3, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PagotaNicknameSpeechHouseTeacherScript, -1
	object_event  6,  4, SPRITE_LASS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, PagotaNicknameSpeechHouseLassScript, -1
	object_event  5,  2, SPRITE_BIRD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, PagotaNicknameSpeechHouseBirdScript, -1
