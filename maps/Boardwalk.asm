	const_def 2 ; object constants
	const BOARDWALK_BUG_CATCHER
	const BOARDWALK_SUPER_NERD2
	const BOARDWALK_SUPER_NERD3
	const BOARDWALK_FISHER
	const BOARDWALK_LASS
	const BOARDWALK_YOUNGSTER
	const BOARDWALK_INSTRUCTOR
	const BOARDWALK_POKEFAN_M
	const BOARDWALK_ITEMBALL

GetLanguage_Boardwalk:
	ld a, [wGBPrinter]
	ld [wScriptVar], a
	ret

Boardwalk_MapScripts:
	db 0 ; scene scripts

	db 1 ; callbacks
	callback MAPCALLBACK_OBJECTS, .MoveTutor

.MoveTutor:
	checkevent EVENT_CLEARED_RADIO_TOWER
	iffalse .MoveTutorDisappear
	checkitem COIN_CASE
	iffalse .MoveTutorDisappear
	appear BOARDWALK_POKEFAN_M
	return

.MoveTutorDisappear:
	disappear BOARDWALK_POKEFAN_M
	return

MoveTutorScript:
	faceplayer
	opentext
	writetext UnknownText_0x199042
	yesorno
	iffalse .Refused
	special DisplayCoinCaseBalance
	writetext UnknownText_0x199090
	yesorno
	iffalse .Refused2
	checkcoins 4000
	ifequal HAVE_LESS, .NotEnoughMoney
	writetext UnknownText_0x1990ce
	loadmenu .MoveMenuHeader
	verticalmenu
	closewindow
	ifequal MOVETUTOR_FLAMETHROWER, .Flamethrower
	ifequal MOVETUTOR_THUNDERBOLT, .Thunderbolt
	ifequal MOVETUTOR_ICE_BEAM, .IceBeam
	jump .Incompatible

.Flamethrower:
	writebyte MOVETUTOR_FLAMETHROWER
	writetext UnknownText_0x1991cf
	special MoveTutor
	ifequal FALSE, .TeachMove
	jump .Incompatible

.Thunderbolt:
	writebyte MOVETUTOR_THUNDERBOLT
	writetext UnknownText_0x1991cf
	special MoveTutor
	ifequal FALSE, .TeachMove
	jump .Incompatible

.IceBeam:
	writebyte MOVETUTOR_ICE_BEAM
	writetext UnknownText_0x1991cf
	special MoveTutor
	ifequal FALSE, .TeachMove
	jump .Incompatible

.MoveMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 2, 15, TEXTBOX_Y - 1
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR ; flags
	db 4 ; items
	db "LANZALLAMAS@"
	db "RAYO@"
	db "RAYO HIELO@"
	db "SALIR@"

.Refused:
	writetext UnknownText_0x1990b4
	waitbutton
	closetext
	end

.Refused2:
	writetext UnknownText_0x199107
	waitbutton
	closetext
	end

.TeachMove:
	writetext UnknownText_0x19913a
	buttonsound
	takecoins 4000
	waitsfx
	playsound SFX_TRANSACTION
	special DisplayCoinCaseBalance
	writetext UnknownText_0x19918b
	waitbutton
	closetext
	end

.Incompatible:
	writetext UnknownText_0x1991a4
	waitbutton
	closetext
	end

.NotEnoughMoney:
	writetext UnknownText_0x1991ac
	waitbutton
	closetext
	end
	

TrainerCamperSpencer:
	trainer CAMPER, SPENCER, EVENT_BEAT_CAMPER_SPENCER, CamperSpencerSeenText, CamperSpencerBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CamperSpencerAfterBattleText
	waitbutton
	closetext
	end
	
TrainerInstructorCliff:
	trainer INSTRUCTOR, CLIFF, EVENT_BEAT_INSTRUCTOR_CLIFF, InstructorCliffSeenText, InstructorCliffBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext InstructorCliffAfterBattleText
	waitbutton
	closetext
	end

TrainerPokemaniacBrent:
	trainer POKEMANIAC, BRENT, EVENT_BEAT_POKEMANIAC_BRENT, PokemaniacBrentSeenText, PokemaniacBrentBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PokemaniacBrentAfterBattleText
	waitbutton
	closetext
	end
	
TrainerFledglingHidalgo:
	trainer FLEDGLING, HIDALGO, EVENT_BEAT_FLEDGLING_HIDALGO, FledglingHidalgoSeenText, FledglingHidalgoBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FledglingHidalgoAfterBattleText
	waitbutton
	closetext
	end

TrainerPokemaniacRon:
	trainer POKEMANIAC, RON, EVENT_BEAT_POKEMANIAC_RON, PokemaniacRonSeenText, PokemaniacRonBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PokemaniacRonAfterBattleText
	waitbutton
	closetext
	end

TrainerFisherMarvin:
	trainer FISHER, MARVIN, EVENT_BEAT_FISHER_MARVIN, FisherMarvinSeenText, FisherMarvinBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FisherMarvinAfterBattleText
	waitbutton
	closetext
	end

TrainerPicnickerTiffany:
	trainer PICNICKER, TIFFANY, EVENT_BEAT_PICNICKER_TIFFANY, PicnickerTiffanySeenText, PicnickerTiffanyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PicnickerTiffanyWantsPicnicText
	waitbutton
	closetext
	end

BoardwalkRinringGuyScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_TM12_PAY_DAY
	iftrue .GotPayday
	writetext BoardwalkRinringGuyText
	buttonsound
	verbosegiveitem TM_PAY_DAY
	iffalse .NoRoom
	setevent EVENT_GOT_TM12_PAY_DAY
.GotPayday:
	writetext BoardwalkRinringGuyPaydayText
	waitbutton
.NoRoom:
	closetext
	end

BoardwalkRinringScript:
	opentext
	callasm GetLanguage_Boardwalk
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
.English:
	writetext BoardwalkRinringText_ENG
	jump .Done
.Spanish:
	writetext BoardwalkRinringText_ESP
.Done:
	cry RINRING
	waitbutton
	closetext
	end

BoardwalkSign1:
	jumptext BoardwalkSign1Text

BoardwalkSign2:
	jumptext BoardwalkSign2Text

BoardwalkTrainerTips:
	jumptext BoardwalkTrainerTipsText

BoardwalkAmuletCoin:
	itemball AMULET_COIN

FledglingHidalgoSeenText:
	text "¿Puedo combatir"
	line "contigo?"
	done
	
FledglingHidalgoBeatenText:
	text "¡Qué difícil!"
	done
	
FledglingHidalgoAfterBattleText:
	text "¡Me esforzaré para"
	line "seguir mejorando!"
	done
	

InstructorCliffSeenText:
	text "¡Este nuevo CASINO"
	line "es genial!"

	para "Es una buena forma"
	line "de descansar de"
	cont "corregir exámenes."
	done

InstructorCliffBeatenText:
	text "Perder en #MON"
	line "es peor que en"
	cont "las tragaperras…"
	done

InstructorCliffAfterBattleText:
	text "Siempre tengo que"
	line "hacer horas extras"

	para "cuando tengo que"
	line "corregir exámenes."
	done

PokemaniacBrentSeenText:
	text "¡Eh! ¿Tienes algún"
	line "#MON raro?"
	done

PokemaniacBrentBeatenText:
	text "¡Oh, mis pobres"
	line "#MON!"
	done

PokemaniacBrentAfterBattleText:
	text "Sería feliz con"
	line "sólo tener un"
	cont "#MON raro."
	done

PokemaniacRonSeenText:
	text "¿Te lo puedes"
	line "creer?"
	para "¡<RIVAL> ha"
	line "arrasado con mi"
	cont "equipo!"
	para "¡Maldición! ¡Mis"
	line "#MON son"
	cont "geniales!"
	para "¡Seguro que a ti"
	line "te puedo ganar!"
	done

PokemaniacRonBeatenText:
	text "¡Mi equipo lo"
	line "hizo muy bien!"
	done

PokemaniacRonAfterBattleText:
	text "Es bueno que a la"
	line "gente le gusten"
	para "distintos tipos de"
	line "#MON."
	para "No sólo se trata"
	line "de tener el más"
	cont "fuerte."
	done

FisherMarvinSeenText:
	text "No estoy en racha."
	para "Quizá sea por el"
	line "equipo que uso."
	para "Luchemos. A ver si"
	line "cambia mi suerte."
	done

FisherMarvinBeatenText:
	text "He perdido, pero"
	line "me siento mejor."
	done

FisherMarvinAfterBattleText:
	text "Las CEBO BALL de"
	line "CÉSAR son las"
	para "mejores para"
	line "pescar #MON."
	para "Son mucho más"
	line "efectivas que las"
	cont "ULTRA BALL."
	done

CamperSpencerSeenText:
	text "Puedo hacer muchas"
	line "cosas con mis"
	para "#MON."
	line "¡Es muy divertido!"
	done

CamperSpencerBeatenText:
	text "Perder no es nada"
	line "divertido…"
	done

CamperSpencerAfterBattleText:
	text "¿Has estado alguna"
	line "vez en el BOSQUE"
	cont "JADE?"
	para "Teníamos pensado"
	line "acampar aquí."
	done

PicnickerTiffanySeenText:
	text "¿Vas a ir al"
	line "CASINO?"
	para "¡Juguemos un"
	line "ratito!"
	done

PicnickerTiffanyBeatenText:
	text "¡He jugado mucho!"
	done

PicnickerTiffanyWantsPicnicText:
	text "Voy a ir de pícnic"
	line "con mis #MON."
	para "¿No te vienes?"
	done

BoardwalkSign1Text:
	text "PASARELA"
	para "PUEBLO SÁNSCRITO -"
	line "CIUDAD PUNTERA"
	done

BoardwalkSign2Text:
	text "CASINO MARÍTIMO"
	para "¡Tu fuente de"
	line "diversión!"
	done

BoardwalkTrainerTipsText:
	text "PISTAS ENTRENADOR"
	para "Todos los #MON"
	line "tienen ventajas y"
	para "desventajas según"
	line "el tipo."
	para "Entre dos #MON"
	line "de distinto tipo,"
	para "puede perder el"
	line "de nivel superior."
	para "Aprende qué tipos"
	line "son fuertes o"
	para "débiles contra tu"
	line "tipo de #MON."
	done
	
	
UnknownText_0x199042:
	text "Puedo enseñar a tu"
	line "#MON movimien-"

	para "tos increíbles"
	line "si quieres."

	para "¿Quierse que les"
	line "enseñe algún"
	cont "movimiento nuevo?"
	done

UnknownText_0x199090:
	text "Te costará 4000"
	line "fichas. ¿Vale?"
	done

UnknownText_0x1990b4:
	text "Auu… Pero"
	line "son increíbles…"
	done

UnknownText_0x1990ce:
	text "¡Juajuajuá! ¡No"
	line "te arrepentirás!"

	para "¿Qué movimiento"
	line "quieres que"
	cont "te enseñe?"
	done

UnknownText_0x199107:
	text "Mm, qué pena."
	line "Tendré que ir"
	cont "a casa por más"
	cont "dinero…"
	done

UnknownText_0x19913a:
	text "Si entiendes qué"
	line "tiene de especial"

	para "este movimiento,"
	line "es que dominas"
	cont "los combates."
	done

UnknownText_0x19918b:
	text "¡Juajuajuá!"
	line "¡Gracias, joven!"
	done

UnknownText_0x1991a4:
	text "Pe… Pero…"
	done

UnknownText_0x1991ac:
	text "…No tienes sufi-"
	line "cientes fichas…"
	done


UnknownText_0x1991cf:
	text_start
	done

BoardwalkRinringGuyText:
	text "Nunca me aburro"
	line "en el CASINO."

	para "Cualquier pérdida"
	line "puede ser luego"
	cont "una ganancia…"

	para "Toma, te comparti-"
	line "ré mi secreto."

	para "…¡No se lo"
	line "digas a nadie!"
	done

BoardwalkRinringGuyPaydayText:
	text "Es DÍA DE PAGO."

	para "Puedes usarlo para"
	line "ganar dinero cuan-"
	cont "do te haga falta."

	para "Pero que quede"
	line "entre nosotros."

	para "¡Podrías hacer"
	line "quebrar el CASINO!"
	done

BoardwalkRinringText_ENG:
	text "RINRING: ¡Ririrí!"
	done

BoardwalkRinringText_ESP:
	text "GATABEL: ¡Belbel!"
	done

Boardwalk_MapEvents:
	db 0, 0 ; filler

	db 8 ; warp events
	warp_event  6, 51, BOARDWALK_TEKNOS_GATE, 1
	warp_event  7, 51, BOARDWALK_TEKNOS_GATE, 2
	warp_event 14,  9, BOARDWALK_SANSKRIT_GATE, 3
	warp_event 14,  5, BOARDWALK_SANSKRIT_GATE, 1
	warp_event 15,  5, BOARDWALK_SANSKRIT_GATE, 2
	warp_event 15,  9, BOARDWALK_SANSKRIT_GATE, 4
	warp_event 10, 23, BOARDWALK_GAME_CORNER, 1
	warp_event 11, 23, BOARDWALK_GAME_CORNER, 2

	db 0 ; coord events

	db 3 ; bg events
	bg_event 10, 10, BGEVENT_READ, BoardwalkSign1
	bg_event  8, 24, BGEVENT_READ, BoardwalkSign2
	bg_event 12, 40, BGEVENT_READ, BoardwalkTrainerTips

	db 11 ; object events
	object_event 15, 16, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 1, TrainerFledglingHidalgo, -1
	object_event  9, 32, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 5, TrainerPokemaniacBrent, -1
	object_event  8, 11, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerPokemaniacRon, -1
	object_event  4, 16, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerFisherMarvin, -1
	object_event  7, 23, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerPicnickerTiffany, -1
	object_event  8, 42, SPRITE_YOUNGSTER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 2, TrainerCamperSpencer, -1
	object_event 13, 24, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 1, TrainerInstructorCliff, -1
	object_event  9, 24, SPRITE_POKEFAN_M, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, MoveTutorScript, -1
	object_event 14, 28, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, BoardwalkAmuletCoin, EVENT_BOARDWALK_AMULET_COIN
	object_event  4, 28, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, BoardwalkRinringGuyScript, -1
	object_event  5, 28, SPRITE_GROWLITHE, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, BoardwalkRinringScript, -1
