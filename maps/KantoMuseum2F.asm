	const_def 2 ; object constants
	const MUSEUM_NPC_6
	const MUSEUM_NPC_7
	const MUSEUM_NPC_8
	const MUSEUM_NPC_9
	const MUSEUM_NPC_10

KantoMuseum2F_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

MuseumYoungster:
	jumptextfaceplayer MuseumYoungsterText
	
MuseumYoungsterText:
	text "Si la PIEDRA LUNAR"
	line "viene del MT. MOON"
	
	para "¿eso implica que"
	line "hay un MT. SOL en"
	cont "algún lado lleno"
	cont "PIEDRAS SOLARES?"
	done
	
MuseumUpstairGramps:
	jumptextfaceplayer MuseumUpstairGrampsText
	
MuseumUpstairGrampsText:
	text "Nunca des por"
	line "sentada tu vida."

	para "¡Puede que algún"
	line "día desentierren"
	cont "tus huesos y te"
	cont "expongan en un"
	cont "museo!"
	done

MuseumUpstairScientist:
	jumptextfaceplayer MuseumUpstairScientistText
	
MuseumUpstairScientistText:
	text "¡Esta es la exhi-"
	line "bición espacial!"
	done
	
MuseumKid:
	jumptextfaceplayer MuseumKidText
	
MuseumKidText:
	text "¡Vamos, hermana!"
	line "Si papá te compró"
	cont "un PIKACHU, ¡yo"
	cont "por lo menos"
	cont "podría tener un"
	cont "PICHU!"
	done


MuseumLass:
	jumptextfaceplayer MuseumLassText
	
MuseumLassText:
	text "Los niños crecen"
	line "tan deprisa…"
	done

Columbia:
	jumptext _Museum2FText6

_Museum2FText6:
	text "TRANSBORDADOR"
	line "ESPACIAL COLUMBIA"
	done

MoonStones:
	jumptext _Museum2FText7

_Museum2FText7:
	text "Meteorito caído"
	line "en el MT. MOON."
	cont "(¿PIEDRA LUNAR?)"
	done

KantoMuseum2F_MapEvents:
	db 0, 0 ; filler

	db 1 ; warp events
	warp_event  7,  7, KANTO_MUSEUM_1F, 5

	db 0 ; coord events

	db 2 ; bg events
	bg_event 11,  2, BGEVENT_READ, Columbia
	bg_event 2,  5, BGEVENT_READ, MoonStones

	db 5 ; object events
	object_event  $1, $7, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MuseumYoungster, -1
	object_event  $0, $5, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MuseumUpstairGramps, -1
	object_event  $7, $5, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MuseumUpstairScientist, -1
	object_event  $b, $5, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MuseumKid, -1
	object_event  $c, $5, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MuseumLass, -1
