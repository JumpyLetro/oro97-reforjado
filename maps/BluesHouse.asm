	const_def 2 ; object constants
	const DAISYSNOTE

BluesHouse_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

DaisysLetter:
	jumptext DaisysLetterText
	
DaisysLetterText:
	text "Hay una nota"
	line "de DAISY."
	
	para "Por favor, pásese"
	line "por la casa de vez"
	cont "en cuando mientras"
	cont "estemos en el"

	para "LABORATORIO de"
	line "PUEBLO SILENTE."

	para "Puede que pase una"
	line "temporada hasta"
	cont "que volvamos, pero"

	para "el Abuelo está muy"
	line "emocionado con el"

	para "nuevo proyecto de"
	line "los chicos del"
	cont "pueblo."

	para "Si ROJO necesita"
	line "cualquier cosa,"
	cont "siempre hay comida"
	cont "en la nevera."
	
	para "¡Gracias por"
	line "ser una buena"
	cont "vecina!"
	
	para "DAISY OAK"
	done


BluesHouse_MapEvents:
	db 0, 0 ; filler

	db 2 ; warp events
	warp_event  4,  7, KANTO_REGION, 20
	warp_event  5,  7, KANTO_REGION, 20

	db 0 ; coord events

	db 0 ; bg events

	db 1 ; object events
	object_event  5,  4, SPRITE_PAPER, 0, 0, 0, -1, -1, PAL_OW_SILVER, OBJECTTYPE_SCRIPT, 0, DaisysLetter, -1
