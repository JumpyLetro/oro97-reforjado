	const_def 2 ; object constants
	const KOBANCLAIRHOUSE_1_CLAIR

GetLanguage_KobanClairsHouse:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

KobanClairsHouse_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

KobanClairsHouseClairScript:
	faceplayer
	checkevent EVENT_GOT_DRATINI
	iftrue .AfterDratiniGift
	checkitem DRAGON_ORB
	iffalse .NoOrbYet
	opentext
	writetext ClairTakeThisDratiniText
	waitbutton
	checkcode VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, .PartyFullClair
	callasm GetLanguage_KobanClairsHouse
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext ClairPlayerReceivedDratiniText_ENG
	jump .Continue
.Spanish:
	writetext ClairPlayerReceivedDratiniText_ESP
	jump .Continue
.Japanese:
	writetext ClairPlayerReceivedDratiniText_JPN
	jump .Continue
.Continue:
	playsound SFX_CAUGHT_MON
	waitsfx
	givepoke DRATINI, 15
	special GiveDratini
	setevent EVENT_GOT_DRATINI
	takeitem DRAGON_ORB
	writetext ClairSymbolicDragonText
	waitbutton
	closetext
	end

.AfterDratiniGift
	checkevent EVENT_BATTLE_AVAILABLE_CLAIR
	iftrue rematchscriptClair
	checkevent EVENT_BEAT_ELITE_FOUR
	iftrue postrematchscriptClair
	opentext
	writetext DragonsAreGreatText
	waitbutton
	closetext
	end

.NoOrbYet
	opentext
	writetext GoGetTheOrbText
	waitbutton
	closetext
	end

.PartyFullClair:
	writetext DragonShrinePartyFullTextClair
	waitbutton
	closetext
	end

rematchscriptClair:
	opentext
	writetext ClairRematchText
	waitbutton
	closetext
	winlosstext ClairRematchWinText, 0
	loadtrainer CLAIR, CLAIR1
	startbattle
	reloadmapafterbattle
	clearevent EVENT_BATTLE_AVAILABLE_CLAIR
	opentext
	writetext ClairAfterRematchText
	waitbutton
	closetext
	end

postrematchscriptClair:
	opentext
	writetext ClairAfterRematchText
	waitbutton
	closetext
	end

ClairRematchText:
	text "Así que conociste"
	line "a mi primo, LANCE."

	para "¡Eso significa"
	line "que has vencido a"
	cont "la LIGA"
	cont "#MON!"

	para "LANCE y yo, ambos"
	line "venimos de una"
	cont "estirpe de grandes"
	cont "entrenadores"
	cont "de tipo dragón."

	para "¡Concédeme el"
	line "honor de mostrarte"
	cont "de lo que soy"
	cont "capaz!"
	done

ClairRematchWinText:
	text "¿He perdido?"

	para "En fin, ¡no"
	line "puedo decir que"
	cont "me sorprenda!"

	para "¡Llevas tu título"
	line "de CAMPEÓN con"
	cont "honor!"
	done

ClairAfterRematchText:
	text "De no ser por mis"
	line "obligaciones aquí"
	cont "en ISLA KOBAN,"
	cont "podría ser una"
	cont "LÍDER de GIMNASIO."

	para "Tal vez lo"
	line "considere si la"
	cont "LIGA alguna vez"
	cont "decide construir"
	cont "uno aquí."

	para "¡La próxima vez"
	line "que veas a LANCE,"
	cont "dale su merecido"
	cont "de mi parte!"
	done

ClairPlayerReceivedDratiniText_ENG:
	text "¡<PLAYER> recibió"
	line "a DRATINI!"
	done
ClairPlayerReceivedDratiniText_ESP:
	text "¡<PLAYER> recibió"
	line "a DRAQUÍN!"
	done
ClairPlayerReceivedDratiniText_JPN:
	text "¡<PLAYER> recibió"
	line "a MINIRYU!"
	done

ClairSymbolicDragonText:
	text "Los #MON dragón"
	line "son difíciles de"
	para "criar, pero su"
	line "majestuosidad y su"
	cont "fuerza los hace"
	cont "dignos."
	para "Confío en que"
	line "criarás este"
	cont "#MON como se"
	cont "merece."
	done

DragonShrinePartyFullTextClair:
	text "¡No tienes sitio"
	line "en tu equipo!"
	done

ClairTakeThisDratiniText:
	text "¡Ah, la"
	line "DRAGOESFERA!"
	para "¡Veo que has"
	line "comprendido el"
	para "poder de los"
	line "#MON dragón!"
	para "¡Me gustaría"
	line "recompensarte con"
	para "un #MON espe-"
	line "cial que merece"
	para "ser criado por un"
	line "entrenador digno!"
	done

GoGetTheOrbText:
	text "Recupera la"
	line "DRAGOESFERA de un"
	para "entrenador en la"
	line "cueva, y tráemela."
	done

DragonsAreGreatText:
	text "Ser un entrenador"
	line "del tipo dragón"
	para "requiere más"
	line "dedicación que"
	cont "otros tipos."
	para "Es un estilo de"
	line "vida."
	done


KobanClairsHouse_MapEvents:
	db 0, 0 ; filler

	db 2 ; warp events
	warp_event  4,  7, KOBAN_ISLAND, 1
	warp_event  5,  7, KOBAN_ISLAND, 1

	db 0 ; coord events

	db 0 ; bg events

	db 1 ; object events
	object_event  7, 4, SPRITE_CLAIR, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, KobanClairsHouseClairScript, EVENT_CLAIRS_HOUSE_HIDE_CLAIR
