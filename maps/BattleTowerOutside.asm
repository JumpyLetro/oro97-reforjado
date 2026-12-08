	const_def 2 ; object constants
	const BATTLETOWEROUTSIDE_STANDING_YOUNGSTER
	const BATTLETOWEROUTSIDE_BUENA
	const BATTLETOWEROUTSIDE_SAILOR
	const BATTLETOWEROUTSIDE_LASS

BattleTowerOutside_MapScripts:
	db 0 ; scene scripts

	db 2 ; callbacks
	callback MAPCALLBACK_TILES, .Callback1
	callback MAPCALLBACK_OBJECTS, .Callback2

.Callback1:
	return

.Callback2:
	clearevent EVENT_BATTLE_TOWER_OUTSIDE_SAILOR
	return

BattleTowerOutsideYoungsterScript:
	jumptextfaceplayer BattleTowerOutsideYoungsterText

BattleTowerOutsideBuenaScript:
	jumptextfaceplayer BattleTowerOutsideBuenaText

BattleTowerOutsideSailorScript:
	jumptextfaceplayer BattleTowerOutsideSailorText

BattleTowerOutsideSign:
	jumptext BattleTowerOutsideSignText
	
TatsugoPathSign:
	jumptext TatsugoPathSignText
	
ThiefNewBTScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_EXTRA_THIEF_TM
	iftrue .afterwards
	writetext ThiefManIntroText
	waitbutton
	verbosegiveitem TM_THIEF
	setevent EVENT_GOT_EXTRA_THIEF_TM
.afterwards:
	writetext ThiefManSecondText
	waitbutton
	closetext
	end
	
ThiefManIntroText:
	text "Psst…"
	line "Oye, chaval…"

	para "¿Quieres saber"
	line "cómo ganar en"
	cont "la TORRE BATALLA?"

	para "¡Necesitas objetos"
	line "para equipar a"
	cont "tus #MON!"
	done

ThiefManSecondText:
	text "Con LADRÓN puedes"
	line "quitarles los ob-"
	cont "jetos equipados a"
	cont "los entrenadores."

	para "Seguro que si"
	line "lo pruebas con"
	cont "los LÍDERES DE"
	cont "GIMNASIO que"
	cont "ofrecen revancha,"
	cont "encontrarás toda"
	cont "clase de cosas…"
	done


BattleTowerOutsideYoungsterText:
	text "¡Guau, la TORRE"
	line "BATALLA es enorme!"

	para "¡Debe de haber"
	line "muchas clases de "
	cont "#MON dentro!"
	done

BattleTowerOutsideBuenaText:
	text "Sólo puedes usar"
	line "tres #MON."

	para "Es tan difícil"
	line "decidir qué tres"

	para "deberían ir a la"
	line "batalla…"
	done

BattleTowerOutsideSailorText:
	text "Je, je… Me escapé"
	line "del trabajo."

	para "¡No puedo achicar"
	line "agua hasta que"
	cont "haya ganado!"

	para "Tengo que ganarlo"
	line "todo. ¡Debo"
	cont "ganarlo!"
	done

BattleTowerOutsideSignText:
	text "TORRE BATALLA"

	para "¡Acepta el desafío"
	line "definitivo!"
	done

TatsugoPathSignText:
	text "SENDA TATSUGO"
	
	para "PUEBLO AMAMI -"
	line "VILLA KIKAI"
	done

BattleTowerOutside_MapEvents:
	db 0, 0 ; filler

	db 6 ; warp events
	warp_event  8,  9, BATTLE_TOWER_1F, 1
	warp_event  9,  9, BATTLE_TOWER_1F, 2
	warp_event 10, 21, AMAMI_BATTLE_TOWER_GATE, 3
	warp_event 11, 21, AMAMI_BATTLE_TOWER_GATE, 4
	warp_event 12, 24, AMAMI_BATTLE_TOWER_GATE, 5
	warp_event 12, 25, AMAMI_BATTLE_TOWER_GATE, 6
	
	db 0 ; coord events

	db 2 ; bg events
	bg_event 12, 10, BGEVENT_READ, BattleTowerOutsideSign
	bg_event 18, 22, BGEVENT_READ, TatsugoPathSign

	db 4 ; object events
	object_event  6, 12, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, BattleTowerOutsideYoungsterScript, -1
	object_event 13, 13, SPRITE_TEACHER, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, BattleTowerOutsideBuenaScript, -1
	object_event 12, 18, SPRITE_SAILOR, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BattleTowerOutsideSailorScript, EVENT_BATTLE_TOWER_OUTSIDE_SAILOR_NEW
	object_event  5, 17, SPRITE_PHARMACIST, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ThiefNewBTScript, -1
