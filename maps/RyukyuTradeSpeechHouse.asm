	const_def 2 ; object constants
	const CERULEANTRADESPEECHHOUSE_GRANNY
	const CERULEANTRADESPEECHHOUSE_GRAMPS
	const CERULEANTRADESPEECHHOUSE_RHYDON
	const CERULEANTRADESPEECHHOUSE_ZUBAT
GetLanguage_RyukyuTradeSpeechHouse:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

RyukyuTradeSpeechHouse_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

RyukyuTradeSpeechHouseGrannyScript:
	jumptextfaceplayer RyukyuTradeSpeechHouseGrannyText

RyukyuTradeSpeechHouseGrampsScript:
	jumptextfaceplayer RyukyuTradeSpeechHouseGrampsText

RyukyuTradeSpeechHouseRhydonScript:
	opentext
	callasm GetLanguage_RyukyuTradeSpeechHouse
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext RyukyuTradeSpeechHouseRhydonText_ENG
	jump .Continue
.Spanish:
	writetext RyukyuTradeSpeechHouseRhydonText_ESP
	jump .Continue
.Japanese:
	writetext RyukyuTradeSpeechHouseRhydonText_JPN
	jump .Continue
.Continue:
	cry KANGASKHAN
	waitbutton
	closetext
	end

RyukyuTradeSpeechHouseZubatScript:
	opentext
	callasm GetLanguage_RyukyuTradeSpeechHouse
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
.English:
	writetext RyukyuTradeSpeechHouseZubatText_ENG
	jump .Done
.Spanish:
	writetext RyukyuTradeSpeechHouseZubatText_ESP
	jump .Done
.Done:
	cry ZUBAT
	waitbutton
	closetext
	end

RyukyuTradeSpeechHouseGrannyText:
	text "Mi marido vive"
	line "feliz con los"
	para "#MON que ha"
	line "intercambiado."
	done

RyukyuTradeSpeechHouseGrampsText:
	text "Soy tan feliz…"
	done

RyukyuTradeSpeechHouseRhydonText_ENG:
	text "KANGASKHAN:"
	line "Kangas, kangas."
	done
RyukyuTradeSpeechHouseRhydonText_ESP:
	text "KANGURO:"
	line "Kangu, kangu."
	done
RyukyuTradeSpeechHouseRhydonText_JPN:
	text "GARURA:"
	line "Garu, garu."
	done

RyukyuTradeSpeechHouseZubatText_ENG:
	text "ZUBAT: Zu, zubaa."
	done

RyukyuTradeSpeechHouseZubatText_ESP:
	text "VAMPEQUE: Va, vaa."
	done


RyukyuTradeSpeechHouse_MapEvents:
	db 0, 0 ; filler

	db 2 ; warp events
	warp_event  4,  7, RYUKYU_CITY, 7
	warp_event  5,  7, RYUKYU_CITY, 7

	db 0 ; coord events

	db 0 ; bg events

	db 4 ; object events
	object_event  2,  4, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, RyukyuTradeSpeechHouseGrannyScript, -1
	object_event  1,  2, SPRITE_GRAMPS, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, RyukyuTradeSpeechHouseGrampsScript, -1
	object_event  5,  2, SPRITE_RHYDON, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, RyukyuTradeSpeechHouseRhydonScript, -1
	object_event  8,  6, SPRITE_ZUBAT, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, RyukyuTradeSpeechHouseZubatScript, -1
