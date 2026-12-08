	const_def 2 ; object constants
	const RUINSOFALPHRESEARCHCENTER_SCIENTIST1
	const RUINSOFALPHRESEARCHCENTER_SCIENTIST2
	const RUINSOFALPHRESEARCHCENTER_SCIENTIST3
GetLanguage_RuinsOfAlphResearchCenter:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

RuinsOfAlphResearchCenter_MapScripts:
	db 2 ; scene scripts
	scene_script .DummyScene0 ; SCENE_RUINSOFALPHRESEARCHCENTER_NOTHING
	scene_script .GetUnownDex ; SCENE_RUINSOFALPHRESEARCHCENTER_GET_UNOWN_DEX

	db 1 ; callbacks
	callback MAPCALLBACK_OBJECTS, .ScientistCallback

.DummyScene0:
	end

.GetUnownDex:
	priorityjump .GetUnownDexScript
	end

.ScientistCallback:
	checkscene
	ifequal SCENE_RUINSOFALPHRESEARCHCENTER_GET_UNOWN_DEX, .ShowScientist
	return

.ShowScientist:
	moveobject RUINSOFALPHRESEARCHCENTER_SCIENTIST3, 2, 4
	appear RUINSOFALPHRESEARCHCENTER_SCIENTIST3
	return

.GetUnownDexScript:
	pause 15
	turnobject RUINSOFALPHRESEARCHCENTER_SCIENTIST3, DOWN
	showemote EMOTE_SHOCK, RUINSOFALPHRESEARCHCENTER_SCIENTIST3, 15
	opentext
	writetext RuinsOfAlphResearchCenterModifiedDexBeforeText
	waitbutton
	closetext
	applymovement RUINSOFALPHRESEARCHCENTER_SCIENTIST3, MovementData_0x5926f
	playsound SFX_BOOT_PC
	pause 60
	playsound SFX_SWITCH_POKEMON
	pause 30
	playsound SFX_TALLY
	pause 30
	playsound SFX_TRANSACTION
	pause 30
	turnobject RUINSOFALPHRESEARCHCENTER_SCIENTIST3, DOWN
	opentext
	writetext RuinsOfAlphResearchCenterModifiedDexText_Part1
	waitbutton
	callasm GetLanguage_RuinsOfAlphResearchCenter
	ifequal GBPRINTER_NORMAL, .Spanish1_53
	ifequal GBPRINTER_DARKER, .Spanish1_53
	ifequal GBPRINTER_DARKEST, .English1_53
.English1_53:
	writetext RuinsOfAlphResearchCenterModifiedDexText_Part2_ENG
	jump .Continue1_53
.Spanish1_53:
	writetext RuinsOfAlphResearchCenterModifiedDexText_Part2_ESP
.Continue1_53:
	waitbutton
	writetext RuinsOfAlphResearchCenterModifiedDexText_Part3
	jump .Continue2

.Continue2:
	waitbutton
	closetext
	applymovement RUINSOFALPHRESEARCHCENTER_SCIENTIST3, MovementData_0x59274
	opentext
	writetext RuinsOfAlphResearchCenterDexUpgradedText
	playsound SFX_ITEM
	waitsfx
	setflag ENGINE_UNOWN_DEX
	callasm GetLanguage_RuinsOfAlphResearchCenter
	ifequal GBPRINTER_NORMAL, .Spanish0_52
	ifequal GBPRINTER_DARKER, .Spanish0_52
	ifequal GBPRINTER_DARKEST, .English0_52
.English0_52:
	writetext RuinsOfAlphResearchCenterScientist3Text_Part1_ENG
	jump .Continue0_52
.Spanish0_52:
	writetext RuinsOfAlphResearchCenterScientist3Text_Part1_ESP
.Continue0_52:
	waitbutton
	writetext RuinsOfAlphResearchCenterScientist3Text_Part2
	jump .Continue

.Continue:
	waitbutton
	closetext
	applymovement RUINSOFALPHRESEARCHCENTER_SCIENTIST3, MovementData_0x59276
	setscene SCENE_RUINSOFALPHRESEARCHCENTER_NOTHING
	end

RuinsOfAlphResearchCenterScientist3Script:
	faceplayer
	opentext
	checkcode VAR_UNOWNCOUNT
	ifequal NUM_UNOWN, .PrinterAvailable
	callasm GetLanguage_RuinsOfAlphResearchCenter
	ifequal GBPRINTER_NORMAL, .Spanish0_51
	ifequal GBPRINTER_DARKER, .Spanish0_51
	ifequal GBPRINTER_DARKEST, .English0_51
.English0_51:
	writetext RuinsOfAlphResearchCenterScientist3Text_Part1_ENG
	jump .Continue0_51
.Spanish0_51:
	writetext RuinsOfAlphResearchCenterScientist3Text_Part1_ESP
.Continue0_51:
	waitbutton
	writetext RuinsOfAlphResearchCenterScientist3Text_Part2
	jump .Continue2

.Continue2:
	waitbutton
	closetext
	end

.PrinterAvailable:
	callasm GetLanguage_RuinsOfAlphResearchCenter
	ifequal GBPRINTER_NORMAL, .Spanish0_50
	ifequal GBPRINTER_DARKER, .Spanish0_50
	ifequal GBPRINTER_DARKEST, .English0_50
.English0_50:
	writetext RuinsOfAlphResearchCenterScientist3_PrinterAvailable_Part1_ENG
	jump .Continue0_50
.Spanish0_50:
	writetext RuinsOfAlphResearchCenterScientist3_PrinterAvailable_Part1_ESP
.Continue0_50:
	waitbutton
	writetext RuinsOfAlphResearchCenterScientist3_PrinterAvailable_Part2
	waitbutton
	callasm GetLanguage_RuinsOfAlphResearchCenter
	ifequal GBPRINTER_NORMAL, .Spanish2_50
	ifequal GBPRINTER_DARKER, .Spanish2_50
	ifequal GBPRINTER_DARKEST, .English2_50
.English2_50:
	writetext RuinsOfAlphResearchCenterScientist3_PrinterAvailable_Part3_ENG
	jump .Continue2_50
.Spanish2_50:
	writetext RuinsOfAlphResearchCenterScientist3_PrinterAvailable_Part3_ESP
.Continue2_50:
	waitbutton
	writetext RuinsOfAlphResearchCenterScientist3_PrinterAvailable_Part4
	jump .Continue

.Continue:
	waitbutton
	closetext
	end

RuinsOfAlphResearchCenterScientist1Script:
	faceplayer
	opentext
	checkcode VAR_UNOWNCOUNT
	ifequal NUM_UNOWN, .GotAllUnown
	checkflag ENGINE_UNOWN_DEX
	iftrue .GotUnownDex
	checkevent EVENT_MADE_UNOWN_APPEAR_IN_RUINS
	iftrue .UnownAppeared
	writetext RuinsOfAlphResearchCenterScientist1Text
	waitbutton
	closetext
	end

.UnownAppeared:
	writetext RuinsOfAlphResearchCenterScientist1Text_UnownAppeared
	waitbutton
	closetext
	end

.GotUnownDex:
	writetext RuinsOfAlphResearchCenterScientist1Text_GotUnownDex
	waitbutton
	closetext
	end

.GotAllUnown:
	checkevent EVENT_GOT_UNOWN_DOLL_FROM_SCIENTIST
	iffalse .GetDoll
	writetext RuinsOfAlphResearchCenterScientist1Text_GotAllUnown
	waitbutton
	closetext
	clearevent EVENT_RUINS_OF_ALPH_OUTSIDE_TOURIST_YOUNGSTERS
	end


.GetDoll
	callasm GetLanguage_RuinsOfAlphResearchCenter
	ifequal GBPRINTER_NORMAL, .Spanish0_49
	ifequal GBPRINTER_DARKER, .Spanish0_49
	ifequal GBPRINTER_DARKEST, .English0_49
.English0_49:
	writetext RuinsOfAlphResearchCenterScientist2Text_GetDoll_Part1_ENG
	jump .Continue0_49
.Spanish0_49:
	writetext RuinsOfAlphResearchCenterScientist2Text_GetDoll_Part1_ESP
.Continue0_49:
	waitbutton
	writetext RuinsOfAlphResearchCenterScientist2Text_GetDoll_Part2
	jump .Continue2

.Continue2:
	waitbutton
	waitsfx
	writetext GotUnownDollText
	playsound SFX_ITEM
	waitsfx
;	waitbutton
	setevent EVENT_GOT_UNOWN_DOLL_FROM_SCIENTIST
	setevent EVENT_DECO_UNOWN_DOLL
	callasm GetLanguage_RuinsOfAlphResearchCenter
	ifequal GBPRINTER_NORMAL, .Spanish0_48
	ifequal GBPRINTER_DARKER, .Spanish0_48
	ifequal GBPRINTER_DARKEST, .English0_48
.English0_48:
	writetext RuinsOfAlphResearchCenterScientist2Text_GetDoll2_Part1_ENG
	jump .Continue0_48
.Spanish0_48:
	writetext RuinsOfAlphResearchCenterScientist2Text_GetDoll2_Part1_ESP
.Continue0_48:
	waitbutton
	writetext RuinsOfAlphResearchCenterScientist2Text_GetDoll2_Part2
	jump .Continue

.Continue:
	waitbutton
	closetext
	end


RuinsOfAlphResearchCenterScientist2Script:
	faceplayer
	opentext
	checkcode VAR_UNOWNCOUNT
	ifequal NUM_UNOWN, .GotAllUnown
	checkevent EVENT_MADE_UNOWN_APPEAR_IN_RUINS
	iftrue .UnownAppeared
	writetext RuinsOfAlphResearchCenterScientist2Text
	waitbutton
	closetext
	end

.UnownAppeared:
	writetext RuinsOfAlphResearchCenterScientist2Text_UnownAppeared
	waitbutton
	closetext
	end

.GotAllUnown:
	writetext RuinsOfAlphResearchCenterScientist2Text_GotAllUnown
	waitbutton
	closetext
	end

RuinsOfAlphResearchCenterComputer:
	opentext
	checkevent EVENT_RUINS_OF_ALPH_RESEARCH_CENTER_SCIENTIST
	iftrue .SkipChecking
	checkcode VAR_UNOWNCOUNT
	ifequal NUM_UNOWN, .GotAllUnown
.SkipChecking:
	writetext RuinsOfAlphResearchCenterComputerText
	waitbutton
	closetext
	end

.GotAllUnown:
	callasm GetLanguage_RuinsOfAlphResearchCenter
	ifequal GBPRINTER_NORMAL, .Spanish0_47
	ifequal GBPRINTER_DARKER, .Spanish0_47
	ifequal GBPRINTER_DARKEST, .English0_47
.English0_47:
	writetext RuinsOfAlphResearchCenterComputerText_GotAllUnown_Part1_ENG
	jump .Continue0_47
.Spanish0_47:
	writetext RuinsOfAlphResearchCenterComputerText_GotAllUnown_Part1_ESP
.Continue0_47:
	waitbutton
	writetext RuinsOfAlphResearchCenterComputerText_GotAllUnown_Part2
	jump .Continue

.Continue:
	waitbutton
	closetext
	end

RuinsOfAlphResearchCenterPrinter:
	opentext
	checkevent EVENT_RUINS_OF_ALPH_RESEARCH_CENTER_SCIENTIST
	iftrue .SkipChecking
	checkcode VAR_UNOWNCOUNT
	ifequal NUM_UNOWN, .PrinterAvailable
.SkipChecking:
	writetext RuinsOfAlphResearchCenterPrinterText_DoesntWork
	waitbutton
	closetext
	end

.PrinterAvailable:
	callasm GetLanguage_RuinsOfAlphResearchCenter
	ifequal GBPRINTER_NORMAL, .Spanish0_46
	ifequal GBPRINTER_DARKER, .Spanish0_46
	ifequal GBPRINTER_DARKEST, .English0_46
.English0_46:
	writetext RuinsOfAlphResearchCenterUnownPrinterText_ENG
	jump .Continue0_46
.Spanish0_46:
	writetext RuinsOfAlphResearchCenterUnownPrinterText_ESP
.Continue0_46:
	jump .Continue

.Continue:
	waitbutton
	special UnownPrinter
	closetext
	end

RuinsOfAlphResearchCenterPhoto:
; unreferenced
	jumptext RuinsOfAlphResearchCenterProfSilktreePhotoText

RuinsOfAlphResearchCenterBookshelf:
RuinsOfAlphResearchCenterBookshelf2:
RuinsOfAlphResearchCenterBookshelf3:
	jumptext RuinsOfAlphResearchCenterAcademicBooksText
	
RuinsOfAlphResearchCenterComputer2:
	jumptext RuinsOfAlphResearchCenterComputer2Text

MovementData_0x5926f:
	step DOWN
	step DOWN
	step UP
	step UP
	turn_head UP
	step_end

MovementData_0x59274:
	step DOWN
	step DOWN
	step_end

MovementData_0x59276:
	step UP
	step UP
	step_end
	
RuinsOfAlphResearchCenterComputer2Text:
	text "Es un ordenador"
	line "que muestra imáge-"
	cont "nes de extraños"
	cont "jeroglíficos."
	done
	
RuinsOfAlphResearchCenterModifiedDexBeforeText:
	text "¡Ah! ¡Aquí estás!"
	para "Muy bien, déjame"
	line "ver tu #DEX"
	cont "un momento."
	done

RuinsOfAlphResearchCenterModifiedDexText_Part1:
	text "¡Ya está!"
	para "He modificado tu"
	line "#DEX."
	para "Añadí una #DEX"
	line "opcional para"
	done

RuinsOfAlphResearchCenterModifiedDexText_Part2_ENG:
	text "guardar los datos"
	line "de UNOWN."
	done

RuinsOfAlphResearchCenterModifiedDexText_Part2_ESP:
	text "guardar los datos"
	line "de INOTO."
	done

RuinsOfAlphResearchCenterModifiedDexText_Part3:
	text "Los registra en el"
	line "orden en que son"
	cont "atrapados."
	done


RuinsOfAlphResearchCenterDexUpgradedText:
	text "Mejorada #DEX"
	line "de <PLAYER>."
	done

RuinsOfAlphResearchCenterScientist3Text_Part1_ENG:
	text "Todos los UNOWN"
	line "que atrapes serán"
	cont "registrados aquí."
	done

RuinsOfAlphResearchCenterScientist3Text_Part1_ESP:
	text "Todos los INOTO"
	line "que atrapes serán"
	cont "registrados aquí."
	done

RuinsOfAlphResearchCenterScientist3Text_Part2:
	text "A ver cuántos"
	line "tipos existen."
	done


RuinsOfAlphResearchCenterScientist3_PrinterAvailable_Part1_ENG:
	text "¿Atrapaste a todos"
	line "los UNOWN?"
	done

RuinsOfAlphResearchCenterScientist3_PrinterAvailable_Part1_ESP:
	text "¿Atrapaste a todos"
	line "los INOTO?"
	done

RuinsOfAlphResearchCenterScientist3_PrinterAvailable_Part2:
	text "¡Es un gran logro!"
	done

RuinsOfAlphResearchCenterScientist3_PrinterAvailable_Part3_ENG:
	text "He ajustado la"
	line "impresora para"
	cont "UNOWN."
	done

RuinsOfAlphResearchCenterScientist3_PrinterAvailable_Part3_ESP:
	text "He ajustado la"
	line "impresora para"
	cont "INOTO."
	done

RuinsOfAlphResearchCenterScientist3_PrinterAvailable_Part4:
	text "Puedes usarla"
	line "cuando quieras."
	done


RuinsOfAlphResearchCenterScientist1Text:
	text "Las RUINAS datan"
	line "de hace unos"
	cont "1500 años."
	para "Pero ignoramos"
	line "por qué o por"
	para "quién fueron"
	line "construidas."
	done

RuinsOfAlphResearchCenterScientist1Text_GotUnownDex:
	text "¿Cuántos tipos de"
	line "#MON habrá en"
	cont "las RUINAS?"
	done

RuinsOfAlphResearchCenterScientist1Text_UnownAppeared:
	text "¿Hay #MON"
	line "en las RUINAS?"
	para "¡Qué noticia"
	line "tan increíble!"
	para "Tendremos que"
	line "investigarlo."
	done

RuinsOfAlphResearchCenterScientist1Text_GotAllUnown:
	text "Nuestra investiga-"
	line "ción, con tu"
	para "ayuda, nos está"
	line "reportando infor-"
	cont "mación acerca de"
	cont "las RUINAS."
	para "Las RUINAS parecen"
	line "haber sido cons-"
	cont "truidas como un"
	cont "hábitat para"
	cont "#MON."
	done

RuinsOfAlphResearchCenterScientist2Text:
	text "En las paredes de"
	line "las RUINAS hay"
	para "unos dibujos muy"
	line "raros."
	para "Son la clave para"
	line "resolver el"
	cont "misterio de las"
	cont "RUINAS."
	done

RuinsOfAlphResearchCenterScientist2Text_UnownAppeared:
	text "¿Los #MON"
	line "raros que viste"
	cont "en las RUINAS?"
	para "Son muy parecidos"
	line "a los dibujos de"
	para "esas paredes de"
	line "ahí."
	para "¡Mmm…!"
	para "Debe de significar"
	line "que hay muchos"
	cont "tipos diferentes…"
	done

RuinsOfAlphResearchCenterUnusedText1:
	text "Pensamos que algo"
	line "hizo aparecer en"
	para "las RUINAS esos"
	line "enigmáticos"
	cont "dibujos."
	para "Basamos nuestros"
	line "estudios en ello."
	done

RuinsOfAlphResearchCenterUnusedText2:
	text "De acuerdo con mi"
	line "investigación…"
	para "Esos misteriosos"
	line "dibujos aparecie-"
	cont "ron cuando se"
	cont "construyó el"
	cont "CENTRO #COM."
	para "Debe de ser que"
	line "las ondas de radio"
	para "tienen algún tipo"
	line "de relación…"
	done

RuinsOfAlphResearchCenterScientist2Text_GotAllUnown:
	text "¿Por qué estos"
	line "antiguos dibujos"
	para "aparecen ahora en"
	line "el muro?"
	para "Esto es cada vez"
	line "más misterioso…"
	done

RuinsOfAlphResearchCenterComputerText:
	text "RUINAS ALFA"
	para "10 Años"
	line "de Exploración"
	done

RuinsOfAlphResearchCenterComputerText_GotAllUnown_Part1_ENG:
	text "Nombre de #MON"
	line "misterioso: UNOWN"
	done

RuinsOfAlphResearchCenterComputerText_GotAllUnown_Part1_ESP:
	text "Nombre de #MON"
	line "misterioso: INOTO"
	done

RuinsOfAlphResearchCenterComputerText_GotAllUnown_Part2:
	text "Encontrados un"
	line "total de 26 tipos."
	done


RuinsOfAlphResearchCenterPrinterText_DoesntWork:
	text "Parece que esto"
	line "aún no funciona."
	done

RuinsOfAlphResearchCenterUnownPrinterText_ENG:
	text "Se puede imprimir"
	line "UNOWN."
	done

RuinsOfAlphResearchCenterUnownPrinterText_ESP:
	text "Se puede imprimir"
	line "INOTO."
	done


RuinsOfAlphResearchCenterProfSilktreePhotoText:
	text "Es una foto del"
	line "fundador del"
	para "CENTRO de INVES-"
	line "TIGACIÓN, el"
	cont "PROF. SILKTREE."
	done

RuinsOfAlphResearchCenterAcademicBooksText:
	text "Hay muchos libros"
	line "académicos."
	para "Ruinas Antiguas…"
	line "Los Misterios de"
	cont "los Antiguos…"
	done

GotUnownDollText:
	text "¡<PLAYER> recibió"
	line "PLUMA IRIS!"
	done
	
RuinsOfAlphResearchCenterScientist2Text_GetDoll_Part1_ENG:
	text "¡Uau! ¡Tienes"
	line "todos los tipos de"
	cont "UNOWN!"
	done

RuinsOfAlphResearchCenterScientist2Text_GetDoll_Part1_ESP:
	text "¡Uau! ¡Tienes"
	line "todos los tipos de"
	cont "INOTO!"
	done

RuinsOfAlphResearchCenterScientist2Text_GetDoll_Part2:
	text "¡Aquí tienes un"
	line "pequeño regalo"
	cont "para celebrarlo!"
	done

	
RuinsOfAlphResearchCenterScientist2Text_GetDoll2_Part1_ENG:
	text "Es un MUÑECO UNOWN"
	line "de decoración."
	done

RuinsOfAlphResearchCenterScientist2Text_GetDoll2_Part1_ESP:
	text "Es un MUÑECO INOTO"
	line "de decoración."
	done

RuinsOfAlphResearchCenterScientist2Text_GetDoll2_Part2:
	text "¡Colócalo en tu"
	line "dormitorio!"
	done



RuinsOfAlphResearchCenter_MapEvents:
	db 0, 0 ; filler

	db 2 ; warp events
	warp_event  2,  7, SANSKRIT_TOWN, 3
	warp_event  3,  7, SANSKRIT_TOWN, 3
	
	db 0 ; coord events

	db 6 ; bg events
	bg_event  1,  1, BGEVENT_READ, RuinsOfAlphResearchCenterBookshelf
	bg_event  0,  1, BGEVENT_READ, RuinsOfAlphResearchCenterBookshelf
	bg_event  3,  1, BGEVENT_READ, RuinsOfAlphResearchCenterBookshelf
	bg_event  0,  0, BGEVENT_READ, RuinsOfAlphResearchCenterComputer
	bg_event  6,  1, BGEVENT_READ, RuinsOfAlphResearchCenterPrinter
	bg_event  2,  3, BGEVENT_READ, RuinsOfAlphResearchCenterComputer2

	db 3 ; object events
	object_event  7,  5, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphResearchCenterScientist1Script, -1
	object_event  4,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_WANDER, 2, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphResearchCenterScientist2Script, -1
	object_event  2,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphResearchCenterScientist3Script, EVENT_RUINS_OF_ALPH_RESEARCH_CENTER_SCIENTIST

