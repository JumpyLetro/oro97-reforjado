	const_def 2 ; object constants
	const KANTOVICTORYROAD_POKE_BALL1
	const KANTOVICTORYROAD_POKE_BALL2
	const KANTOVICTORYROAD_POKE_BALL3
	const KANTOVICTORYROAD_POKE_BALL4
	const KANTOVICTORYROAD_POKE_BALL5
	const KANTOVICTORYROAD_COOLTRM1
	const KANTOVICTORYROAD_COOLTRM2
	const KANTOVICTORYROAD_COOLTRM3
	const KANTOVICTORYROAD_COOLTRF1
	const KANTOVICTORYROAD_COOLTRF2
	const KANTOVICTORYROAD_COOLTRF3

KantoVictoryRoad_MapScripts:
	db 0 ; scene scripts
	db 0 ; callbacks


KantoVictoryRoadTMEarthquake:
	itemball PROTEIN

KantoVictoryRoadMaxRevive:
	itemball REVIVE

KantoVictoryRoadFullRestore:
	itemball HYPER_POTION

KantoVictoryRoadFullHeal:
	itemball FULL_HEAL

KantoVictoryRoadHPUp:
	itemball HP_UP

KantoVictoryRoadHiddenMaxPotion:
	hiddenitem MAX_POTION, EVENT_KANTO_VICTORY_ROAD_HIDDEN_MAX_POTION

KantoVictoryRoadHiddenFullHeal:
	hiddenitem FULL_HEAL, EVENT_KANTO_VICTORY_ROAD_HIDDEN_FULL_HEAL


;----------------------------------------------------------

TrainerKVR1:
	trainer COOLTRAINERM, GAVEN, EVENT_BEAT_KANTO_VICTORY_ROAD_TRAINER1, CTGavenSeenText, CTGavenBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CTGavenAfterBattleText
	waitbutton
	closetext
	end

TrainerKVR2:
	trainer COOLTRAINERM, EVERITT, EVENT_BEAT_KANTO_VICTORY_ROAD_TRAINER2, CTEverittSeenText, CTEverittBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CTEverittAfterBattleText
	waitbutton
	closetext
	end

TrainerKVR3:
	trainer COOLTRAINERM, CHESTER, EVENT_BEAT_KANTO_VICTORY_ROAD_TRAINER3, CTChesterSeenText, CTChesterBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CTChesterAfterBattleText
	waitbutton
	closetext
	end

TrainerKVR4:
	trainer COOLTRAINERF, BETH, EVENT_BEAT_KANTO_VICTORY_ROAD_TRAINER4, CTBethSeenText, CTBethBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CTBethAfterBattleText
	waitbutton
	closetext
	end

TrainerKVR5:
	trainer COOLTRAINERF, KENZIE, EVENT_BEAT_KANTO_VICTORY_ROAD_TRAINER5, CTKenzieSeenText, CTKenzieBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CTKenzieAfterBattleText
	waitbutton
	closetext
	end

TrainerKVR6:
	trainer COOLTRAINERF, ALLY, EVENT_BEAT_KANTO_VICTORY_ROAD_TRAINER6, CTAllySeenText, CTAllyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CTAllyAfterBattleText
	waitbutton
	closetext
	end

;----------------------------------------------------------

CTGavenSeenText:
	text "Si aspiras a"
	line "llegar a lo más"
	cont "alto, ¡antes"
	cont "tendrás que"
	cont "derrotarme!"
	done

CTGavenBeatenText:
	text "¡Increíble!"
	done

CTGavenAfterBattleText:
	text "Esta cueva"
	line "ya no es"
	cont "oficialmente"
	cont "la CALLE VICTORIA."

	para "¡Aún así, tendrás"
	line "que atravesarla si"
	cont "quieres llegar"
	cont "hasta la LIGA"
	cont "#MON!"
	done

CTEverittSeenText:
	text "¡Yajá!"

	para "¡Llevo un año"
	line "entrenando en"
	cont "esta caverna!"

	para "¡Serás mi último"
	line "rival antes de"
	cont "demostrar todo"
	cont "lo que valgo en"
	cont "la MESETA AÑIL!"
	done

CTEverittBeatenText:
	text "¿Eh? ¿Qué acabas"
	line "de decir?"
	done

CTEverittAfterBattleText:
	text "¿Me estás diciendo"
	line "que la LIGA"
	cont "#MON se ha"
	cont "renovado?"

	para "¿Y ahora tengo"
	line "que conseguir"
	cont "otras 8 MEDALLAS?"

	para "¡Ja! ¡Ja, ja, ja!"
	done


CTChesterSeenText:
	text "¡Puf! Si un crío"
	line "de un pueblucho"
	cont "como PUEBLO PALETA"
	cont "puede convertirse"
	cont "en CAMPEÓN de la"
	cont "LIGA, ¡alguien"
	cont "tan refinado y"
	cont "urbanita como yo"
	cont "no tendrá ningún"
	cont "problema!"
	done

CTChesterBeatenText:
	text "¿Perdona?"
	done

CTChesterAfterBattleText:
	text "¿Ah, sí? ¿Y tú"
	line "de dónde eres"
	cont "exactamente?"

	para "…"

	para "¿PUEBLO SILENTE?"
	line "¡Nunca había oído"
	cont "hablar de él!"
	done

CTBethSeenText:
	text "La MESETA AÑIL…"

	para "Este lugar era"
	line "antes la máxima"
	cont "aspiración de"
	cont "todo entrenador"
	cont "#MON…"

	para "¡Demuéstrame que"
	line "mereces haber lle-"
	cont "gado hasta aquí!"
	done

CTBethBeatenText:
	text "Demostrado queda…"
	done

CTBethAfterBattleText:
	text "¡Este era antes"
	line "el lugar donde"
	cont "estaba la LIGA"
	cont "#MON, en serio!"

	para "Ahora solo es"
	line "una parada más"
	cont "en un viaje mucho"
	cont "mayor, desde que"
	cont "la extendieron"
	cont "por todo el país."
	done

CTKenzieSeenText:
	text "¿ROJO? La verdad,"
	line "¡siempre he sido"
	cont "más fan de AZUL!"
	done

CTKenzieBeatenText:
	text "¡AZUL es el mejor!"
	done

CTKenzieAfterBattleText:
	text "¡Vamos, hombre!"
	line "¡ROJO no tiene"
	cont "ni la mitad del"
	cont "carisma que"
	cont "tenía AZUL como"
	cont "CAMPEÓN!"

	para "¡Si es que ni"
	line "siquiera habla!"
	cont "¿Qué le pasa?"
	done

CTAllySeenText:
	text "¡Ya llevo 7"
	line "MEDALLAS de NIHON!"
	cont "Pareces un rival"
	cont "duro con el que"
	cont "ponerme a prueba."
	done

CTAllyBeatenText:
	text "¿Tú también?"
	done

CTAllyAfterBattleText:
	text "¡Claro que tienes"
	line "7 MEDALLAS!"
	cont "Si no, ¿por qué"
	cont "te adentrarías en"
	cont "estas cuevas?"
	done

KantoVictoryRoad_MapEvents:
	db 0, 0 ; filler

	db 10 ; warp events
	warp_event  8, 67, KANTO_REGION, 30 ; entrance
	warp_event  1, 49, KANTO_VICTORY_ROAD, 3
	warp_event  1, 35, KANTO_VICTORY_ROAD, 2
	warp_event 13, 31, KANTO_VICTORY_ROAD, 5
	warp_event 13, 17, KANTO_VICTORY_ROAD, 4
	warp_event 17, 33, KANTO_VICTORY_ROAD, 7
	warp_event 17, 19, KANTO_VICTORY_ROAD, 6
	warp_event  0, 11, KANTO_VICTORY_ROAD, 9
	warp_event  0, 27, KANTO_VICTORY_ROAD, 8
	warp_event 13,  5, KANTO_REGION, 33 ; exit

	db 0 ; coord events

	db 2 ; bg events
	bg_event  3, 29, BGEVENT_ITEM, KantoVictoryRoadHiddenMaxPotion
	bg_event  3, 65, BGEVENT_ITEM, KantoVictoryRoadHiddenFullHeal

	db 11 ; object events
	object_event  3, 28, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, KantoVictoryRoadTMEarthquake, EVENT_KANTO_VICTORY_ROAD_TM_EARTHQUAKE
	object_event 12, 48, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, KantoVictoryRoadMaxRevive, EVENT_KANTO_VICTORY_ROAD_MAX_REVIVE
	object_event 18, 29, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, KantoVictoryRoadFullRestore, EVENT_KANTO_VICTORY_ROAD_FULL_RESTORE
	object_event 15, 48, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, KantoVictoryRoadFullHeal, EVENT_KANTO_VICTORY_ROAD_FULL_HEAL
	object_event  7, 38, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, KantoVictoryRoadHPUp, EVENT_KANTO_VICTORY_ROAD_HP_UP
	object_event  5, 65, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerKVR1, -1
	object_event 14,  9, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerKVR2, -1
	object_event 10, 35, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerKVR3, -1
	object_event  4, 50, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerKVR4, -1
	object_event 12, 28, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerKVR5, -1
	object_event  1, 19, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerKVR6, -1
