	const_def 2 ; object constants
	const FOSSIL_LAB_SCIENTIST_1
	const FOSSIL_LAB_SCIENTIST_2
	const FOSSIL_LAB_GENTLEMAN
GetLanguage_KantoFossilLab:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

KantoFossilLab_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

KantoFossilLabFossilScientist:
	faceplayer
	opentext
	checkitem HELIX_FOSSIL
	iftrue .GetOmanyte
	checkitem DOME_FOSSIL
	iftrue .GetKabuto
	checkitem OLD_AMBER 
	iftrue .GetAerodactyl
	writetext FossilScientistIntroText
	waitbutton
	closetext
	end
	
.GetOmanyte
	writetext FossilScientistIntroText
	waitbutton
	writetext YouHaveHelixFossilText
	yesorno
	iftrue .GetOmanyte2
	writetext AnotherTimeFossilText
	waitbutton
	closetext
	end
	
.GetOmanyte2
	writetext TimeToGetAFossilmonText
	waitbutton
	checkcode VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, .PartyFullOmanyte
	closetext
	pause 15
	applymovement FOSSIL_LAB_SCIENTIST_1, ScientistGoesToMachine1
	playsound SFX_POKEBALLS_PLACED_ON_TABLE
	waitsfx
	pause 15
	applymovement FOSSIL_LAB_SCIENTIST_1, ScientistGoesToMachine2
	playsound SFX_BOOT_PC
	waitsfx
	pause 15
	playsound SFX_POTION
	waitsfx
	applymovement FOSSIL_LAB_SCIENTIST_1, ScientistGoesToMachine3
	playsound SFX_POKEBALLS_PLACED_ON_TABLE
	waitsfx
	pause 15
	applymovement FOSSIL_LAB_SCIENTIST_1, ScientistGoesToMachine4
	opentext
	writetext ScientistHereYouGoText
	waitbutton
	callasm GetLanguage_KantoFossilLab
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext PlayerGetsAnOmanyte_ENG
	jump .Continue
.Spanish:
	writetext PlayerGetsAnOmanyte_ESP
	jump .Continue
.Japanese:
	writetext PlayerGetsAnOmanyte_JPN
	jump .Continue
.Continue:
	playsound SFX_CAUGHT_MON
	waitsfx
	givepoke OMANYTE, 15
	takeitem HELIX_FOSSIL
	writetext IfYouHaveAnyOtherFossilsText
	waitbutton
	closetext
	end
	
.PartyFullOmanyte
	writetext NoRoomForFossilmon
	waitbutton
	closetext
	end
	

.GetKabuto
	writetext FossilScientistIntroText
	waitbutton
	writetext YouHaveDomeFossilText
	yesorno
	iftrue .GetKabuto2
	writetext AnotherTimeFossilText
	waitbutton
	closetext
	end
	
.GetKabuto2
	writetext TimeToGetAFossilmonText
	waitbutton
	checkcode VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, .PartyFullKabuto
	closetext
	pause 15
	applymovement FOSSIL_LAB_SCIENTIST_1, ScientistGoesToMachine1
	playsound SFX_POKEBALLS_PLACED_ON_TABLE
	waitsfx
	pause 15
	applymovement FOSSIL_LAB_SCIENTIST_1, ScientistGoesToMachine2
	playsound SFX_BOOT_PC
	waitsfx
	pause 15
	playsound SFX_POTION
	waitsfx
	applymovement FOSSIL_LAB_SCIENTIST_1, ScientistGoesToMachine3
	playsound SFX_POKEBALLS_PLACED_ON_TABLE
	waitsfx
	pause 15
	applymovement FOSSIL_LAB_SCIENTIST_1, ScientistGoesToMachine4
	opentext
	writetext ScientistHereYouGoText
	waitbutton
	writetext PlayerGetsAKabuto
	playsound SFX_CAUGHT_MON
	waitsfx
	givepoke KABUTO, 15
	takeitem DOME_FOSSIL
	writetext IfYouHaveAnyOtherFossilsText
	waitbutton
	closetext
	end
	
.PartyFullKabuto
	writetext NoRoomForFossilmon
	waitbutton
	closetext
	end
	
	
.GetAerodactyl
	writetext FossilScientistIntroText
	waitbutton
	writetext YouHaveOldAmberText
	yesorno
	iftrue .GetAerodactyl2
	writetext AnotherTimeFossilText
	waitbutton
	closetext
	end
	
.GetAerodactyl2
	writetext TimeToGetAFossilmonText
	waitbutton
	checkcode VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, .PartyFullAerodactyl
	closetext
	pause 15
	applymovement FOSSIL_LAB_SCIENTIST_1, ScientistGoesToMachine1
	playsound SFX_POKEBALLS_PLACED_ON_TABLE
	waitsfx
	pause 15
	applymovement FOSSIL_LAB_SCIENTIST_1, ScientistGoesToMachine2
	playsound SFX_BOOT_PC
	waitsfx
	pause 15
	playsound SFX_POTION
	waitsfx
	applymovement FOSSIL_LAB_SCIENTIST_1, ScientistGoesToMachine3
	playsound SFX_POKEBALLS_PLACED_ON_TABLE
	waitsfx
	pause 15
	applymovement FOSSIL_LAB_SCIENTIST_1, ScientistGoesToMachine4
	opentext
	writetext ScientistHereYouGoText
	waitbutton
	callasm GetLanguage_KantoFossilLab
	ifequal GBPRINTER_LIGHTEST, .English2
	ifequal GBPRINTER_LIGHTER, .English2
	ifequal GBPRINTER_NORMAL, .Spanish2
	ifequal GBPRINTER_DARKER, .Spanish2
	ifequal GBPRINTER_DARKEST, .Japanese2
.English2:
	writetext PlayerGetsAnAerodactyl_ENG
	jump .Continue2
.Spanish2:
	writetext PlayerGetsAnAerodactyl_ESP
	jump .Continue2
.Japanese2:
	writetext PlayerGetsAnAerodactyl_JPN
	jump .Continue2
.Continue2:
	playsound SFX_CAUGHT_MON
	waitsfx
	givepoke AERODACTYL, 15
	takeitem OLD_AMBER
	writetext IfYouHaveAnyOtherFossilsText
	waitbutton
	closetext
	end
	
.PartyFullAerodactyl
	writetext NoRoomForFossilmon
	waitbutton
	closetext
	end
	
	
	
KantoFossilLabScientist1Script:
	jumptextfaceplayer KantoFossilLabScientist1Text
	
KantoFossilLabGentlemanScript:
	jumptextfaceplayer KantoFossilLabGentlemanText
	
KantoFossilLabBookshelf:
	jumpstd difficultbookshelf

	
ScientistGoesToMachine1:
	step UP
	step UP
	turn_head LEFT
	step_end
	
ScientistGoesToMachine2:
	step RIGHT
	step DOWN
	step RIGHT
	turn_head UP
	step_end
	
ScientistGoesToMachine3:
	step LEFT
	step UP
	step LEFT
	step_end
	
ScientistGoesToMachine4:
	step DOWN
	step DOWN
	step_end
	
KantoFossilLabGentlemanText:
	text "Este lugar es un"
	line "punto de encuentro"
	para "para los mejores"
	line "investigadores de"
	cont "NIHON."
	done
	
KantoFossilLabScientist1Text:
	text "¿Lo sabías?"
	para "¡Hemos hecho"
	line "grandes avances en"
	para "la tecnología para"
	line "estudiar los"
	cont "#MON fósil!"
	para "¡Ahora podemos"
	line "revivir #MON"
	para "fosilizados en"
	line "apenas unos"
	cont "segundos!"
	done

ScientistHereYouGoText:
	text "¡Ya está!"
	para "¡Aquí tienes!"
	done
	
IfYouHaveAnyOtherFossilsText:
	text "¡Vuelve si llegas"
	line "a conseguir otros"
	cont "fósiles!"
	done
	
NoRoomForFossilmon:
	text "¡Espera! ¡Aún no"
	line "puedo hacerlo!"
	para "¡Tienes que hacer"
	line "un hueco para"
	cont "llevar este"
	cont "#MON!"
	para "¡Vuelve cuando"
	line "tengas un espacio"
	cont "libre en tu"
	cont "equipo!"
	done
	
PlayerGetsAnOmanyte_ENG:
	text "¡<PLAYER> recibió"
	line "a OMANYTE!"
	done
PlayerGetsAnOmanyte_ESP:
	text "¡<PLAYER> recibió"
	line "a OMANITES!"
	done
PlayerGetsAnOmanyte_JPN:
	text "¡<PLAYER> recibió"
	line "a OMNITE!"
	done
	
PlayerGetsAKabuto:
	text "¡<PLAYER> recibió"
	line "a KABUTO!"
	done

PlayerGetsAnAerodactyl_ENG:
	text "¡<PLAYER> recibió"
	line "a AERODACTYL!"
	done
PlayerGetsAnAerodactyl_ESP:
	text "¡<PLAYER> recibió"
	line "a PTERANO!"
	done
PlayerGetsAnAerodactyl_JPN:
	text "¡<PLAYER> recibió"
	line "a PTERA!"
	done

TimeToGetAFossilmonText:
	text "¡Muy bien, déjame"
	line "el fósil y lo"
	cont "reviviré en un"
	cont "instante!"
	done
	
YouHaveHelixFossilText:
	text "Oh, ¿qué es esto?"
	para "¡Tienes un FÓSIL"
	line "HELIX!"
	para "¿Quieres que lo"
	line "convierta en un"
	cont "#MON?"
	done
	
YouHaveDomeFossilText:
	text "Oh, ¿qué es esto?"
	para "¡Tienes un FÓSIL"
	line "DOMO!"
	para "¿Quieres que lo"
	line "convierta en un"
	cont "#MON?"
	done
	
YouHaveOldAmberText:
	text "Oh, ¿qué es esto?"
	para "¡Tienes un ÁMBAR"
	line "VIEJO!"
	para "¿Quieres que lo"
	line "convierta en un"
	cont "#MON?"
	done
	
AnotherTimeFossilText:
	text "¿En serio?"
	para "Bueno, vuelve si"
	line "cambias de"
	cont "opinión."
	done
	
FossilScientistIntroText:
	text "¡Hola! ¡Soy un"
	line "científico"
	para "especializado en"
	line "#MON fósiles!"
	para "¡Si tienes algún"
	line "fósil, dámelo y"
	para "podré revivir a"
	line "esos #MON!"
	done

KantoFossilLab_MapEvents:
	db 0, 0 ; filler

	db 8 ; warp events
	warp_event  2, 15, KANTO_REGION, 29
	warp_event  3, 15, KANTO_REGION, 29
	warp_event 14, 10, KANTO_FOSSIL_LAB, 4
	warp_event  2,  7, KANTO_FOSSIL_LAB, 3
	warp_event  3,  7, KANTO_FOSSIL_LAB, 3
	warp_event 10, 10, KANTO_FOSSIL_LAB, 7
	warp_event 14,  5, KANTO_FOSSIL_LAB, 6
	warp_event 15,  5, KANTO_FOSSIL_LAB, 6

	db 0 ; coord events

	db 8 ; bg events
	bg_event 15,  1, BGEVENT_READ, KantoFossilLabBookshelf
	bg_event 14,  1, BGEVENT_READ, KantoFossilLabBookshelf
	bg_event 13,  1, BGEVENT_READ, KantoFossilLabBookshelf
	bg_event 12,  1, BGEVENT_READ, KantoFossilLabBookshelf
	bg_event  7, 13, BGEVENT_READ, KantoFossilLabBookshelf
	bg_event  6, 13, BGEVENT_READ, KantoFossilLabBookshelf
	bg_event  5, 13, BGEVENT_READ, KantoFossilLabBookshelf
	bg_event  4, 13, BGEVENT_READ, KantoFossilLabBookshelf

	db 3 ; object events
	object_event  2,  3, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, KantoFossilLabFossilScientist, -1
	object_event 13,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, KantoFossilLabScientist1Script, -1
	object_event 16, 14, SPRITE_GENTLEMAN, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, KantoFossilLabGentlemanScript, -1
