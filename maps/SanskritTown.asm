	const_def 2 ; object constants
	const HONTO_COOLTRAINER
	const HONTO_MONSTER
	const HONTO_YOUNGSTER
	const HONTO_LASS

GetLanguage_SanskritTown:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

SanskritTown_MapScripts:
	db 2 ; scene scripts
	scene_script .DummyScene0 ; SCENE_DEFAULT
	scene_script .DummyScene1 ; SCENE_FINISHED

	db 1 ; callbacks
	callback MAPCALLBACK_NEWMAP, .FlyPoint

.DummyScene0:
	end

.DummyScene1:
	end

.FlyPoint:
	setflag ENGINE_FLYPOINT_MAHOGANY
	return


HontoTownCooltrainermScript:
	faceplayer
	opentext
	callasm GetLanguage_SanskritTown
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
.English:
	writetext HontoTownCooltrainermText_ENG
	jump .Done
.Spanish:
	writetext HontoTownCooltrainermText_ESP
	jump .Done
.Done:
	waitbutton
	closetext
	turnobject HONTO_COOLTRAINER, DOWN
	end

HontoTownLassScript:
	jumptextfaceplayer HontoTownLassText

HontoTownMonsterScript:
	faceplayer
	opentext
	callasm GetLanguage_SanskritTown
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext HontoTownMonsterText_ENG
	jump .Continue
.Spanish:
	writetext HontoTownMonsterText_ESP
	jump .Continue
.Japanese:
	writetext HontoTownMonsterText_ENG
	jump .Continue
.Continue:
	cry DONPHAN
	waitbutton
	closetext
	turnobject HONTO_MONSTER, UP
	end

HontoTownYoungsterScript:
	jumptextfaceplayer HontoTownYoungsterText

SanskritTownSign:
	jumptext SanskritTownSignText

SanskritTownRagecandybarSign:
	jumpstd martsign

MahoganyGymSign:
	jumptext MahoganyGymSignText

SanskritTownPokecenterSign:
	jumpstd pokecentersign
	
HontoTownLassText:
	text "Me encanta el"
	line "ambiente de este"
	cont "pueblo."
	para "Casi me hace"
	line "sentir como si"
	para "hubiera viajado"
	line "atrás en el"
	cont "tiempo."
	done
	
HontoTownYoungsterText:
	text "Esta fuente es de"
	line "lo más misteriosa."
	para "Nadie sabe quién"
	line "la construyó."
	para "Pero está claro"
	line "que es de la misma"
	para "época que las"
	line "RUINAS al norte"
	cont "del pueblo."
	done

HontoTownMonsterText_ENG:
	text "DONPHAN: ¡Phaaan!"
	done
HontoTownMonsterText_ESP:
	text "DONFANTE: ¡Faaan!"
	done

HontoTownCooltrainermText_ENG:
	text "Mi DONPHAN no me"
	line "hace caso."
	para "Lo obtuve por"
	line "intercambio con un"
	para "amigo, pero no"
	line "tengo suficientes"
	para "MEDALLAS para que"
	line "me obedezca."
	done

HontoTownCooltrainermText_ESP:
	text "Mi DONFANTE no me"
	line "hace caso."
	para "Lo obtuve por"
	line "intercambio con un"
	para "amigo, pero no"
	line "tengo suficientes"
	para "MEDALLAS para que"
	line "me obedezca."
	done

SanskritTownSignText:
	text "PUEBLO SÁNSCRITO"
	para "Un vínculo a los"
	line "albores de NIHON"
	done

SanskritTownRagecandybarSignText:
	text "¡Mientras estás de"
	line "visita en PUEBLO"
	para "SÁNSCRITO, prueba"
	line "un CARAM. FURIA!"
	done

MahoganyGymSignText:
	text "CENTRO DE"
	line "INVESTIGACIÓN DE"
	cont "LAS RUINAS ALFA"
	done
	
SanskritWaterfall:
	opentext
	writetext ItsAWaterfallText
	buttonsound
	checkevent EVENT_GOT_HM07_WATERFALL
	iffalse .no
	writetext AttemptToClimbText
	yesorno
	iffalse .no
	closetext
	playsound SFX_BUBBLEBEAM
	applymovement PLAYER, CimbWaterfallMove
	playsound SFX_ENTER_DOOR
	special FadeOutPalettes
	warpfacing UP, TIDAL_GROTTO_1F, 2, 5
	end
.no
	closetext
	end
	
CimbWaterfallMove:
	turn_waterfall UP
	turn_waterfall UP
	turn_waterfall UP	
	step_end
	
ItsAWaterfallText:
	text "Es una cascada"
	line "misteriosa…"
	done
	
AttemptToClimbText:
	text "Un extraño poder"
	line "emanada de ella."
	
	para "¿Intentarás"
	line "ascenderla?"
	done

SanskritTown_MapEvents:
	db 0, 0 ; filler

	db 5 ; warp events
	warp_event 15,  4, SANSKRIT_MART, 1
	warp_event  1,  7, SANSKRIT_COIN_CASE_SPEECH_HOUSE, 1
	warp_event 16, 11, RUINS_OF_ALPH_RESEARCH_CENTER, 1
	warp_event  3, 12, SANSKRIT_POKECENTER_1F, 1
	warp_event  4,  3, SANSKRIT_ROCKET_HOUSE, 1

	db 0 ; coord events

	db 5 ; bg events
	bg_event  6, 12, BGEVENT_READ, SanskritTownSign
	bg_event 16,  4, BGEVENT_READ, SanskritTownRagecandybarSign
	bg_event 14, 12, BGEVENT_READ, MahoganyGymSign
	bg_event  4, 12, BGEVENT_READ, SanskritTownPokecenterSign
	bg_event 10,  8, BGEVENT_READ, SanskritWaterfall

	db 4 ; object events
	object_event  2,  4, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, HontoTownCooltrainermScript, -1
	object_event  2,  5, SPRITE_MONSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, HontoTownMonsterScript, -1
	object_event 11, 11, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, HontoTownYoungsterScript, -1
	object_event 14,  8, SPRITE_LASS, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, HontoTownLassScript, -1

