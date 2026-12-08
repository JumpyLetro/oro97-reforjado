	const_def 2 ; object constants
	const BRASSTOWER1F_SAGE1
	const BRASSTOWER1F_SAGE2
	const BRASSTOWER1F_SAGE3
	const BRASSTOWER1F_POKE_BALL

BrassTower1F_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

TrainerSageChow:
	trainer SAGE, CHOW, EVENT_BEAT_SAGE_CHOW, SageChowSeenText, SageChowBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SageChowAfterBattleText
	waitbutton
	closetext
	end

BrassTower1FParlyzHeal:
	itemball PARLYZ_HEAL

BrassTower1FStatue:
	jumptext BrassTower1FStatueText

BrassTower1FSign:
	jumptext BrassTower1FSignText

SageChowSeenText:
	text "Montamos guardia"
	line "en esta torre."
	para "Así expresamos"
	line "nuestra gratitud a"
	cont "todos los #MON."
	done

SageChowBeatenText:
	text "Gra… ¡Gracias!"
	done

SageChowAfterBattleText:
	text "Todos los seres"
	line "vivos cooperan"
	cont "para sobrevivir."
	para "Deberíamos estar"
	line "agradecidos."
	done

TrainerSageNico:
	trainer SAGE, NICO, EVENT_BEAT_SAGE_NICO, SageNicoSeenText, SageNicoBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SageNicoAfterBattleText
	waitbutton
	closetext
	end


SageNicoSeenText:
	text "La sagrada TORRE"
	line "LATÓN fue cons-"
	cont "truida hace varios"
	cont "siglos."
	para "Es un honor para"
	line "nosotros mantener"
	cont "su legado."
	done


SageNicoBeatenText:
	text "Parece que lo"
	line "comprendes."
	done

SageNicoAfterBattleText:
	text "Esperamos que esta"
	line "torre se mantenga"
	para "tanto tiempo como"
	line "lo ha hecho hasta"
	cont "ahora."
	done

TrainerSageTroy:
	trainer SAGE, TROY, EVENT_BEAT_SAGE_TROY, SageTroySeenText, SageTroyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SageTroyAfterBattleText
	waitbutton
	closetext
	end


SageTroySeenText:
	text "¿Para qué fue"
	line "erigida esta"
	cont "torre?"
	para "Nadie lo sabe."
	para "Pero antaño sirvió"
	line "de nido para un"
	cont "ave de leyendas."
	done

SageTroyBeatenText:
	text "Asegúrate de"
	line "honrar este lugar."
	done

SageTroyAfterBattleText:
	text "Medita cada paso"
	line "mientras subes por"
	cont "la torre."
	done

BrassTower1FStatueText:
	text "Estatua #MON…"
	para "Parece muy"
	line "ilustre."
	done
	
BrassTower1FSignText:
	text "Esta es la TORRE"
	line "LATÓN."
	para "Un antiguo monu-"
	line "mento dedicado a"
	para "los #MON que"
	line "enriquecen la vida"
	cont "de los humanos."
	para "Lee minuciosamente"
	line "la inscripción de"
	para "cada estatua para"
	line "comprender sus"
	cont "lecciones."
	done

BrassTower1F_MapEvents:
	db 0, 0 ; filler

	db 3 ; warp events
	warp_event  5, 11, PAGOTA_CITY, 7
	warp_event  6, 11, PAGOTA_CITY, 11
	warp_event  0,  1, BRASS_TOWER_2F, 1


	db 0 ; coord events

	db 1 ; bg events
	bg_event  4,  1, BGEVENT_READ, BrassTower1FSign
	

	db 4 ; object events
	object_event  0,  2, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerSageChow, EVENT_ALLOY_CAPTAIN_AND_TOWER_SAGES_GONE
	object_event  2, 11, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, TrainerSageNico, EVENT_ALLOY_CAPTAIN_AND_TOWER_SAGES_GONE
	object_event 10,  6, SPRITE_SAGE, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, TrainerSageTroy, EVENT_ALLOY_CAPTAIN_AND_TOWER_SAGES_GONE
	object_event  0,  5, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, BrassTower1FParlyzHeal, EVENT_BRASS_TOWER_1F_PARLYZ_HEAL
