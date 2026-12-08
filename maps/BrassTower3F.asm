	const_def 2 ; object constants
	const BRASSTOWER3F_SAGE1
	const BRASSTOWER3F_SAGE2
	const BRASSTOWER3F_SAGE3


BrassTower3F_MapScripts:
	db 2 ; scene scripts
	scene_script .DummyScene0 ; SCENE_DEFAULT
	scene_script .DummyScene1 ; SCENE_FINISHED

	db 0 ; callbacks

.DummyScene0:
	end

.DummyScene1:
	end


GetLanguage_BrassTower3F:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

BrassTower3FSign:
	callasm GetLanguage_BrassTower3F
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .English
	ifequal GBPRINTER_DARKER, .English
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	jumptext BrassTower3FSignText_ENG
.Japanese:
	jumptext BrassTower3FSignText_JPN
	
BrassTower3FSignText_ENG:
	text "Es una estatua de"
	line "TENTACRUEL."
	para "A pesar de su"
	line "apariencia enorme"
	para "e intimidante,"
	line "TENTACRUEL nos"
	para "enseña que todos"
	line "los #MON"
	cont "tienen un corazón"
	cont "puro."
	para "Esta estatua"
	line "venera a un"
	para "TENTACRUEL que usó"
	line "sus tentáculos"
	para "para salvar a un"
	line "niño que se estaba"
	para "ahogando en el río"
	line "junto a esta"
	cont "torre."
	done

BrassTower3FSignText_JPN:
	text "Es una estatua de"
	line "DOKUKURAGE."
	para "A pesar de su"
	line "apariencia enorme"
	para "e intimidante,"
	line "DOKUKURAGE nos"
	para "enseña que todos"
	line "los #MON"
	cont "tienen un corazón"
	cont "puro."
	para "Esta estatua"
	line "venera a un"
	para "DOKUKURAGE que usó"
	line "sus tentáculos"
	para "para salvar a un"
	line "niño que se estaba"
	para "ahogando en el río"
	line "junto a esta"
	cont "torre."
	done

TrainerSageJeffrey:
	trainer SAGE, JEFFREY, EVENT_BEAT_SAGE_JEFFREY, SageJeffreySeenText, SageJeffreyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SageJeffreyAfterBattleText
	waitbutton
	closetext
	end


SageJeffreySeenText:
	text "¿Qué significa"
	line "para ti subir esta"
	cont "torre?"
	done

SageJeffreyBeatenText:
	text "Ya veo."
	done

SageJeffreyAfterBattleText:
	text "Debes encontrarle"
	line "sentido a tu"
	cont "viaje."
	para "Tanto en esta"
	line "torre como en lo"
	cont "que te depare"
	cont "después."
	done
	
TrainerSagePing:
	trainer SAGE, PING, EVENT_BEAT_SAGE_PING, SagePingSeenText, SagePingBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SagePingAfterBattleText
	waitbutton
	closetext
	end


SagePingSeenText:
	text "El tejado se"
	line "encuentra tras el"
	cont "quinto piso."
	para "Pero ni siquiera"
	line "nosotros somos"
	para "dignos de estar en"
	line "ese lugar sagrado."
	done

SagePingBeatenText:
	text "Pareces tratar"
	line "muy bien a tus"
	cont "#MON."
	done

SagePingAfterBattleText:
	text "Esperamos que un"
	line "día el tejado"
	para "vuelva a ser"
	line "el hogar del"
	para "ave arcoíris"
	line "de la leyenda."
	done
	
TrainerSageNeal:
	trainer SAGE, NEAL, EVENT_BEAT_SAGE_NEAL, SageNealSeenText, SageNealBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SageNealAfterBattleText
	waitbutton
	closetext
	end


SageNealSeenText:
	text "Lo has hecho bien"
	line "si has llegado"
	cont "hasta aquí."
	done

SageNealBeatenText:
	text "Por favor,"
	line "continúa."
	done

SageNealAfterBattleText:
	text "Si PEGASO te"
	line "sugirió emprender"
	para "este viaje, debe"
	line "intuir un destino"
	cont "importante en tu"
	cont "futuro."
	done

BrassTower3F_MapEvents:
	db 0, 0 ; filler

	db 2 ; warp events
	warp_event 11,  4, BRASS_TOWER_2F, 2
	warp_event 10,  1, BRASS_TOWER_4F, 1

	db 0 ; coord events


	db 1 ; bg events
	bg_event  4,  1, BGEVENT_READ, BrassTower3FSign

	db 3 ; object events
	object_event  1, 10, SPRITE_SAGE, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerSageJeffrey, EVENT_ALLOY_CAPTAIN_AND_TOWER_SAGES_GONE
	object_event  7,  9, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, TrainerSagePing, EVENT_ALLOY_CAPTAIN_AND_TOWER_SAGES_GONE
	object_event  7,  1, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerSageNeal, EVENT_ALLOY_CAPTAIN_AND_TOWER_SAGES_GONE

