	const_def 2 ; object constants
	const CROWN_PASS_SILVER

CrownPass_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

RivalBattleFinal:
	showemote EMOTE_SHOCK, PLAYER, 15
	special FadeOutMusic
	pause 15
	turnobject CROWN_PASS_SILVER, DOWN
	pause 15
	applymovement CROWN_PASS_SILVER, CrownPassSilverWalksToPlayer
	turnobject PLAYER, LEFT
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext CrownPassSilverBeforeText
	waitbutton
	closetext
	checkevent EVENT_GOT_CRUIZE_FROM_OAK
	iftrue .cruise
	checkevent EVENT_GOT_CHIKORITA_FROM_OAK
	iftrue .CHIKORITA
	winlosstext CrownPassSilverWinText, CrownPassSilverLossText
	loadtrainer RIVAL1, RIVAL1_5_CRUIZE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	jump .returnfrombattle

.cruise
	winlosstext CrownPassSilverWinText, CrownPassSilverLossText
	loadtrainer RIVAL1, RIVAL1_5_CHIKORITA
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	jump .returnfrombattle

.CHIKORITA
	winlosstext CrownPassSilverWinText, CrownPassSilverLossText
	loadtrainer RIVAL1, RIVAL1_5_FLAMBEAR
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	jump .returnfrombattle

.returnfrombattle
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext CrownPassSilverAfterText
	waitbutton
	closetext
	applymovement PLAYER, CrownPassPlayer1StepToTheSide
	applymovement CROWN_PASS_SILVER, CrownPassSilverLeavesMovement
	disappear CROWN_PASS_SILVER
	setscene SCENE_CROWN_PASS_NOTHING
	setevent EVENT_EMERGENCY_SWITCH
	setmapscene CROWN_CITY, SCENE_CROWN_PASS_MEET_RIVAL
	special HealParty
	special FadeOutMusic
	waitsfx
	playmapmusic
	pause 15
	end

CrownPassHiddenFullRestore:
	hiddenitem FULL_RESTORE, EVENT_CROWN_PASS_HIDDEN_FULL_RESTORE

CrownPassHiddenXSpecial:
	hiddenitem X_SPECIAL, EVENT_CROWN_PASS_HIDDEN_X_SPECIAL

CrownPassSilverWalksToPlayer:
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	turn_head RIGHT
	step_end

CrownPassPlayer1StepToTheSide:
	step RIGHT
	turn_head LEFT
	step_end

CrownPassSilverLeavesMovement:
	step RIGHT
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end

CrownPassSilverBeforeText:
	text "¡Hola, <PLAYER>!"
	para "…"
	para "Vas a escalar el"
	line "MT. FUJI, ¿no?"
	para "Ha sido un largo"
	line "viaje."
	para "Hemos pasado por"
	line "muchas cosas."
	para "¿Están tus #MON"
	line "listos?"
	para "¿Lo están los"
	line "míos?"
	para "¡Vamos a compro-"
	line "barlo, aquí y"
	cont "ahora!"
	para "¡Un combate entre"
	line "amigos!"
	done

CrownPassSilverWinText:
	text "…"
	done

CrownPassSilverLossText:
	text "…"
	done

CrownPassSilverAfterText:
	text "¿Sabes de qué me"
	line "he dado cuenta?"

	para "Me emocionaba"
	line "desafiar a la"
	cont "LIGA."

	para "Quería tener los"
	line "#MON más"
	cont "fuertes."
	
	para "Quería ser el"
	line "entrenador más"
	cont "poderoso."
	
	para "Solo quería"
	line "derrotar a otros"
	
	para "entrenadores para"
	line "demostrar lo bueno"
	cont "que soy."
	
	para "Pero lidiar con el"
	line "TEAM ROCKET me"
	cont "hizo pensar."
	
	para "Ellos solo ven a"
	line "los #MON como"
	cont "herramientas que"
	cont "usar."
	
	para "Y aunque sus"
	line "ambiciones eran"
	
	para "malvadas y las"
	line "mías solo egoís-"
	
	para "tas, me he dado"
	line "cuenta de que veía"
	
	para "a los #MON de"
	line "una manera pareci-"
	cont "da a la de ellos."
	
	para "He visto a mi"
	line "equipo solo como"
	
	para "una manera de"
	line "tener fuerza."
	
	para "Y entrenar #MON"
	line "no debería ser"
	cont "algo así."
	
	para "Tengo que tratar-"
	line "los con cariño."
	
	para "Y creo que no"
	line "estoy preparado"
	
	para "para desafiar a la"
	line "LIGA hasta que lo"
	
	para "haya hecho y me"
	line "asegure de que"
	
	para "están listos para"
	line "el desafío."
	
	para "Así que primero"
	line "voy a entrenar"
	cont "algo más."
	
	para "¡Me aseguraré de"
	line "que mis #MON y"

	para "yo estemos listos"
	line "para la LIGA, com-"
	cont "batiendo juntos!"

	para "<PLAYER>,"
	line "buena suerte."

	para "Ya nos veremos."
	done

CrownPass_MapEvents:
	db 0, 0 ; filler

	db 2 ; warp events
	warp_event 10, 33, VICTORY_ROAD_GATE, 3
	warp_event 11,  1, CROWN_CITY, 1

	db 1 ; coord events
	coord_event 12,  7, SCENE_DEFAULT, RivalBattleFinal

	db 2 ; bg events
	bg_event  5, 16, BGEVENT_ITEM, CrownPassHiddenFullRestore
	bg_event 12, 14, BGEVENT_ITEM, CrownPassHiddenXSpecial

	db 1 ; object events
	object_event 11,  2, SPRITE_SILVER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_EMERGENCY_SWITCH
