	const_def 2 ; object constants
	const MOUNTMOONGIFTSHOP_GRAMPS1 ; morning only
	const MOUNTMOONGIFTSHOP_GRAMPS2 ; day only
	const MOUNTMOONGIFTSHOP_LASS1 ; morning only
	const MOUNTMOONGIFTSHOP_LASS2 ; day only

GetLanguage_MountMoonGiftShop:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

MountMoonGiftShop_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

MountMoonGiftShopClerkScript:
	faceplayer
	opentext
	pokemart MARTTYPE_STANDARD, MART_MT_MOON
	closetext
	end

MountMoonGiftShopLassScript:
	faceplayer
	opentext
	callasm GetLanguage_MountMoonGiftShop
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext MountMoonGiftShopLassText_ENG
	return
.Spanish:
	writetext MountMoonGiftShopLassText_ESP
	return
.Japanese:
	writetext MountMoonGiftShopLassText_JPN
	return
MountMoonGiftShopLassText_ENG:
	text "Cuando el sol se"
	line "pone, CLEFAIRY"
	cont "sale a jugar."
	done
MountMoonGiftShopLassText_ESP:
	text "Cuando el sol se"
	line "pone, CLAVADA"
	cont "sale a jugar."
	done
MountMoonGiftShopLassText_JPN:
	text "Cuando el sol se"
	line "pone, PIPPI"
	cont "sale a jugar."
	done

MountMoonGiftShop_MapEvents:
	db 0, 0 ; filler

	db 2 ; warp events
	warp_event  3,  7, MOUNT_MOON_SQUARE, 3
	warp_event  4,  7, MOUNT_MOON_SQUARE, 3

	db 0 ; coord events

	db 0 ; bg events

	db 4 ; object events
	object_event  4,  3, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, MORN, 0, OBJECTTYPE_SCRIPT, 0, MountMoonGiftShopClerkScript, -1
	object_event  1,  2, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, DAY, 0, OBJECTTYPE_SCRIPT, 0, MountMoonGiftShopClerkScript, -1
	object_event  1,  6, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, MORN, 0, OBJECTTYPE_SCRIPT, 0, MountMoonGiftShopLassScript, -1
	object_event  5,  4, SPRITE_LASS, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, DAY, 0, OBJECTTYPE_SCRIPT, 0, MountMoonGiftShopLassScript, -1
