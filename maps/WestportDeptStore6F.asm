	const_def 2 ; object constants
	const GOLDENRODDEPTSTORE6F_SUPER_NERD
	const GOLDENRODDEPTSTORE6F_MON
	const GOLDENRODDEPTSTORE6F_BIRD
GetLanguage_WestportDeptStore6F:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

WestportDeptStore6F_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

GoldenrodVendingMachine:
	opentext
	writetext GoldenrodVendingText
.Start:
	special PlaceMoneyTopRight
	loadmenu .MenuHeader
	verticalmenu
	closewindow
	ifequal 1, .FreshWater
	ifequal 2, .SodaPop
	ifequal 3, .Lemonade
	closetext
	end

.FreshWater:
	checkmoney YOUR_MONEY, 200
	ifequal HAVE_LESS, .NotEnoughMoney
	giveitem FRESH_WATER
	iffalse .NotEnoughSpace
	takemoney YOUR_MONEY, 200
	itemtotext FRESH_WATER, MEM_BUFFER_0
	jump .VendItem

.SodaPop:
	checkmoney YOUR_MONEY, 300
	ifequal HAVE_LESS, .NotEnoughMoney
	giveitem SODA_POP
	iffalse .NotEnoughSpace
	takemoney YOUR_MONEY, 300
	itemtotext SODA_POP, MEM_BUFFER_0
	jump .VendItem

.Lemonade:
	checkmoney YOUR_MONEY, 350
	ifequal HAVE_LESS, .NotEnoughMoney
	giveitem LEMONADE
	iffalse .NotEnoughSpace
	takemoney YOUR_MONEY, 350
	itemtotext LEMONADE, MEM_BUFFER_0
	jump .VendItem

.VendItem:
	pause 10
	playsound SFX_ENTER_DOOR
	writetext GoldenrodClangText
	buttonsound
	itemnotify
	jump .Start

.NotEnoughMoney:
	writetext GoldenrodVendingNoMoneyText
	waitbutton
	jump .Start

.NotEnoughSpace:
	writetext GoldenrodVendingNoSpaceText
	waitbutton
	jump .Start

.MenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 2, SCREEN_WIDTH - 1, TEXTBOX_Y - 1
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR ; flags
	db 4 ; items
	db "AGUA FRESCA  200¥@"
	db "REFRESCO     300¥@"
	db "LIMONADA     350¥@"
	db "SALIR@"


WestportDeptStore6FSuperNerdScript:
	jumptextfaceplayer WestportDeptStore6FSuperNerdText

WestportDeptStore6FDirectory:
	jumptext WestportDeptStore6FDirectoryText

WestportDeptStore6FElevatorButton:
	jumpstd elevatorbutton
	
WestportDeptStore6FMonScript:
	faceplayer
	opentext
	callasm GetLanguage_WestportDeptStore6F
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext WestportDeptStore6FMonText_ENG
	jump .Continue
.Spanish:
	writetext WestportDeptStore6FMonText_ESP
	jump .Continue
.Japanese:
	writetext WestportDeptStore6FMonText_JPN
	jump .Continue
.Continue:
	cry AMPHAROS
	waitbutton
	closetext
	end
	
WestportDeptStore6FBirdScript:
	faceplayer
	opentext
	callasm GetLanguage_WestportDeptStore6F
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
.English:
	writetext WestportDeptStore6FBirdText_ENG
	jump .Done
.Spanish:
	writetext WestportDeptStore6FBirdText_ESP
.Done:
	cry MADAME
	waitbutton
	closetext
	end
	
WestportDeptStore6FMonText_ENG:
	text "AMPHAROS:"
	line "¡Ampha!"
	done
WestportDeptStore6FMonText_ESP:
	text "AMFARIO:"
	line "¡Amfa!"
	done
WestportDeptStore6FMonText_JPN:
	text "DENRYU:"
	line "¡Deen!"
	done
	
WestportDeptStore6FBirdText_ENG:
	text "MADAME:"
	line "¡Daame!"
	done

WestportDeptStore6FBirdText_ESP:
	text "GANSEÑORA:"
	line "¡Ñoora!"
	done

GoldenrodVendingText:
	text "¡Una máquina"
	line "expendedora!"
	done

GoldenrodClangText:
	text "¡Clang! ¡Salió"
	line "una lata de"
	cont "@"
	text_ram wStringBuffer3
	text "!"
	done

GoldenrodVendingNoMoneyText:
	text "¡Uups! No tienes"
	line "bastante dinero."
	done

GoldenrodVendingNoSpaceText:
	text "No hay sitio para"
	line "nada más."
	done



WestportDeptStore6FSuperNerdText:
	text "Estoy fuera de"
	line "servicio."
	para "Me gusta traer a"
	line "mis #MON aquí"
	para "cuando tengo"
	line "tiempo libre."
	para "¡A los #MON les"
	line "encantan las"
	para "bebidas de"
	line "las máquinas"
	cont "expendedoras!"
	done
WestportDeptStore6FDirectoryText:
	text "¡Descansa de las"
	line "compras!"
	para "P5 PLAZA TRANQUILA"
	done

WestportDeptStore6F_MapEvents:
	db 0, 0 ; filler

	db 2 ; warp events
	warp_event 15,  0, WESTPORT_DEPT_STORE_5F, 2
	warp_event  2,  0, WESTPORT_DEPT_STORE_ELEVATOR, 1

	db 0 ; coord events

	db 6 ; bg events
	bg_event 14,  0, BGEVENT_READ, WestportDeptStore6FDirectory
	bg_event  3,  0, BGEVENT_READ, WestportDeptStore6FElevatorButton
	bg_event  8,  1, BGEVENT_UP, GoldenrodVendingMachine
	bg_event  9,  1, BGEVENT_UP, GoldenrodVendingMachine
	bg_event 10,  1, BGEVENT_UP, GoldenrodVendingMachine
	bg_event 11,  1, BGEVENT_UP, GoldenrodVendingMachine

	db 3 ; object events
	object_event  8,  3, SPRITE_OFFICER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 3, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, WestportDeptStore6FSuperNerdScript, -1
	object_event  6,  5, SPRITE_MONSTER, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, WestportDeptStore6FMonScript, -1
	object_event  3,  6, SPRITE_BIRD, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, WestportDeptStore6FBirdScript, -1


