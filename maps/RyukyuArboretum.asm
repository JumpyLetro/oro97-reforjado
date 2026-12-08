	const_def 2 ; object constants
	const SAFFRON_MAGNET_TRAIN_STATION_BULBASAUR_LADY
	const SAFFRON_MAGNET_TRAIN_STATION_ODDISH
	const SAFFRON_MAGNET_TRAIN_STATION_BULBASAUR
	const SAFFRON_MAGNET_TRAIN_STATION_PARAS
	const SAFFRON_MAGNET_TRAIN_STATION_YOUNGSTER
GetLanguage_RyukyuArboretum:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

RyukyuArboretum_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks


SaffronMagnetTrainSpeechHouseCooltrainer:
	faceplayer
	opentext
	checkevent EVENT_EXPLODING_TRAP_14
	iftrue .AlreadyGotBulbasaur
	writetext ILoveBulbasaurText_Start
	waitbutton
	callasm GetLanguage_RyukyuArboretum
	ifequal GBPRINTER_NORMAL, .Spanish2
	ifequal GBPRINTER_DARKER, .Spanish2
	ifequal GBPRINTER_DARKEST, .Japanese2
.English2:
	writetext ILoveBulbasaurText_ENG
	jump .Continued_57
.Spanish2:
	writetext ILoveBulbasaurText_ESP
	jump .Continued_57
.Japanese2:
	writetext ILoveBulbasaurText_JPN
.Continued_57:
	waitbutton
	writetext ILoveBulbasaurText_End
	jump .Continue2

.Continue2:
	yesorno
	iffalse .DontTakeBulbasaur
	checkcode VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, .PartyFullBulbasaur
	callasm GetLanguage_RyukyuArboretum
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext UnknownText_0x7e355ab_ENG
	jump .Continue
.Spanish:
	writetext UnknownText_0x7e355ab_ESP
	jump .Continue
.Japanese:
	writetext UnknownText_0x7e355ab_JPN
	jump .Continue

.Continue:
	playsound SFX_CAUGHT_MON
	waitsfx
	givepoke BULBASAUR, 5
	writetext GiveBulbasaurText
	waitbutton
	closetext
	disappear SAFFRON_MAGNET_TRAIN_STATION_BULBASAUR
	setevent EVENT_EXPLODING_TRAP_14
	end
	
.AlreadyGotBulbasaur
	writetext AlreadyGotBulbasaurText
	waitbutton
	closetext
	end
	
.DontTakeBulbasaur
	writetext NoBulbasaurText
	waitbutton
	closetext
	end
	
.PartyFullBulbasaur
	writetext PartyFullBulbasaurText
	waitbutton
	closetext
	end
	
SaffronMagnetTrainOddishScript:
	faceplayer
	opentext
	callasm GetLanguage_RyukyuArboretum
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext SaffronMagnetTrainOddishText_ENG
	jump .Continue
.Spanish:
	writetext SaffronMagnetTrainOddishText_ESP
	jump .Continue
.Japanese:
	writetext SaffronMagnetTrainOddishText_JPN
	jump .Continue

.Continue:
	cry ODDISH
	waitbutton
	closetext
	end
	
SaffronMagnetTrainBulbasaurScript:
	faceplayer
	opentext
	callasm GetLanguage_RyukyuArboretum
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext SaffronMagnetTrainBulbasaurText_ENG
	jump .Continue
.Spanish:
	writetext SaffronMagnetTrainBulbasaurText_ESP
	jump .Continue
.Japanese:
	writetext SaffronMagnetTrainBulbasaurText_JPN
	jump .Continue
.Continue:
	cry BULBASAUR
	waitbutton
	closetext
	end
	
SaffronMagnetTrainParasScript:
	faceplayer
	opentext
	writetext SaffronMagnetTrainParasText
	cry PARAS
	waitbutton
	closetext
	end
	
SaffronMagnetTrainSpeechHouseYoungsterScript:
	jumptextfaceplayer SaffronMagnetTrainSpeechHouseYoungsterText
	
SaffronMagnetTrainSpeechHouseYoungsterText:
	text "¡Este lugar es"
	line "genial!"
	para "¡Parece que los"
	line "#MON planta"
	cont "adoran estar aquí!"
	done
	
SaffronMagnetTrainParasText:
	text "PARAS: Paraa…"
	done
	
SaffronMagnetTrainBulbasaurText_ENG:
	text "BULBASAUR: ¡Bulba!"
	done
SaffronMagnetTrainBulbasaurText_ESP:
	text "BULBIZARRO: ¡Bul!"
	done
SaffronMagnetTrainBulbasaurText_JPN:
	text "FUSIGIDANE: ¡Fusi!"
	done
	
SaffronMagnetTrainOddishText_ENG:
	text "ODDISH: ¿Oodd?"
	done

SaffronMagnetTrainOddishText_ESP:
	text "YERBARRARA: ¿Yeer?"
	done

SaffronMagnetTrainOddishText_JPN:
	text "NAZONOKUSA: ¿Nazo?"
	done
	
UnknownText_0x7e355ab_ENG:
	text "<PLAYER> recibió a"
	line "BULBASAUR."
	done

UnknownText_0x7e355ab_ESP:
	text "<PLAYER> recibió a"
	line "BULBIZARRO."
	done

UnknownText_0x7e355ab_JPN:
	text "<PLAYER> recibió a"
	line "FUSIGIDANE."
	done
	
AlreadyGotBulbasaurText:
	text "¡Tengo muchas"
	line "especies arbóreas"
	cont "de todo NIHON!"
	done
	
PartyFullBulbasaurText:
	text "¡Ya llevas muchos"
	line "#MON en tu"
	cont "equipo!"
	done
	
NoBulbasaurText:
	text "Entiendo."
	para "¡Estaré por aquí"
	line "si cambias de"
	cont "idea!"
	done
	

ILoveBulbasaurText_Start:
	text "¡Hola!"
	para "Estoy al cargo de"
	line "este arboreto."
	para "¡Lo que significa"
	line "que cuido árboles!"
	para "Este recinto está"
	line "lleno de ventanas"
	cont "por las que pasa"
	cont "la luz."
	para "¡Y también hay"
	line "muchos #MON"
	cont "planta que cuidan"
	cont "de ellos!"
	para "Aunque yo no puedo"
	line "cuidar de todos"
	cont "ellos."
	done

ILoveBulbasaurText_ENG:
	text "Tengo un BULBASAUR"
	line "que me gustaría"
	cont "dejar en mejores"
	cont "manos."
	done

ILoveBulbasaurText_ESP:
	text "Tengo un"
	line "BULBIZARRO que me"
	cont "gustaría dejar en"
	cont "mejores manos."
	done

ILoveBulbasaurText_JPN:
	text "Tengo un"
	line "FUSIGIDANE que me"
	cont "gustaría dejar en"
	cont "mejores manos."
	done

ILoveBulbasaurText_End:
	text "¿Te gustaría"
	line "llevártelo?"
	done
	
GiveBulbasaurText:
	text "¡No dudo de que lo"
	line "cuidarás muy bien!"
	done


RyukyuArboretum_MapEvents:
	db 0, 0 ; filler

	db 2 ; warp events
	warp_event  8, 17, RYUKYU_CITY, 8
	warp_event  9, 17, RYUKYU_CITY, 9
	
	db 0 ; coord events

	db 0 ; bg events

	db 5 ; object events
	object_event  7,  4, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SaffronMagnetTrainSpeechHouseCooltrainer, -1
	object_event  5, 13, SPRITE_ODDISH, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, SaffronMagnetTrainOddishScript, -1
	object_event 14,  8, SPRITE_BULBASAUR, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, SaffronMagnetTrainBulbasaurScript, EVENT_EXPLODING_TRAP_14
	object_event  6,  7, SPRITE_PARAS, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SaffronMagnetTrainParasScript, -1
	object_event 12, 11, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SaffronMagnetTrainSpeechHouseYoungsterScript, -1

