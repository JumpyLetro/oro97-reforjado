	const_def 2 ; object constants
	const AMAMIFISHINGSPEECHHOUSE_FISHING_GURU

AmamiFishingSpeechHouse_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

GetLanguage_AmamiFishing:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

FishingDude:
	callasm GetLanguage_AmamiFishing
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	jumptextfaceplayer FishingDudeText_ENG
.Spanish:
	jumptextfaceplayer FishingDudeText_ESP
.Japanese:
	jumptextfaceplayer FishingDudeText_JPN


FishingDudesHousePhoto:
	jumptext FishingDudesHousePhotoText

FishingDudeText_ENG:
	text "Soy el TÍO PESCA-"
	line "DOR, el mayor de"

	para "los HERMANOS"
	line "PESCADORES."

	para "¿Conoces al GURÚ"
	line "PESCADOR del LAGO"
	cont "DE LA FURIA?"

	para "Sueña con ver el"
	line "MAGIKARP más"
	cont "grande del mundo."

	para "Si no te importa,"
	line "¿podrías mostrarle"

	para "todos los MAGIKARP"
	line "que captures?"

	para "Quién sabe,"
	line "podrías capturar"

	para "el MAGIKARP de sus"
	line "sueños."
	done

FishingDudeText_ESP:
	text "Soy el TÍO PESCA-"
	line "DOR, el mayor de"

	para "los HERMANOS"
	line "PESCADORES."

	para "¿Conoces al GURÚ"
	line "PESCADOR del LAGO"
	cont "DE LA FURIA?"

	para "Sueña con ver la"
	line "MAGICARPA más"
	cont "grande del mundo."

	para "Si no te importa,"
	line "¿podrías mostrarle"

	para "toda MAGICARPA"
	line "que captures?"

	para "Quién sabe,"
	line "podrías capturar"

	para "la MAGICARPA de"
	line "sus sueños."
	done

FishingDudeText_JPN:
	text "Soy el TÍO PESCA-"
	line "DOR, el mayor de"

	para "los HERMANOS"
	line "PESCADORES."

	para "¿Conoces al GURÚ"
	line "PESCADOR del LAGO"
	cont "DE LA FURIA?"

	para "Sueña con ver el"
	line "KOIKING más"
	cont "grande del mundo."

	para "Si no te importa,"
	line "¿podrías mostrarle"

	para "todos los KOIKING"
	line "que captures?"

	para "Quién sabe,"
	line "podrías capturar"

	para "el KOIKING de sus"
	line "sueños."
	done

FishingDudesHousePhotoText:
	text "Es una foto de"
	line "gente pescando…"
	para "Lo están pasando"
	line "muy bien…"
	done

AmamiFishingSpeechHouse_MapEvents:
	db 0, 0 ; filler

	db 2 ; warp events
	warp_event  4,  7, AMAMI_TOWN, 8
	warp_event  5,  7, AMAMI_TOWN, 8

	db 0 ; coord events

	db 1 ; bg events
	bg_event  3,  0, BGEVENT_READ, FishingDudesHousePhoto

	db 1 ; object events
	object_event  2,  4, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, FishingDude, -1
