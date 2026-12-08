	const_def 2 ; object constants
	const VIRIDIANPOKECENTER1F_NURSE
	const VIRIDIANPOKECENTER1F_COOLTRAINER_M
	const VIRIDIANPOKECENTER1F_COOLTRAINER_F
	const VIRIDIANPOKECENTER1F_BUG_CATCHER
GetLanguage_SilentPokecenter1F:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

SilentPokecenter1F_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

SilentPokecenter1FNurseScript:
	checkevent EVENT_GOT_A_POKEMON_FROM_OAK
	iffalse .NoPokemonScript
	jumpstd pokecenternurse
	
.NoPokemonScript
	opentext
	writetext NoPokemonText
	waitbutton
	closetext
	end

SilentPokecenter1FCooltrainerMScript:
	checkevent EVENT_MET_BILL
	iftrue Script_TimeCapsuleClosed2
	faceplayer
	opentext
	writetext SilentPokecenter1FCooltrainerMText
	waitbutton
	closetext
	end

Script_TimeCapsuleClosed2:
	faceplayer
	opentext
	writetext SilentPokecenter1FCooltrainerMText2
	waitbutton
	closetext
	end

SilentPokecenter1FCooltrainerFScript:
	jumptextfaceplayer SilentPokecenter1FCooltrainerFText

SilentPokecenter1FBugCatcherScript:
	callasm GetLanguage_SilentPokecenter1F
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	jumptextfaceplayer SilentPokecenter1FBugCatcherText_ENG
.Spanish:
	jumptextfaceplayer SilentPokecenter1FBugCatcherText_ESP
.Japanese:
	jumptextfaceplayer SilentPokecenter1FBugCatcherText_JPN
	
ViridianPokecenterMonScript:
	faceplayer
	opentext
	callasm GetLanguage_SilentPokecenter1F
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext ViridianPokecenterMonText_ENG
	jump .Done
.Spanish:
	writetext ViridianPokecenterMonText_ESP
	jump .Done
.Japanese:
	writetext ViridianPokecenterMonText_JPN
.Done:
	cry HOUNDOUR
	waitbutton
	closetext
	end
	
NoPokemonText:
	text "Lo sentimos mucho,"
	line "pero estamos"
	para "realizando tareas"
	line "de mantenimiento y"
	para "no podemos curar"
	line "a tus #MON en"
	cont "este momento."
	para "Ten mucho cuidado"
	line "al salir del"
	cont "pueblo."
	done
	
ViridianPokecenterMonText_ENG:
	text "HOUNDOOM: ¡Hound!"
	done
ViridianPokecenterMonText_ESP:
	text "DIABOLICÁN: ¡Diá!"
	done
ViridianPokecenterMonText_JPN:
	text "HELLGAR: ¡Gaar!"
	done
	
SilentPokecenter1FCooltrainerMText:
	text "¡Es cierto!"
	para "¡La CÁPSULA DEL"
	line "TIEMPO del piso de"
	para "arriba te permite"
	line "intercambiar"
	cont "#MON con el"
	cont "pasado!"
	done

SilentPokecenter1FCooltrainerMText2:
	text "¡He oído que la"
	line "máquina en la que"
	para "están trabajando"
	line "es sorprendente!"
	para "¡Al parecer, per-"
	line "mite intercambiar"
	para "#MON viajando"
	line "en el tiempo!"
	para "¿Será verdad?"
	done

SilentPokecenter1FCooltrainerFText:
	text "Si eres un"
	line "entrenador, puedes"
	para "usar ese PC de"
	line "allí cuando"
	cont "quieras, ¡gratis!"
	para "Muy amable por su"
	line "parte, ¿verdad?"
	done


SilentPokecenter1FBugCatcherText_ENG:
	text "¡Este es HOUNDOOM!"

	para "Es un #MON de"
	line "un tipo totalmente"
	cont "nuevo."
	done

SilentPokecenter1FBugCatcherText_ESP:
	text "¡Este es"
	line "DIABOLICÁN!"

	para "Es un #MON de"
	line "un tipo totalmente"
	cont "nuevo."
	done

SilentPokecenter1FBugCatcherText_JPN:
	text "¡Este es HELLGAR!"

	para "Es un #MON de"
	line "un tipo totalmente"
	cont "nuevo."
	done

SilentPokecenter1F_MapEvents:
	db 0, 0 ; filler

	db 3 ; warp events
	warp_event  5,  7, SILENT_TOWN, 3
	warp_event  6,  7, SILENT_TOWN, 3
	warp_event  0,  7, POKECENTER_2F, 1

	db 0 ; coord events

	db 0 ; bg events

	db 5 ; object events
	object_event  5,  1, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SilentPokecenter1FNurseScript, -1
	object_event  3,  4, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SilentPokecenter1FCooltrainerMScript, -1
	object_event  12, 7, SPRITE_GENTLEMAN, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SilentPokecenter1FCooltrainerFScript, -1
	object_event  9,  1, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, SilentPokecenter1FBugCatcherScript, -1
	object_event  10, 1, SPRITE_GROWLITHE, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ViridianPokecenterMonScript, -1

