	const_def 2 ; object constants
	const ECRUTEAKMART_CLERK
	const ECRUTEAKMART_SUPER_NERD
	const ECRUTEAKMART_GRANNY
GetLanguage_TeknosMart:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

TeknosMart_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

TeknosMartClerkScript:
	opentext
	pokemart MARTTYPE_STANDARD, MART_ECRUTEAK
	closetext
	end

TeknosMartGrannyScript:
	jumptextfaceplayer TeknosMartGrannyText

TeknosMartSuperNerdScript:
	faceplayer
	opentext
	callasm GetLanguage_TeknosMart
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext TeknosMartSuperNerdText_ENG
	jump .Continue
.Spanish:
	writetext TeknosMartSuperNerdText_ESP
	jump .Continue
.Japanese:
	writetext TeknosMartSuperNerdText_JPN
	jump .Continue
.Continue:
	waitbutton
	closetext
TeknosMartSuperNerdText_ENG:
	text "Mi EEVEE evolu-"
	line "cionó en FLAREON."
	para "Pero el EEVEE de"
	line "mi amigo evolu-"
	cont "cionó en UMBREON."
	para "EEVEE puede"
	line "convertirse en"
	para "distintos tipos"
	line "de #MON."
	done
TeknosMartSuperNerdText_ESP:
	text "Mi EVOLIÓN evolu-"
	line "cionó en PIRIÓN."
	para "Pero el EVOLIÓN de"
	line "mi amigo evolu-"
	cont "cionó en SOMBRIÓN."
	para "EVOLIÓN puede"
	line "convertirse en"
	para "distintos tipos"
	line "de #MON."
	done
TeknosMartSuperNerdText_JPN:
	text "Mi EIEVUI evolu-"
	line "cionó en BOOSTER."
	para "Pero el EIEVUI de"
	line "mi amigo evolu-"
	cont "cionó en BLACKY."
	para "EIEVUI puede"
	line "convertirse en"
	para "distintos tipos"
	line "de #MON."
	done

TeknosMartGrannyText:
	text "Si usas REVIVIR,"
	line "el #MON"
	para "debilitado se"
	line "reanimará."
	done

TeknosMart_MapEvents:
	db 0, 0 ; filler

	db 2 ; warp events
	warp_event  4,  7, TEKNOS_CITY, 7
	warp_event  5,  7, TEKNOS_CITY, 7

	db 0 ; coord events

	db 0 ; bg events

	db 3 ; object events
	object_event  1,  3, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TeknosMartClerkScript, -1
	object_event  5,  2, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, TeknosMartSuperNerdScript, -1
	object_event  6,  6, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TeknosMartGrannyScript, -1
