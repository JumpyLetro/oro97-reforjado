	const_def 2 ; object constants
	const BRASSTOWER5F_SAGE1
	const BRASSTOWER5F_KURT
	const BRASSTOWER5F_CAPTAIN

BrassTower5F_MapScripts:
	db 0 ; scene scripts

	db 1 ; callbacks
	callback MAPCALLBACK_TILES, .AddStairs

.AddStairs:
IF DEF(_GOLD)
	checkevent EVENT_HO_OH_STAIRS_APPEAR
	iffalse .DoneStairs
	changeblock   0,  5, $3C ; ladder
	
ELIF DEF(_SILVER)
	checkevent EVENT_REPAIRED_SHIP_FUEL_LINE
	iffalse .DoneStairs
	changeblock   0,  5, $3C ; ladder
ENDC

.DoneStairs:
	return

GetLanguage_BrassTower5F:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

BrassTower5FSageScript:
	checkevent EVENT_FOUGHT_HO_OH
	iftrue .AfterHoOh
	checkevent EVENT_HO_OH_STAIRS_APPEAR
	iftrue .DuringHoOh
	setevent EVENT_GOT_5F_SAGE_BLESSING
	faceplayer
	opentext
	writetext Text_5FSage
	waitbutton
	closetext
	end
	
.AfterHoOh
	faceplayer
	opentext
	writetext Text_5FSageAfterHoOh
	waitbutton
	closetext
	end
	
.DuringHoOh
	faceplayer
	opentext
	writetext Text_5FSageDuringHoOh
	waitbutton
	closetext
	end
	
KurtScript:
	jumptext KurtKnewIt
	
CaptainScript:
	jumptext CaptainCantBelieve
	
HoOhEventSceneUp:
	applymovement PLAYER, PlayerWalksToHoOhGroup1
	jump HoOhEventMainScene
	end
	
HoOhEventSceneLeft:
	applymovement PLAYER, PlayerWalksToHoOhGroup2
	jump HoOhEventMainScene
	end
	
HoOhEventMainScene:
	showemote EMOTE_SHOCK, BRASSTOWER5F_KURT, 15
	opentext
	writetext KurtKnewIt
	waitbutton
	closetext
	showemote EMOTE_SHOCK, BRASSTOWER5F_CAPTAIN, 15
	opentext
	writetext CaptainCantBelieve
	waitbutton
	closetext
	applymovement BRASSTOWER5F_SAGE1, SageOneStepDown
	opentext
	writetext SageTellsYouToSeeBird
	waitbutton
	closetext
	setscene SCENE_DEFAULT
	end
	
SageOneStepDown:
	step DOWN
	step_end
	
PlayerWalksToHoOhGroup2:
	step LEFT
	step LEFT
	turn_head UP
	step_end
	
PlayerWalksToHoOhGroup1:
	step LEFT
	step LEFT
	step DOWN
	step LEFT
	turn_head UP
	step_end
	
KurtKnewIt:
	text "CÉSAR: Sabía que"
	line "tenía razón cuando"
	cont "sentí algo en ti."
	done
	
CaptainCantBelieve:
	text "¡No puedo creerlo!"
	para "¡El regreso del"
	line "ave!"
	para "¡Se ha cumplido!"
	done
	
SageTellsYouToSeeBird:
	text "<PLAYER>."
	para "HO-OH reposa"
	line "por encima de"
	cont "nosotros."
	para "El ave ha regre-"
	line "sado, tal y como"
	para "predijo la"
	line "leyenda."
	para "Siento que quiere"
	line "conocerte."
	para "Ha dictado que tus"
	line "acciones y"
	para "decisiones son"
	line "dignas de que te"
	cont "acerques."
	para "Sube al tejado."
	done
	
Text_5FSageDuringHoOh:
	text "El ave aguarda"
	line "por ti."
	done

Text_5FSageAfterHoOh:
	text "Un encuentro con"
	line "el ave es un"
	cont "suceso legendario."
	done
	
Text_5FSage:
	text "Has alcanzado la"
	line "cima de la TORRE"
	cont "LATÓN."
	
	para "Este es un lugar"
	line "sagrado que solo"
	cont "debería visitarse"
	cont "por aquellos"
	cont "dispuestos a"
	cont "mostrarle respeto."

	para "Entiendo que"
	line "PEGASO te pidió"
	cont "que escalases"
	cont "sus pisos."
	
	para "Espero que puedas"
	line "seguir adelante"
	cont "con el saber y"
	cont "comprensión de"
	cont "cómo tratar bien"
	cont "a los #MON."
	
	para "Ya puedes regresar"
	line "con PEGASO."
	
	para "Tienes mi"
	line "bendición."
	done

SproutTower5FSign:
	callasm GetLanguage_BrassTower5F
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .English
	ifequal GBPRINTER_DARKER, .English
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	jumptext SproutTower5FSignText_ENG
.Japanese:
	jumptext SproutTower5FSignText_JPN


SproutTower5FSignText_ENG:
	text "Es una estatua de"
	line "un ABRA."

	para "ABRA se asusta"
	line "con facilidad"
	
	para "y huye cuando se"
	line "encuentra en"
	cont "estado salvaje."

	para "Has de honrar y"
	line "respetar a todos"
	para "los #MON en"
	line "sus hábitats"
	cont "naturales."
	done

SproutTower5FSignText_JPN:
	text "Es una estatua de"
	line "un CASEY."
	
	para "Los CASEY se asus-"
	line "tan con facilidad"
	
	para "y huyen cuando se"
	line "encuentran en"
	cont "estado salvaje."
	
	para "Has de honrar y"
	line "respetar a todos"
	para "los #MON en"
	line "sus hábitats"
	cont "naturales."
	done
	
SproutTower5FIncense:
	jumptext SproutTower5FIncenseText

SproutTower5FIncenseText:
	text "¿Qué es esto?"
	para "¡Ah, es un quema-"
	line "dor de incienso!"
	done

BrassTower5F_MapEvents:
	db 0, 0 ; filler

	db 2 ; warp events
	warp_event  5,  5, BRASS_TOWER_4F, 2
	warp_event  0,  5, BRASS_TOWER_ROOF, 1

	db 2 ; coord events
	coord_event  5,  4, SCENE_HO_OH_EVENT, HoOhEventSceneUp
	coord_event  4,  5, SCENE_HO_OH_EVENT, HoOhEventSceneLeft

	db 2 ; bg events
	bg_event 4, 1, BGEVENT_READ, SproutTower5FSign
	bg_event 3, 0, BGEVENT_READ, SproutTower5FIncense


	db 3 ; object events
	object_event  2,  3, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_DOWN, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BrassTower5FSageScript, -1
	object_event  1,  3, SPRITE_KURT, SPRITEMOVEDATA_STANDING_DOWN, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, KurtScript, EVENT_BRASS_TOWER_ELDER_SAGE_GONE
	object_event  3,  3, SPRITE_CAPTAIN, SPRITEMOVEDATA_STANDING_DOWN, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CaptainScript, EVENT_BRASS_TOWER_ELDER_SAGE_GONE
