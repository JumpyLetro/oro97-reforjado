	const_def 2
	const MRFUJISHOUSE_SUPER_NERD
	const MRFUJISHOUSE_LASS
	const MRFUJISHOUSE_PSYDUCK
	const MRFUJISHOUSE_NIDORINO
	const MRFUJISHOUSE_PIDGEY
	const MRFUJI_HIMSELF

GetLanguage_KantoFujiHouse:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

KantoFujiHouse_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks


MrFujisHouseSuperNerdScript:
	jumptextfaceplayer MrFujisHouseSuperNerdText

MrFujisHouseLassScript:
	jumptextfaceplayer MrFujisHouseLassText

MrFujisPsyduck:
	opentext
	callasm GetLanguage_KantoFujiHouse
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext MrFujisPsyduckText_ENG
	jump .Continue
.Spanish:
	writetext MrFujisPsyduckText_ESP
	jump .Continue
.Japanese:
	writetext MrFujisPsyduckText_JPN
	jump .Continue
.Continue:
	cry PSYDUCK
	waitbutton
	closetext
	end

MrFujisNidorino:
	opentext
	writetext MrFujisNidorinoText
	cry NIDORINO
	waitbutton
	closetext
	end

MrFujisPidgey:
	opentext
	callasm GetLanguage_KantoFujiHouse
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext MrFujisPidgeyText_ENG
	jump .Continue
.Spanish:
	writetext MrFujisPidgeyText_ESP
	jump .Continue
.Japanese:
	writetext MrFujisPidgeyText_JPN
	jump .Continue
.Continue:
	cry PIDGEY
	waitbutton
	closetext
	end


MrFujisHouseSuperNerdText:
	text "Esta es la casa"
	line "del SR. FUJI."

	para "¡Es muy amable!"

	para "Cuida de los"
	line "MON abandona-"
	cont "dos y huérfanos."
	done

MrFujisHouseLassText:
	text "Algunas personas"
	line "son tan crueles"
	para "que abandonan a"
	line "sus #MON."
	para "El abuelo recoge a"
	line "los #MON que"
	para "no tienen hogar y"
	line "los cuida."
	done

MrFujisPsyduckText_ENG:
	text "PSYDUCK: ¿Psyay?"
	done
MrFujisPsyduckText_ESP:
	text "ACUACUAC: ¿Cuacuá?"
	done
MrFujisPsyduckText_JPN:
	text "KODUCK: ¿Koda?"
	done

MrFujisNidorinoText:
	text "NIDORINO: ¡Nido!"
	done

MrFujisPidgeyText_ENG:
	text "PIDGEY: ¡Pijji!"
	done
MrFujisPidgeyText_ESP:
	text "PICHOMINO: ¡Pii!"
	done
MrFujisPidgeyText_JPN:
	text "POPPO: ¡Poo!"
	done

MrFuji:
	checkevent EVENT_GOT_CLEANSE_TAG
	iftrue MrFujiFinal
	checkevent EVENT_BEAT_TOWER_GENGAR
	iftrue MrFujiAfter
	jumptextfaceplayer MrFujiEventText
	
MrFujiAfter:
	faceplayer
	opentext
	callasm GetLanguage_KantoFujiHouse
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext MrFujiAfterText_ENG
	jump .Continue
.Spanish:
	writetext MrFujiAfterText_ESP
	jump .Continue
.Japanese:
	writetext MrFujiAfterText_JPN
	jump .Continue
.Continue:
	waitbutton
	verbosegiveitem CLEANSE_TAG
	iffalse .NoRoom
	setevent EVENT_GOT_CLEANSE_TAG
	writetext FujiCleanseTagText
	waitbutton
.NoRoom:
	closetext
	end
	
MrFujiFinal:
	jumptextfaceplayer FujiFinalText
	
MrFujiEventText:
	text "SR. FUJI: Te doy"
	line "la bienvenida."
	
	para "Mmm… Se nota que"
	line "crias a tus"
	cont "#MON con cariño"
	cont "y amor."
	
	para "Los entrenadores"
	line "#MON más fuer-"
	cont "tes son los de"
	cont "buen corazón y"
	cont "alma noble."
	
	para "Quiero pedirte"
	line "un favor…"
	
	para "Ocurre algo"
	line "inquietante en la"
	cont "TORRE #MON."
	
	para "Confío en que"
	line "lo investigues."
	
	para "Ven a verme cuando"
	line "todo se resuelva."
	done
	
MrFujiAfterText_ENG:
	text "¡Ah! ¿Así que la"
	line "causa de las apa-"
	cont "riciones era un"
	cont "GENGAR irascible?"
	
	para "Puede que no lo"
	line "parezca, pero es"
	cont "un alivio saberlo."
	
	para "La última vez que"
	line "la TORRE #MON"
	cont "sufrió algo así"
	cont "fue cuando el"
	cont "TEAM ROCKET la"
	cont "atacó."
	
	para "Los daños que"
	line "causaron fueron"
	cont "irreparables…"
	
	para "Me alegra saber"
	line "que solo eran las"
	cont "inquietudes de un"
	cont "#MON FANTASMA"
	cont "y no algo peor."
	cont "nada peor."
	
	para "Como prometí,"
	line "acepta este "
	cont "detalle."
	done


MrFujiAfterText_ESP:
	text "¡Ah! ¿Así que la"
	line "causa de las apa-"
	cont "riciones era un"
	cont "ECTOFASMA furioso?"
	
	para "Puede que no lo"
	line "parezca, pero es"
	cont "un alivio saberlo."
	
	para "La última vez que"
	line "la TORRE #MON"
	cont "sufrió algo así"
	cont "fue cuando el"
	cont "TEAM ROCKET la"
	cont "atacó."
	
	para "Los daños que"
	line "causaron fueron"
	cont "irreparables…"
	
	para "Me alegra saber"
	line "que solo eran las"
	cont "inquietudes de un"
	cont "#MON FANTASMA"
	cont "y no algo peor."
	cont "nada peor."
	
	para "Como prometí,"
	line "acepta este "
	cont "detalle."
	done


MrFujiAfterText_JPN:
	text "¡Ah! ¿Así que la"
	line "causa de las apa-"
	cont "riciones era un"
	cont "GANGAR irascible?"
	
	para "Puede que no lo"
	line "parezca, pero es"
	cont "un alivio saberlo."
	
	para "La última vez que"
	line "la TORRE #MON"
	cont "sufrió algo así"
	cont "fue cuando el"
	cont "TEAM ROCKET la"
	cont "atacó."
	
	para "Los daños que"
	line "causaron fueron"
	cont "irreparables…"
	
	para "Me alegra saber"
	line "que solo eran las"
	cont "inquietudes de un"
	cont "#MON FANTASMA"
	cont "y no algo peor."
	cont "nada peor."
	
	para "Como prometí,"
	line "acepta este "
	cont "detalle."
	done

FujiCleanseTagText:
	text "Es un AMULETO,"
	line "mantendrá alejados"
	cont "a los #MON sal-"
	cont "vajes si lo lleva"
	cont "uno de los tuyos."
	done

FujiFinalText:
	text "SR. FUJI: Te ruego"
	line "que sigas tratando"
	cont "a tus #MON"
	cont "con amabilidad."
	
	para "Siempre…"
	done

KantoFujiHouse_MapEvents:
	db 0, 0 ; filler

	db 2 ; warp events
	warp_event 4, 7, KANTO_REGION, 43
	warp_event 5, 7, KANTO_REGION, 43

	db 0 ; coord events

	db 0 ; bg events

	db 6 ; object events
	object_event  7,  3, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, MrFujisHouseSuperNerdScript, -1
	object_event  1,  4, SPRITE_LASS, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MrFujisHouseLassScript, -1
	object_event  7,  4, SPRITE_RHYDON, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MrFujisPsyduck, -1
	object_event  5,  5, SPRITE_GROWLITHE, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, MrFujisNidorino, -1
	object_event  1,  3, SPRITE_MOLTRES, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, MrFujisPidgey, -1
	object_event  4,  2, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, MrFuji, -1
