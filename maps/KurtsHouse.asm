	const_def 2 ; object constants
	const KURTSHOUSE_KURT1
	const KURTSHOUSE_FALKNER

KurtsHouse_MapScripts:
	db 2 ; scene scripts
	scene_script .SceneFalknerVisit1 ; SCENE_DEFAULT
	scene_script .SceneKurtsHouseNothing ;

	db 1 ; callbacks
	callback MAPCALLBACK_OBJECTS, .KurtCallback
	
.SceneFalknerVisit1:
	priorityjump .SceneFalknerVisit2
	end
	
.SceneFalknerApproves
	priorityjump .Falknerapproves
	end
	
.SceneFalknerVisit2
	checkevent EVENT_GOT_5F_SAGE_BLESSING
	iftrue .SceneFalknerApproves
	checkevent EVENT_FALKNER_AT_GYM
	iftrue .SceneKurtsHouseNothing
	checkevent EVENT_TALKED_TO_KURT_AND_FALKNER
	iftrue .SceneKurtsHouseNothing
	setevent EVENT_TALKED_TO_KURT_AND_FALKNER
	pause 5
	applymovement PLAYER, WalkUpToKurt
	pause 15
	opentext
	writetext KurtTalks
	waitbutton
	closetext
	turnobject KURTSHOUSE_KURT1, RIGHT
	opentext
	writetext KurttoFalkner
	waitbutton
	closetext
	turnobject KURTSHOUSE_FALKNER, LEFT
	pause 15
	applymovement KURTSHOUSE_FALKNER, FalknerWalksToYou
	turnobject PLAYER, RIGHT
	turnobject KURTSHOUSE_KURT1, DOWN
	faceplayer
	opentext
	writetext FalknerTalks
	waitbutton
	closetext
	applymovement KURTSHOUSE_FALKNER, FalknerWalksBack
	pause 15
	end
	
.Falknerapproves
	pause 5
	applymovement PLAYER, WalkUpToKurt
	pause 15
	turnobject KURTSHOUSE_FALKNER, DOWN
	showemote EMOTE_SHOCK, KURTSHOUSE_FALKNER, 15
	applymovement KURTSHOUSE_FALKNER, FalknerWalksToYou
	turnobject PLAYER, RIGHT
	opentext
	writetext FalknerTalks2
	waitbutton
	closetext	
	turnobject PLAYER, DOWN
	applymovement KURTSHOUSE_FALKNER, FalknerLeaves
	playsound SFX_EXIT_BUILDING
	disappear KURTSHOUSE_FALKNER
	setevent EVENT_FALKNER_AT_GYM
	pause 15
	turnobject PLAYER, UP
	opentext
	writetext KurtICanMakeBalls
	waitbutton
	verbosegiveitem LURE_BALL
	iffalse .NoRoomForLureBall
	closetext
	setevent EVENT_KURT_GAVE_YOU_LURE_BALL
	setevent EVENT_BRASS_TOWER_BLESSING_QUEST_COMPLETE
	end
	
.NoRoomForLureBall:
	closetext
	end
	
.SceneKurtsHouseNothing:
	checkevent EVENT_BRASS_TOWER_BLESSING_QUEST_COMPLETE
	iftrue .endofscene
	checkevent EVENT_GOT_5F_SAGE_BLESSING
	iftrue .SceneFalknerApproves
.endofscene:
	setmapscene KURTS_HOUSE, 1
	end

.KurtCallback:
	checkevent EVENT_FALKNER_AT_GYM
	iftrue .Falknergone
	return

.Falknergone:
	disappear KURTSHOUSE_FALKNER
	return


Kurt1:
	faceplayer
	opentext
	checkevent EVENT_GOT_5F_SAGE_BLESSING
	iffalse .notdonetower
.GotLureBall:
	checkevent EVENT_GAVE_KURT_RED_APRICORN
	iftrue .GiveLevelBall
	checkevent EVENT_GAVE_KURT_BLU_APRICORN
	iftrue .GiveLureBall
	checkevent EVENT_GAVE_KURT_YLW_APRICORN
	iftrue .GiveMoonBall
	checkevent EVENT_GAVE_KURT_GRN_APRICORN
	iftrue .GiveFriendBall
	checkevent EVENT_GAVE_KURT_WHT_APRICORN
	iftrue .GiveFastBall
	checkevent EVENT_GAVE_KURT_BLK_APRICORN
	iftrue .GiveHeavyBall
	checkevent EVENT_GAVE_KURT_PNK_APRICORN
	iftrue .GiveLoveBall
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	iftrue .CheckApricorns
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_3
	iftrue .CheckApricorns
	writetext UnknownText_0x18e6c9
	waitbutton
.CheckApricorns:
	checkitem RED_APRICORN
	iftrue .AskApricorn
	checkitem BLU_APRICORN
	iftrue .AskApricorn
	checkitem YLW_APRICORN
	iftrue .AskApricorn
	checkitem GRN_APRICORN
	iftrue .AskApricorn
	checkitem WHT_APRICORN
	iftrue .AskApricorn
	checkitem BLK_APRICORN
	iftrue .AskApricorn
	checkitem PNK_APRICORN
	iftrue .AskApricorn
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	iftrue .ThatTurnedOutGreat
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_3
	iftrue .IMakeBallsFromApricorns
	closetext
	end
	
.notdonetower
	writetext KurtHeadToTower
	waitbutton
	closetext
	end

.IMakeBallsFromApricorns:
	writetext UnknownText_0x18e6c9
	waitbutton
	closetext
	end

.AskApricorn:
	writetext UnknownText_0x18e736
	buttonsound
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_3
	special SelectApricornForKurt
	ifequal FALSE, .Cancel
	ifequal BLU_APRICORN, .Blu
	ifequal YLW_APRICORN, .Ylw
	ifequal GRN_APRICORN, .Grn
	ifequal WHT_APRICORN, .Wht
	ifequal BLK_APRICORN, .Blk
	ifequal PNK_APRICORN, .Pnk
; .Red
	setevent EVENT_GAVE_KURT_RED_APRICORN
	jump .GaveKurtApricorns

.Blu:
	setevent EVENT_GAVE_KURT_BLU_APRICORN
	jump .GaveKurtApricorns

.Ylw:
	setevent EVENT_GAVE_KURT_YLW_APRICORN
	jump .GaveKurtApricorns

.Grn:
	setevent EVENT_GAVE_KURT_GRN_APRICORN
	jump .GaveKurtApricorns

.Wht:
	setevent EVENT_GAVE_KURT_WHT_APRICORN
	jump .GaveKurtApricorns

.Blk:
	setevent EVENT_GAVE_KURT_BLK_APRICORN
	jump .GaveKurtApricorns

.Pnk:
	setevent EVENT_GAVE_KURT_PNK_APRICORN
	jump .GaveKurtApricorns

.GaveKurtApricorns:
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
.WaitForApricorns:
	writetext UnknownText_0x18e779
	waitbutton
	closetext
	special FadeBlackQuickly
	special ReloadSpritesNoPalettes
	pause 15
	special FadeInQuickly
	opentext
	jump .GotLureBall
	end

.Cancel:
	writetext UnknownText_0x18e7bc
	waitbutton
	closetext
	end

.ThatTurnedOutGreat:
	writetext UnknownText_0x18e82a
	waitbutton
.NoRoomForBall:
	closetext
	end

.GiveLevelBall:
	writetext UnknownText_0x18e7fb
	buttonsound
	verbosegiveitem2 LEVEL_BALL, VAR_KURT_APRICORNS
	iffalse .NoRoomForBall
	clearevent EVENT_GAVE_KURT_RED_APRICORN
	jump .ThatTurnedOutGreat

.GiveLureBall:
	writetext UnknownText_0x18e7fb
	buttonsound
	verbosegiveitem2 LURE_BALL, VAR_KURT_APRICORNS
	iffalse .NoRoomForBall
	clearevent EVENT_GAVE_KURT_BLU_APRICORN
	jump .ThatTurnedOutGreat

.GiveMoonBall:
	writetext UnknownText_0x18e7fb
	buttonsound
	verbosegiveitem2 MOON_BALL, VAR_KURT_APRICORNS
	iffalse .NoRoomForBall
	clearevent EVENT_GAVE_KURT_YLW_APRICORN
	jump .ThatTurnedOutGreat

.GiveFriendBall:
	writetext UnknownText_0x18e7fb
	buttonsound
	verbosegiveitem2 FRIEND_BALL, VAR_KURT_APRICORNS
	iffalse .NoRoomForBall
	clearevent EVENT_GAVE_KURT_GRN_APRICORN
	jump .ThatTurnedOutGreat

.GiveFastBall:
	writetext UnknownText_0x18e7fb
	buttonsound
	verbosegiveitem2 FAST_BALL, VAR_KURT_APRICORNS
	iffalse .NoRoomForBall
	clearevent EVENT_GAVE_KURT_WHT_APRICORN
	jump .ThatTurnedOutGreat

.GiveHeavyBall:
	writetext UnknownText_0x18e7fb
	buttonsound
	verbosegiveitem2 HEAVY_BALL, VAR_KURT_APRICORNS
	iffalse .NoRoomForBall
	clearevent EVENT_GAVE_KURT_BLK_APRICORN
	jump .ThatTurnedOutGreat

.GiveLoveBall:
	writetext UnknownText_0x18e7fb
	buttonsound
	verbosegiveitem2 LOVE_BALL, VAR_KURT_APRICORNS
	iffalse .NoRoomForBall
	clearevent EVENT_GAVE_KURT_PNK_APRICORN
	jump .ThatTurnedOutGreat

Falkner:
	faceplayer
	opentext
	writetext FalknerNotDoneTower
	waitbutton
	closetext
	end

KurtsHouseOakPhoto:
	jumptext KurtsHouseOakPhotoText

KurtsHouseLeafeonStatue:
	jumptext KurtsHouseLeafeonStatueText

KurtsHouseBookshelf:
	jumpstd difficultbookshelf

KurtsHouseRadio:
	jumpstd radio2
	
WalkUpToKurt:
	step UP
	step UP
	step RIGHT
	step UP
	step UP
	step_end
	
FalknerWalksToYou:
	step DOWN
	step LEFT
	step_end
	
FalknerWalksBack:
	step RIGHT
	step UP
	step_end
	
FalknerLeaves:
	step DOWN
	step LEFT
	step DOWN
	step DOWN
	step DOWN
	step_end

UnknownText_0x18e6c9:
	text "CÉSAR: Fabrico las"
	line "BALL de los"
	cont "BONGURI."

	para "Recógelos de los"
	line "árboles y"
	cont "tráemelos."

	para "Los usaré para"
	line "hacer las BALL."
	done

UnknownText_0x18e736:
	text "CÉSAR: ¿Tienes"
	line "un BONGURI?"

	para "¡Vale! Te haré"
	line "una BALL."
	done

UnknownText_0x18e779:
	text "KURT: ¡Espléndido!"

	para "Voy a comenzar"
	line "ahora mismo."
	done

UnknownText_0x18e7bc:
	text "CÉSAR: ¡Oh…!"
	line "¡Qué decepción!"
	done

UnknownText_0x18e7fb:
	text "CÉSAR: ¡<PLAYER>!"
	line "Acabo de terminar"
	cont "tu BALL. Tuya es."
	done

UnknownText_0x18e82a:
	text "CÉSAR: Ha salido"
	line "muy bien."

	para "Intenta capturar"
	line "#MON con ella."
	done


KurtsHouseOakPhotoText:
	text "Es CÉSAR en la"
	line "TORRE LATÓN con un"
	para "SABIO y un hombre"
	line "con gorra de"
	cont "CAPITÁN."
	done

KurtsHouseLeafeonStatueText:
	text "Es una estatua del"
	line "guardián del"
	cont "bosque."
	done
	
FalknerNotDoneTower:
	text "Solo cuando el"
	line "ANCIANO te dé"
	cont "su bendición,"

	para "aceptaré tu"
	line "desafío."	
	done
	
KurtTalks:
	text "CÉSAR: ¿Mmm?"

	para "Debes de ser,"
	line "<PLAYER>, ¿no?"
	
	para "El PROF. OAK me"
	line "dijo que vendrías."
		
	para "Ese vejete siempre"
	line "siempre hace las"
	cont "cosas sin pensar…"
	
	para "En fin, OAK habla"
	line "muy bien de ti…"
	
	para "Eso es todo lo que"
	line "necesito saber."
	
	para "La mejor forma de"
	line "completar la"
	cont "#DEX es…"

	para "¡Superar el"
	line "desafío de la"
	cont "LIGA #MON!"
	
	para "Hay muchos"
	line "GIMNASIOS por"
	cont "todo NIHON."
	
	para "Superarlos todos"
	line "será una ardua"
	cont "tarea, te aviso."
	done
	
KurttoFalkner:
	text "PEGASO es el"
	line "LÍDER del GIMNASIO"
	cont "de esta ciudad."
	done

FalknerTalks:	
	text "PEGASO: Vaya, ¿y"
	line "tú quién eres?"
	
	para "<PLAYER>,"
	line "¿eh? ¿Qué te"
	cont "trae por aquí?"
	
	para "…"
	
	para "Ya veo. Así que"
	line "aspiras a la"
	cont "LIGA #MON."
	
	para "Mi nombre es"
	line "PEGASO."
	
	para "Soy el LÍDER"
	line "de GIMNASIO"
	cont "de esta ciudad."
	
	para "Si deseas desa-"
	line "fiarme, primero"
	cont "deberás demostrar"
	cont "tu valía en la"
	cont "TORRE LATÓN."
	
	para "Solo cuando el"
	line "ANCIANO te dé"
	cont "su bendición,"

	para "aceptaré tu"
	line "desafío."	
	done
	
FalknerTalks2:
	text "PEGASO: Bien."
	line "Veo que el ANCIANO"
	cont "te ha dado su"
	cont "bendición."
	
	para "Muy bien."
	line "Acepto tu"
	cont "desafío."
	
	para "Regresaré al"
	line "GIMNASIO."
	cont "Te esperaré allí."

	done
KurtHeadToTower:
	text "Ve a la TORRE."
	
	para "Está al norte de"
	line "aquí."
	done

	
KurtICanMakeBalls:
	text "CÉSAR: Bien hecho."
	line "Has superado la"
	cont "TORRE."
	
	para "OAK tenía razón"
	line "acerca de ti"
	cont "ti…"
	
	para "Te fabricaré"
	line "# BALLS especi-"
	cont "ales si me traes"
	cont "BONGURIS."
	
	para "Toma, te daré"
	line "esta ahora."
	done

KurtsHouse_MapEvents:
	db 0, 0 ; filler

	db 2 ; warp events
	warp_event  3,  7, PAGOTA_CITY, 10
	warp_event  4,  7, PAGOTA_CITY, 10

	db 0 ; coord events

	db 1 ; bg events
	bg_event  5,  1, BGEVENT_READ, KurtsHouseBookshelf

	db 2 ; object events
	object_event  4,  2, SPRITE_KURT, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Kurt1, EVENT_KURTS_HOUSE_KURT_1
	object_event  6,  2, SPRITE_FALKNER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Falkner, EVENT_KURTS_HOUSE_FALKNER
