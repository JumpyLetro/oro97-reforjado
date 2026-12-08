	const_def 2 ; object constants
	const GOLDENRODDEPTSTOREROOF_CLERK
	const GOLDENRODDEPTSTOREROOF_POKEFAN_F
	const GOLDENRODDEPTSTOREROOF_FISHER
	const GOLDENRODDEPTSTOREROOF_TWIN
	const GOLDENRODDEPTSTOREROOF_SUPER_NERD
	const GOLDENRODDEPTSTOREROOF_POKEFAN_M
	const GOLDENRODDEPTSTOREROOF_TEACHER
	const GOLDENRODDEPTSTOREROOF_BUG_CATCHER

GetLanguage_WestportDeptStoreRoof:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

WestportDeptStoreRoof_MapScripts:
	db 0 ; scene scripts

	db 2 ; callbacks
	callback MAPCALLBACK_TILES, .CheckSaleChangeBlock
	callback MAPCALLBACK_OBJECTS, .CheckSaleChangeClerk

.CheckSaleChangeBlock:
	checkflag ENGINE_GOLDENROD_DEPT_STORE_SALE_IS_ON
	iftrue .SaleIsOn
	return

.SaleIsOn:
	changeblock 0, 2, $3f ; cardboard boxes
	changeblock 0, 4, $0f ; vendor booth
	return

.CheckSaleChangeClerk:
	checkflag ENGINE_GOLDENROD_DEPT_STORE_SALE_IS_ON
	iftrue .ChangeClerk
	setevent EVENT_GOLDENROD_SALE_OFF
	clearevent EVENT_GOLDENROD_SALE_ON
	return

.ChangeClerk:
	clearevent EVENT_GOLDENROD_SALE_OFF
	setevent EVENT_GOLDENROD_SALE_ON
	return

WestportDeptStoreRoofClerkScript:
	opentext
	pokemart MARTTYPE_ROOFTOP, 0
	closetext
	end

WestportDeptStoreRoofPokefanFScript:
	jumptextfaceplayer WestportDeptStoreRoofPokefanFText

WestportDeptStoreRoofFisherScript:
	faceplayer
	opentext
	writetext WestportDeptStoreRoofFisherText
	waitbutton
	closetext
	turnobject GOLDENRODDEPTSTOREROOF_FISHER, UP
	end

WestportDeptStoreRoofTwinScript:
	jumptextfaceplayer WestportDeptStoreRoofTwinText

WestportDeptStoreRoofSuperNerdScript:
	opentext
	writetext WestportDeptStoreRoofSuperNerdOhWowText
	waitbutton
	closetext
	turnobject GOLDENRODDEPTSTOREROOF_SUPER_NERD, UP
	opentext
	writetext WestportDeptStoreRoofSuperNerdQuitBotheringMeText
	waitbutton
	closetext
	turnobject GOLDENRODDEPTSTOREROOF_SUPER_NERD, RIGHT
	end

WestportDeptStoreRoofPokefanMScript:
	jumptextfaceplayer WestportDeptStoreRoofPokefanMText

WestportDeptStoreRoofTeacherScript:
	jumptextfaceplayer WestportDeptStoreRoofTeacherText

WestportDeptStoreRoofBugCatcherScript:
	jumptextfaceplayer WestportDeptStoreRoofBugCatcherText

Binoculars1:
	jumptext Binoculars1Text

Binoculars2:
	jumptext Binoculars2Text

Binoculars3:
	opentext
	callasm GetLanguage_WestportDeptStoreRoof
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext Binoculars3Text_ENG
	jump .Continue
.Spanish:
	writetext Binoculars3Text_ESP
	jump .Continue
.Japanese:
	writetext Binoculars3Text_JPN
	jump .Continue
.Continue:
	waitbutton
	closetext
	end

PokeDollVendingMachine:
	jumptext PokeDollVendingMachineText

WestportDeptStoreRoofPokefanFText:
	text "Uf, estoy cansada."
	line "A veces vengo a la"

	para "azotea a tomarme"
	line "un respiro."
	done

WestportDeptStoreRoofFisherText:
	text "¿Perdona? ¿Quién"
	line "dijo que un adulto"

	para "no podía meterse"
	line "en esto?"

	para "¡Voy a volver"
	line "todos los días"

	para "para coleccionar"
	line "todos los muñecos!"
	done

WestportDeptStoreRoofTwinText:
	text "Aquí suelen tener"
	line "gangas a menudo."
	done

WestportDeptStoreRoofSuperNerdOhWowText:
	text "¡Oh, uau!"
	done

WestportDeptStoreRoofSuperNerdQuitBotheringMeText:
	text "¿Vas a dejarme"
	line "en paz?"
	done

WestportDeptStoreRoofPokefanMText:
	text "Hay algo que"
	line "quiero realmente,"

	para "pero no tengo el"
	line "dinero suficiente…"

	para "Es posible que"
	line "venda las BAYAS"
	cont "que he recogido…"
	done

WestportDeptStoreRoofTeacherText:
	text "¡Oh, todo está tan"
	line "barato!"

	para "¡Compré tanto que"
	line "mi MOCHILA está"
	cont "abarrotada!"
	done

WestportDeptStoreRoofBugCatcherText:
	text "Mis #MON quedan"
	line "paralizados o"

	para "envenenados cuando"
	line "menos lo esperas…"

	para "Así que vine a"
	line "comprar CURA"
	cont "TOTAL."

	para "Me pregunto si"
	line "aún quedará…"
	done

Binoculars1Text:
	text "Con estos"
	line "binoculares puedo"
	cont "ver muy lejos."

	para "Puede que vea mi"
	line "propia casa."

	para "¿No es ésa del"
	line "tejado verde?"
	done

Binoculars2Text:
	text "¡Eh! ¡Hay unos"
	line "entrenadores"

	para "combatiendo en el"
	line "camino!"

	para "¡Un #MON lanzó"
	line "una ráfaga de"
	cont "hojas!"

	para "¡Me están entrando"
	line "unas ganas de"
	cont "luchar increíbles!"
	done

Binoculars3Text_ENG:
	text "Un PESCADOR atrapó"
	line "un montón de"
	cont "MAGIKARP…"

	para "¡Están SALPICANDO"
	line "todos a la vez!"

	para "¡Mira, están"
	line "salpicándolo todo!"
	done
Binoculars3Text_ESP:
	text "Un PESCADOR atrapó"
	line "un montón de"
	cont "MAGICARPAS…"

	para "¡Están SALPICANDO"
	line "todas a la vez!"

	para "¡Mira, están"
	line "salpicándolo todo!"
	done
Binoculars3Text_JPN:
	text "Un PESCADOR atrapó"
	line "un montón de"
	cont "KOIKING…"

	para "¡Están SALPICANDO"
	line "todos a la vez!"

	para "¡Mira, están"
	line "salpicándolo todo!"
	done

PokeDollVendingMachineText:
	text "¿Una máquina"
	line "expendedora de"
	cont "muñecos #MON?"

	para "Echa dinero y"
	line "mueve la manivela…"

	para "Pero, si está casi"
	line "vacía…"
	done

WestportDeptStoreRoof_MapEvents:
	db 0, 0 ; filler

	db 1 ; warp events
	warp_event 13,  1, WESTPORT_DEPT_STORE_6F, 3

	db 0 ; coord events

	db 4 ; bg events
	bg_event 15,  3, BGEVENT_RIGHT, Binoculars1
	bg_event 15,  5, BGEVENT_RIGHT, Binoculars2
	bg_event 15,  6, BGEVENT_RIGHT, Binoculars3
	bg_event  3,  0, BGEVENT_UP, PokeDollVendingMachine

	db 8 ; object events
	object_event  1,  4, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, WestportDeptStoreRoofClerkScript, EVENT_GOLDENROD_SALE_OFF
	object_event 10,  3, SPRITE_POKEFAN_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, WestportDeptStoreRoofPokefanFScript, -1
	object_event  2,  1, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, WestportDeptStoreRoofFisherScript, -1
	object_event  3,  4, SPRITE_TWIN, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, WestportDeptStoreRoofTwinScript, EVENT_GOLDENROD_SALE_ON
	object_event 14,  6, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, WestportDeptStoreRoofSuperNerdScript, EVENT_GOLDENROD_SALE_ON
	object_event  7,  0, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, WestportDeptStoreRoofPokefanMScript, EVENT_GOLDENROD_SALE_OFF
	object_event  5,  3, SPRITE_TEACHER, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, WestportDeptStoreRoofTeacherScript, EVENT_GOLDENROD_SALE_OFF
	object_event  1,  6, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, WestportDeptStoreRoofBugCatcherScript, EVENT_GOLDENROD_SALE_OFF
