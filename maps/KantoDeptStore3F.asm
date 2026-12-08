	const_def 2 ; object constants
	const CELADONDEPTSTORE3F_CLERK
	const CELADONDEPTSTORE3F_YOUNGSTER
	const CELADONDEPTSTORE3F_GAMEBOY_KID1
	const CELADONDEPTSTORE3F_GAMEBOY_KID2
	const CELADONDEPTSTORE3F_SUPER_NERD

GetLanguage_KantoDeptStore3F:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

KantoDeptStore3F_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

KantoDeptStore3FClerkScript:
	faceplayer
	opentext
	pokemart MARTTYPE_STANDARD, MART_CELADON_3F
	closetext
	end

KantoDeptStore3FYoungsterScript:
	jumptextfaceplayer KantoDeptStore3FYoungsterText

KantoDeptStore3FGameboyKid1Script:
	faceplayer
	opentext
	writetext KantoDeptStore3FGameboyKid1Text
	waitbutton
	closetext
	turnobject CELADONDEPTSTORE3F_GAMEBOY_KID1, DOWN
	end

KantoDeptStore3FGameboyKid2Script:
	faceplayer
	opentext
	callasm GetLanguage_KantoDeptStore3F
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext KantoDeptStore3FGameboyKid2Text_ENG
	jump .Continue
.Spanish:
	writetext KantoDeptStore3FGameboyKid2Text_ESP
	jump .Continue
.Japanese:
	writetext KantoDeptStore3FGameboyKid2Text_JPN
	jump .Continue
.Continue:
	waitbutton
	closetext
	turnobject CELADONDEPTSTORE3F_GAMEBOY_KID2, DOWN
	end

KantoDeptStore3FSuperNerdScript:
	jumptextfaceplayer KantoDeptStore3FSuperNerdText

KantoDeptStore3FElevatorButton:
	jumpstd elevatorbutton

KantoDeptStore3FDirectory:
	jumptext KantoDeptStore3FDirectoryText

KantoDeptStore3FYoungsterText:
	text "No sé en qué"
	line "#MON debería"
	cont "utilizar esta MT…"
	done

KantoDeptStore3FGameboyKid1Text:
	text "¡Oh, oh! Cambié"
	line "mi #MON sin"
	cont "quitarle la"
	cont "MEJORA."
	done

KantoDeptStore3FGameboyKid2Text_ENG:
	text "¡Sí! ¡Ya tengo"
	line "un PORYGON!"
	para "Se me dan muy mal"
	line "las tragaperras."
	para "¡Jamás ganaría"
	line "bastantes fichas!"
	para "¿Ehh…?"
	para "¡El PORYGON que he"
	line "cambiado se ha"
	cont "convertido en otro"
	cont "#MON!"
	done
KantoDeptStore3FGameboyKid2Text_ESP:
	text "¡Sí! ¡Ya tengo"
	line "un PORÍGONO!"
	para "Se me dan muy mal"
	line "las tragaperras."
	para "¡Jamás ganaría"
	line "bastantes fichas!"
	para "¿Ehh…?"
	para "¡El PORÍGONO que"
	line "he cambiado se ha"
	cont "convertido en otro"
	cont "#MON!"
	done
KantoDeptStore3FGameboyKid2Text_JPN:
	text "¡Sí! ¡Ya tengo"
	line "un PORYGON!"
	para "Se me dan muy mal"
	line "las tragaperras."
	para "¡Jamás ganaría"
	line "bastantes fichas!"
	para "¿Ehh…?"
	para "¡El PORYGON que he"
	line "cambiado se ha"
	cont "convertido en otro"
	cont "#MON!"
	done

KantoDeptStore3FSuperNerdText:
	text "En la TIENDA DE MT"
	line "hay movimientos"
	cont "raros."
	done

KantoDeptStore3FDirectoryText:
	text "P2: TIENDA DE MT"
	para "¡Fortalece a tus"
	line "#MON!"
	done

KantoDeptStore3F_MapEvents:
	db 0, 0 ; filler

	db 3 ; warp events
	warp_event 12,  0, KANTO_DEPT_STORE_2F, 1
	warp_event 15,  0, KANTO_DEPT_STORE_4F, 2
	warp_event  2,  0, KANTO_DEPT_STORE_ELEVATOR, 1

	db 0 ; coord events

	db 2 ; bg events
	bg_event 14,  0, BGEVENT_READ, KantoDeptStore3FDirectory
	bg_event  3,  0, BGEVENT_READ, KantoDeptStore3FElevatorButton

	db 5 ; object events
	object_event  7,  1, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, KantoDeptStore3FClerkScript, -1
	object_event  3,  5, SPRITE_BETA_GIRL, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, KantoDeptStore3FYoungsterScript, -1
	object_event  9,  1, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, KantoDeptStore3FGameboyKid1Script, -1
	object_event 10,  1, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, KantoDeptStore3FGameboyKid2Script, -1
	object_event 13,  4, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, KantoDeptStore3FSuperNerdScript, -1

