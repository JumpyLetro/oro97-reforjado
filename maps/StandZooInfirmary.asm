	const_def 2 ; object constants
	const STANDPOKE_NURSE1
	const STANDPOKE_FAIRY
	const STANDPOKE_NURSE2
GetLanguage_StandZooInfirmary:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

StandZooInfirmary_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks

StandZooInfirmaryNurse1Script:
	faceplayer
	opentext
	callasm GetLanguage_StandZooInfirmary
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext StandZooInfirmaryNurse1Text_ENG
	jump .Done
.Spanish:
	writetext StandZooInfirmaryNurse1Text_ESP
	jump .Done
.Japanese:
	writetext StandZooInfirmaryNurse1Text_JPN
.Done:
	waitbutton
	closetext
	turnobject STANDPOKE_NURSE1, RIGHT
	end
	

StandZooInfirmaryClefairyScript:
	opentext
	callasm GetLanguage_StandZooInfirmary
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext ClefairyWeakText_ENG
	jump .Continue
.Spanish:
	writetext ClefairyWeakText_ESP
	jump .Continue
.Japanese:
	writetext ClefairyWeakText_JPN
	jump .Continue
.Continue:
	writebyte CLEFAIRY
	special PlaySlowCry
	buttonsound
	writetext StandZooInfirmaryItsCryIsWeakText
	waitbutton
	closetext
	end
	
StandZooInfirmaryNurse2Script:
	jumptextfaceplayer StandZooInfirmaryNurse2Text
	
StandZooInfirmaryNurse2Text:
	text "Este es el centro"
	line "médico del ZOO de"
	cont "CIUDAD ENHIESTA."
	para "¡Por suerte, todos"
	line "nuestros #MON"
	cont "están sanos!"
	done
	
	
ClefairyWeakText_ENG:
	text "CLEFAIRY: Fairy…"
	done
ClefairyWeakText_ESP:
	text "CLAVADA: Ada…"
	done
ClefairyWeakText_JPN:
	text "PIPPI: Pii…"
	done
	
StandZooInfirmaryItsCryIsWeakText:
	text "Está débil…"
	done

StandZooInfirmaryNurse1Text_ENG:
	text "Este CLEFAIRY está"
	line "enfermo."
	para "Tenemos a los"
	line "otros #MON del"
	cont "ZOO en la parte de"
	cont "atrás."
	para "Ojalá se sientan"
	line "mejor pronto."
	done

StandZooInfirmaryNurse1Text_ESP:
	text "Esta CLAVADA está"
	line "enferma."
	para "Tenemos a los"
	line "otros #MON del"
	cont "ZOO en la parte de"
	cont "atrás."
	para "Ojalá se sientan"
	line "mejor pronto."
	done

StandZooInfirmaryNurse1Text_JPN:
	text "Este PIPPI está"
	line "enfermo."
	para "Tenemos a los"
	line "otros #MON del"
	cont "ZOO en la parte de"
	cont "atrás."
	para "Ojalá se sientan"
	line "mejor pronto."
	done

StandZooInfirmary_MapEvents:
	db 0, 0 ; filler

	db 2 ; warp events
	warp_event  3,  7, STAND_CITY, 11
	warp_event  4,  7, STAND_CITY, 11

	db 0 ; coord events

	db 0 ; bg events

	db 3 ; object events
	object_event 2,  3, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_RIGHT, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, StandZooInfirmaryNurse1Script, EVENT_CLEARED_RADIO_TOWER
	object_event 3,  3, SPRITE_FAIRY, SPRITEMOVEDATA_STANDING_LEFT, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, StandZooInfirmaryClefairyScript, EVENT_CLEARED_RADIO_TOWER
	object_event 2,  3, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, StandZooInfirmaryNurse2Script, EVENT_STAND_CITY_ZOO_MONS_GONE


