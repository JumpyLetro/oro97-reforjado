GetLanguage_KantoCeladonMansion1F:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

	const_def 2 ; object constants
	const CELADONMANSION1F_GRANNY
	const CELADONMANSION1F_GROWLITHE1
	const CELADONMANSION1F_CLEFAIRY
	const CELADONMANSION1F_GROWLITHE2

KantoCeladonMansion1F_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

KantoCeladonMansionManager:
	jumptextfaceplayer KantoCeladonMansionManagerText

KantoCeladonMansion1FMeowth:
	faceplayer
	opentext
	callasm GetLanguage_KantoCeladonMansion1F
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext KantoCeladonMansion1FMeowthText_ENG
	jump .Continue
.Spanish:
	writetext KantoCeladonMansion1FMeowthText_ESP
	jump .Continue
.Japanese:
	writetext KantoCeladonMansion1FMeowthText_JPN
	jump .Continue
.Continue:
	cry PIDGEY
	waitbutton
	closetext
	end

KantoCeladonMansion1FClefairy:
	faceplayer
	opentext
	callasm GetLanguage_KantoCeladonMansion1F
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext KantoCeladonMansion1FClefairyText_ENG
	jump .Continue
.Spanish:
	writetext KantoCeladonMansion1FClefairyText_ESP
	jump .Continue
.Japanese:
	writetext KantoCeladonMansion1FClefairyText_JPN
	jump .Continue

.Continue:
	cry CLEFAIRY
	waitbutton
	closetext
	end

KantoCeladonMansion1FNidoranF:
	faceplayer
	opentext
	callasm GetLanguage_KantoCeladonMansion1F
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext KantoCeladonMansion1FNidoranFText_ENG
	jump .Continue
.Spanish:
	writetext KantoCeladonMansion1FNidoranFText_ESP
	jump .Continue
.Japanese:
	writetext KantoCeladonMansion1FNidoranFText_JPN
	jump .Continue

.Continue:
	cry NIDORAN_F
	waitbutton
	closetext
	end

KantoCeladonMansionManagersSuiteSign:
	jumptext KantoCeladonMansionManagersSuiteSignText

KantoCeladonMansion1FBookshelf:
	jumpstd picturebookshelf

KantoCeladonMansionManagerText:
	text "Mis queridos"
	line "#MON me hacen"
	para "compañía, así que"
	line "nunca estoy sola."
	done

KantoCeladonMansion1FMeowthText_ENG:
	text "PIDGEY: ¡Pii!"
	done
KantoCeladonMansion1FMeowthText_ESP:
	text "PICHOMINO: ¡Pii!"
	done
KantoCeladonMansion1FMeowthText_JPN:
	text "POPPO: ¡Poo!"
	done

KantoCeladonMansion1FClefairyText_ENG:
	text "CLEFAIRY: ¡Clef,"
	line "cleff!"
	done
KantoCeladonMansion1FClefairyText_ESP:
	text "CLAVADA: ¡Cla,"
	line "cla!"
	done
KantoCeladonMansion1FClefairyText_JPN:
	text "PIPPI: ¡Pii,"
	line "pii!"
	done

KantoCeladonMansion1FNidoranFText_ENG:
	text "NIDORAN: ¡Nido,"
	line "nido!"
	done
KantoCeladonMansion1FNidoranFText_ESP:
	text "NIDORANA: ¡Nido,"
	line "nido!"
	done
KantoCeladonMansion1FNidoranFText_JPN:
	text "NIDORAN: ¡Nido,"
	line "nido!"
	done

KantoCeladonMansionManagersSuiteSignText:
	text "MANSIÓN AZULONA"
	line "DESPACHO DEL JEFE"
	done

KantoCeladonMansion1F_MapEvents:
	db 0, 0 ; filler

	db 5 ; warp events
	warp_event  4, 11, KANTO_REGION, 2
	warp_event  5, 11, KANTO_REGION, 2
	warp_event  4,  0, KANTO_REGION, 3
	warp_event  2,  0, KANTO_CELADON_MANSION_2F, 1
	warp_event  7,  0, KANTO_CELADON_MANSION_2F, 4

	db 0 ; coord events

	db 3 ; bg events
	bg_event  4,  9, BGEVENT_UP, KantoCeladonMansionManagersSuiteSign
	bg_event  3,  3, BGEVENT_READ, KantoCeladonMansion1FBookshelf
	bg_event  2,  3, BGEVENT_READ, KantoCeladonMansion1FBookshelf

	db 4 ; object events
	object_event  1,  5, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, KantoCeladonMansionManager, -1
	object_event  2,  7, SPRITE_BIRD, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, KantoCeladonMansion1FMeowth, -1
	object_event  4,  5, SPRITE_MONSTER, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, KantoCeladonMansion1FNidoranF, -1
	object_event  0,  8, SPRITE_FAIRY, SPRITEMOVEDATA_SPINRANDOM_SLOW, 2, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, KantoCeladonMansion1FClefairy, -1

