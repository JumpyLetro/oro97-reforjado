	const_def 2 ; object constants
	const RADIOTOWER2F_JIGGLYPUFF
	const RADIOTOWER2F_BUENA
	const RADIOTOWER2F_RECEPTIONIST
	const RADIOTOWER2F_ROCKER
	const RADIOTOWER2F_GRUNTM24
	const RADIOTOWER2F_GRUNTM26

GetLanguage_RadioTower2F:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

;	const RADIOTOWER2F_LILY

RadioTower2F_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

RadioTower2FUnusedDummyScene:
; unused
	end


RadioTowerJigglypuff:
	opentext
	callasm GetLanguage_RadioTower2F
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext RadioTowerJigglypuffText_ENG
	jump .Continue
.Spanish:
	writetext RadioTowerJigglypuffText_ESP
	jump .Continue
.Japanese:
	writetext RadioTowerJigglypuffText_JPN
	jump .Continue
.Continue:
	cry JIGGLYPUFF
	waitbutton
	closetext
	end

Buena:
	faceplayer
	opentext
	checkflag ENGINE_ROCKETS_IN_RADIO_TOWER
	iftrue .MidRocketTakeover
	checkevent EVENT_MET_BUENA
	iffalse .Introduction
	checkflag ENGINE_BUENAS_PASSWORD_2
	iftrue .PlayedAlready
	checkcode VAR_HOUR
	ifless 18, .TooEarly
	checkflag ENGINE_BUENAS_PASSWORD
	iffalse .TuneIn
	checkitem BLUE_CARD
	iffalse .NoBlueCard
	checkcode VAR_BLUECARDBALANCE
	ifequal 30, .BlueCardCapped0
	playmusic MUSIC_BUENAS_PASSWORD
	writetext UnknownText_0x5de35
	special AskRememberPassword
	iffalse .ForgotPassword
	writetext UnknownText_0x5de84
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
	checkcode VAR_FACING
	ifnotequal RIGHT, .DontNeedToMove
	applymovement PLAYER, MovementData_0x5d921
.DontNeedToMove:
	turnobject PLAYER, RIGHT
	opentext
	writetext UnknownText_0x5dedd
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, DOWN
	refreshscreen
	special BuenasPassword
	closetext
	iffalse .WrongAnswer
	opentext
	writetext UnknownText_0x5dfc1
	waitbutton
	closetext
	checkcode VAR_BLUECARDBALANCE
	addvar 1
	writevarcode VAR_BLUECARDBALANCE
	waitsfx
	playsound SFX_TRANSACTION
	setflag ENGINE_BUENAS_PASSWORD_2
	pause 20
	turnobject RADIOTOWER2F_BUENA, RIGHT
	opentext
	writetext UnknownText_0x5e054
	waitbutton
	closetext
	special FadeOutMusic
	pause 20
	special RestartMapMusic
	checkcode VAR_BLUECARDBALANCE
	ifequal 30, .BlueCardCapped1
	end

.Introduction:
	writetext UnknownText_0x5dcf4
	buttonsound
	setevent EVENT_MET_BUENA
	verbosegiveitem BLUE_CARD
.TuneIn:
	writetext UnknownText_0x5de10
	waitbutton
	closetext
	checkcellnum PHONE_BUENA
	iftrue .Registered0
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER
	iftrue .OfferedNumberBefore
.Registered0:
	turnobject RADIOTOWER2F_BUENA, RIGHT
	end

.ForgotPassword:
	writetext UnknownText_0x5df29
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
	special FadeOutMusic
	pause 20
	special RestartMapMusic
	end

.PlayedAlready:
	writetext UnknownText_0x5df6c
	waitbutton
	closetext
	checkcellnum PHONE_BUENA
	iftrue .Registered1
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER
	iftrue .OfferedNumberBefore
.Registered1:
	turnobject RADIOTOWER2F_BUENA, RIGHT
	pause 10
	end

.WrongAnswer:
	setflag ENGINE_BUENAS_PASSWORD_2
	opentext
	writetext UnknownText_0x5e01c
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
	pause 20
	opentext
	writetext UnknownText_0x5e054
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
	special FadeOutMusic
	pause 20
	special RestartMapMusic
	end

.MidRocketTakeover:
	writetext UnknownText_0x5e0c2
	waitbutton
	closetext
	end

.NoBlueCard:
	writetext UnknownText_0x5e192
	waitbutton
	closetext
	checkcellnum PHONE_BUENA
	iftrue .Registered2
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER_NO_BLUE_CARD
	iftrue .OfferedNumberBefore
.Registered2:
	turnobject RADIOTOWER2F_BUENA, RIGHT
	end

.BlueCardCapped0:
	writetext UnknownText_0x5e0f1
	waitbutton
	closetext
	checkcellnum PHONE_BUENA
	iftrue .Registered3
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER_NO_BLUE_CARD
	iftrue .OfferedNumberBefore
.Registered3:
	turnobject RADIOTOWER2F_BUENA, RIGHT
	end

.TooEarly:
	writetext UnknownText_0x5e131
	waitbutton
	closetext
	checkcellnum PHONE_BUENA
	iftrue .Registered4
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER
	iftrue .OfferedNumberBefore
.Registered4:
	end

.BlueCardCapped1:
	checkcellnum PHONE_BUENA
	iftrue .HasNumber
	pause 20
	turnobject RADIOTOWER2F_BUENA, DOWN
	pause 15
	turnobject PLAYER, UP
	pause 15
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER_NO_BLUE_CARD
	iftrue .OfferedNumberBefore
	showemote EMOTE_SHOCK, RADIOTOWER2F_BUENA, 15
	setevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER_NO_BLUE_CARD
	setevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER
	opentext
	writetext UnknownText_0x5e1ee
	jump .AskForNumber

.OfferedNumberBefore:
	opentext
	writetext UnknownText_0x5e2bf
.AskForNumber:
	askforphonenumber PHONE_BUENA
	ifequal PHONE_CONTACTS_FULL, .PhoneFull
	ifequal PHONE_CONTACT_REFUSED, .NumberDeclined
	writetext UnknownText_0x5e2f3
	playsound SFX_REGISTER_PHONE_NUMBER
	waitsfx
	buttonsound
	writetext UnknownText_0x5e310
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
	addcellnum PHONE_BUENA
	end

.NumberDeclined:
	writetext UnknownText_0x5e33c
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
	end

.PhoneFull:
	writetext UnknownText_0x5e35e
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
.HasNumber:
	end

RadioTowerBuenaPrizeReceptionist:
	faceplayer
	opentext
	checkitem BLUE_CARD
	iffalse .NoCard
	writetext UnknownText_0x5e392
	buttonsound
	special BuenaPrize
	closetext
	end

.NoCard:
	writetext UnknownText_0x5e3d8
	buttonsound
	closetext
	end

RadioTower2FSalesSign:
	jumptext RadioTower2FSalesSignText

RadioTower2FOaksPKMNTalkSign:
	jumptext RadioTower2FOaksPKMNTalkSignText

RadioTower2FPokemonRadioSign:
	jumptext RadioTower2FPokemonRadioSignText
	
RadioTower2fRocker:
	faceplayer
	opentext
	checkflag ENGINE_ROCKETS_IN_RADIO_TOWER
	iftrue .MidRocketTakeover2fRocker
	writetext RadioTower2fRockerText
	waitbutton
	closetext
	end
.MidRocketTakeover2fRocker
	writetext RadioTower2fRockerTextTakeover
	waitbutton
	closetext
	end
	
TrainerGruntM24:
	trainer GRUNTF, GRUNTF_8, EVENT_BEAT_ROCKET_GRUNTM_24, GruntM24SeenText, GruntM24BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntM24AfterBattleText
	waitbutton
	closetext
	end
	
TrainerGruntM26:
	trainer GRUNTM, GRUNTM_26, EVENT_BEAT_ROCKET_GRUNTM_26, GruntM26SeenText, GruntM26BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntM26AfterBattleText
	waitbutton
	closetext
	end

GruntM24SeenText:
	text "El TEAM ROCKET"
	line "puede operar en"
	cont "bases secretas."
	para "¡Pero no tenemos"
	line "inconveniente en"
	para "irrumpir y llevar-"
	line "nos lo que haga"
	cont "falta si es"
	cont "necesario!"
	done
	
GruntM24BeatenText:
	text "¡Tú no has tenido"
	line "inconveniente en"
	cont "derrotarme!"
	done
	
GruntM24AfterBattleText:
	text "¿Conoces a nuestro"
	line "líder?"
	para "Me da a mí que no"
	line "os llevaríais"
	cont "bien."
	done

GruntM26SeenText:
	text "¿Que por qué"
	line "estamos aquí?"
	para "¡Porque tu amigo y"
	line "tú destruisteis"
	cont "nuestra antena!"
	para "¿Por qué crear"
	line "otra cuando pode-"
	cont "mos robar esta?"
	done
	
GruntM26BeatenText:
	text "¡Auch!"
	done
	
GruntM26AfterBattleText:
	text "¡Hemos tenido"
	line "muchos problemas"
	cont "por vuestra culpa!"
	done

	
RadioTower2fRockerTextTakeover:
	text "¡Todas las"
	line "estaciones de"
	para "radio están"
	line "hablando sobre el"
	cont "TEAM ROCKET!"
	done

RadioTower2fRockerText:
	text "¿Has escuchado la"
	line "Marcha #MON?"
	para "Hace que aparezcan"
	line "más #MON"
	cont "salvajes."
	done

MovementData_0x5d921:
;	slow_step DOWN
;	slow_step RIGHT
	step_end


RadioTowerJigglypuffText_ENG:
	text "JIGGLYPUFF:"
	line "Jiggly…"
	done
RadioTowerJigglypuffText_ESP:
	text "BLANDUCHE:"
	line "Duche…"
	done
RadioTowerJigglypuffText_JPN:
	text "PUDDING:"
	line "Puddi…"
	done

UnknownText_0x5dcf4:
	text "BUENA: ¡Hola!"
	line "¡Soy BUENA!"

	para "¿Conoces un"
	line "programa de radio"
	cont "llamado CÓDIGO?"

	para "Si puedes decirme"
	line "el código del"

	para "programa, ganarás"
	line "puntos."

	para "¡Acumula puntos y"
	line "cámbiaselos a esa"

	para "dulce jovencita de"
	line "ahí para recibir"
	cont "regalos!"

	para "¡Allá vamos!"

	para "¡Es tu propia"
	line "tarjeta de puntos!"
	done

UnknownText_0x5de10:
	text "BUENA: ¡Sintoniza"
	line "mi SHOW CÓDIGO!"
	done

UnknownText_0x5de35:
	text "BUENA: ¡Hola!"
	line "¿Sintonizaste mi"
	cont "programa de radio?"

	para "¿Recuerdas el"
	line "código de hoy?"
	done

UnknownText_0x5de84:
	text "BUENA: ¡Oh, guau!"
	line "¡Gracias!"

	para "¿Cómo decías que"
	line "te llamabas?"

	para "…"
	line "¡<PLAYER>, vale!"

	para "Venga, <PLAYER>."
	line "Únete al show."
	done

UnknownText_0x5dedd:
	text "BUENA: ¿Todos"
	line "preparados?"

	para "¡Quiero oírte"
	line "decir el código"

	para "de hoy, <PLAY_G>!"
	done

UnknownText_0x5df29:
	text "BUENA: Vuelve"
	line "tras escuchar mi"

	para "show, ¿vale?"
	line "¡Hasta luego!"
	done

UnknownText_0x5df6c:
	text "BUENA: Lo siento…"

	para "Sólo tienes una"
	line "oportunidad por"
	cont "día."

	para "¡Vuelve mañana"
	line "para otro intento!"
	done

UnknownText_0x5dfc1:
	text "BUENA: ¡YUUUUPI!"
	line "¡Correcto!"

	para "¡Me habías oído!"
	line "¡Estoy muy feliz!"

	para "¡Ganaste un punto!"
	line "¡Felicidades!"
	done

UnknownText_0x5e01c:
	text "BUENA: Ooooh…"
	line "Incorrecto…"

	para "¿Has olvidado el"
	line "código?"
	done

UnknownText_0x5e054:
	text "BUENA: Hemos"
	line "concursado con"

	para "<PLAY_G>. ¡Gracias"
	line "por venir!"

	para "¡Espero que todos"
	line "los oyentes vengan"

	para "también!"
	line "¡Estaré esperando!"
	done

UnknownText_0x5e0c2:
	text "BUENA: ¿Eh?"
	line "¿El código de hoy?"

	para "¡AYUDA,"
	line "por supuesto!"
	done

UnknownText_0x5e0f1:
	text "BUENA: Tu TARJETA"
	line "AZUL está llena."

	para "¡Consigue algún"
	line "premio fabuloso!"
	done

UnknownText_0x5e131:
	text "BUENA: ¡Sintoniza"
	line "con CÓDIGO todos"

	para "los días desde las"
	line "seis de la tarde"
	cont "hasta medianoche!"

	para "¡Sintoniza y luego"
	line "ven a visitarnos!"
	done

UnknownText_0x5e192:
	text "BUENA: ¿Eh?"
	line "¿Olvidaste traer"
	cont "tu TARJETA AZUL?"

	para "No puedo darte"
	line "puntos si no la"
	cont "tienes."
	done

UnknownText_0x5e1ee:
	text "BUENA: ¡Oh! ¡Tu"
	line "TARJETA AZUL ha"

	para "llegado hoy hasta"
	line "los 30 puntos!"
	cont "¡Increíble!"

	para "Mmm… No hay ningún"
	line "premio por llegar"

	para "a los 30 puntos,"
	line "pero…"

	para "Has venido muy a"
	line "menudo, <PLAY_G>."

	para "¡Te ofreceré algo"
	line "especial!"

	para "¿Quieres mi número"
	line "de teléfono?"
	done

UnknownText_0x5e2bf:
	text "BUENA: <PLAY_G>,"
	line "¿quieres registrar"

	para "mi número de"
	line "teléfono?"
	done

UnknownText_0x5e2f3:
	text "<PLAYER> registró"
	line "el número de"
	cont "teléfono de BUENA."
	done

UnknownText_0x5e310:
	text "BUENA: ¡Llámame"
	line "cuando quieras!"
	done

UnknownText_0x5e33c:
	text "BUENA: Ooh… Es un"
	line "premio especial…"
	done

UnknownText_0x5e35e:
	text "BUENA: <PLAY_G>, no"
	line "queda espacio en"

	para "tu agenda para mi"
	line "número…"
	done

UnknownText_0x5e392:
	text "¡Puedes cambiar"
	line "los puntos guarda-"
	cont "dos por el premio"
	cont "de tu elección!"
	done

UnknownText_0x5e3d8:
	text "No puedes cambiar"
	line "puntos sin tu"
	cont "TARJETA AZUL."

	para "¡No olvides tu"
	line "TARJETA AZUL!"
	done

RadioTower2FSalesSignText:
	text "P1 ESTUDIO 1"
	done

RadioTower2FOaksPKMNTalkSignText:
	text "La HORA #MON"
	line "del PROF. OAK."

	para "¡El mejor programa"
	line "de la radio!"
	done

RadioTower2FPokemonRadioSignText:
	text "RADIO #MON"
	para "A cualquier hora"
	line "y en todas partes."
	done

RadioTower2F_MapEvents:
	db 0, 0 ; filler

	db 2 ; warp events
	warp_event  0,  0, RADIO_TOWER_3F, 1
	warp_event  7,  0, RADIO_TOWER_1F, 3

	db 0 ; coord events

	db 3 ; bg events
	bg_event  5,  0, BGEVENT_READ, RadioTower2FSalesSign
	bg_event  6, -1, BGEVENT_READ, RadioTower2FOaksPKMNTalkSign
	bg_event  3,  0, BGEVENT_READ, RadioTower2FPokemonRadioSign

	db 6 ; object events
;	object_event  0,  1, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, RadioTower2FBlackBelt1Script, EVENT_RADIO_TOWER_BLACKBELT_BLOCKS_STAIRS
;	object_event  1,  1, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, RadioTower2FBlackBelt2Script, EVENT_RADIO_TOWER_CIVILIANS_AFTER
	object_event  4,  1, SPRITE_JIGGLYPUFF, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, RadioTowerJigglypuff, -1
	object_event  0,  5, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, Buena, -1
	object_event  4,  6, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, RadioTowerBuenaPrizeReceptionist, EVENT_GOLDENROD_CITY_CIVILIANS
	object_event  6,  5, SPRITE_ROCKER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 1, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, RadioTower2fRocker, -1
	object_event  2,  1, SPRITE_ROCKET_GIRL, SPRITEMOVEDATA_STANDING_DOWN, 1, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerGruntM24, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event  6,  1, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 1, 1, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 4, TrainerGruntM26, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
;	object_event  6,  5, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_RIGHT, 1, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, RadioTower2fLily, -1

