	const_def 2 ; object constants
	const SLOWPOKEB2F_SILVER
	const SLOWPOKEB2F_BLUE
	const SLOWPOKEB2F_OAK
	const SLOWPOKEB2F_ROCKET1
	const SLOWPOKEB2F_ROCKET2
	const SLOWPOKEB2F_ROCKET3
	const SLOWPOKEB2F_GYM_GUY
	const SLOWPOKEB2F_ELDER
GetLanguage_SlowpokeWellB2F:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

SlowpokeWellB2F_MapScripts:
	db 2 ; scene scripts
	scene_script .SceneSlowpoke2Rockets ; SCENE_DEFAULT
	scene_script .SceneSlowpoke2Nothing ; SCENE_SLOWPOKE2_NOTHING

	db 0 ; callbacks
	
.SceneSlowpoke2Rockets
	end
	
.SceneSlowpoke2Nothing
	end

RocketEncounterScript:
	turnobject SLOWPOKEB2F_BLUE, DOWN
	showemote EMOTE_SHOCK, SLOWPOKEB2F_BLUE, 15
	opentext
	writetext BlueProblemText
	waitbutton
	closetext
	applymovement PLAYER, TwoStepsUpMovement
	turnobject SLOWPOKEB2F_BLUE, UP
	applymovement SLOWPOKEB2F_OAK, OakStepUpMovement
	opentext
	callasm GetLanguage_SlowpokeWellB2F
	ifequal GBPRINTER_NORMAL, .Spanish1_66
	ifequal GBPRINTER_DARKER, .Spanish1_66
	ifequal GBPRINTER_DARKEST, .Japanese1_66
.English1_66:
	writetext OakStopThisText_Part1_ENG
	jump .Continue1_66
.Spanish1_66:
	writetext OakStopThisText_Part1_ESP
	jump .Continue1_66
.Japanese1_66:
	writetext OakStopThisText_Part1_JPN
.Continue1_66:
	waitbutton
	writetext OakStopThisText_Part2
	jump .Continue3

.Continue3:
	waitbutton
	closetext
	applymovement SLOWPOKEB2F_OAK, OakStepBackMovement
	showemote EMOTE_SHOCK, SLOWPOKEB2F_ROCKET2, 15
	opentext
	writetext WeDoWhatWeWantText
	waitbutton
	closetext
	showemote EMOTE_SHOCK, SLOWPOKEB2F_SILVER, 15
	opentext
	writetext WeAreAllTrainersText
	waitbutton
	closetext
	showemote EMOTE_SHOCK, SLOWPOKEB2F_ROCKET3, 15
	opentext
	writetext WellSeeText
	waitbutton
	closetext
	applymovement SLOWPOKEB2F_ROCKET1, RocketWalksToBlue
	applymovement SLOWPOKEB2F_ROCKET2, RocketWalksToMe
	applymovement SLOWPOKEB2F_ROCKET3, RocketWalksToSilver
	winlosstext GruntM4SeenText, GruntM4BeatenText
	loadtrainer GRUNTM, GRUNTM_4
	startbattle
	reloadmapafterbattle
	jump .returnfrombattle

.returnfrombattle
	opentext
	writetext RocketsPlan
	waitbutton
	closetext
	special FadeBlackQuickly
	special ReloadSpritesNoPalettes
	disappear SLOWPOKEB2F_ROCKET1
	disappear SLOWPOKEB2F_ROCKET2
	disappear SLOWPOKEB2F_ROCKET3
	pause 15
	special FadeInQuickly
	pause 15
	applymovement SLOWPOKEB2F_OAK, OakSteptoSpeech
	pause 30
	applymovement SLOWPOKEB2F_OAK, OakReadyForSpeech
	opentext
	writetext OakSpeechText_Part1
	waitbutton
	callasm GetLanguage_SlowpokeWellB2F
	ifequal GBPRINTER_NORMAL, .Spanish2_65
	ifequal GBPRINTER_DARKER, .Spanish2_65
	ifequal GBPRINTER_DARKEST, .Japanese2_65
.English2_65:
	writetext OakSpeechText_Part2_ENG
	jump .Continue2_65
.Spanish2_65:
	writetext OakSpeechText_Part2_ESP
	jump .Continue2_65
.Japanese2_65:
	writetext OakSpeechText_Part2_JPN
.Continue2_65:
	waitbutton
	writetext OakSpeechText_Part3
	jump .Continue2

.Continue2:
	waitbutton
	closetext
	applymovement SLOWPOKEB2F_OAK, OakLeavesMovement
	turnobject SLOWPOKEB2F_BLUE, RIGHT
	turnobject PLAYER, LEFT
	turnobject SLOWPOKEB2F_SILVER, LEFT
	opentext
	writetext BlueOutText
	waitbutton
	closetext
	turnobject PLAYER, DOWN
	turnobject SLOWPOKEB2F_SILVER, DOWN
	applymovement SLOWPOKEB2F_BLUE, BlueLeavesMovement
	turnobject SLOWPOKEB2F_SILVER, LEFT
	turnobject PLAYER, RIGHT
	opentext
	writetext SilverOutText
	waitbutton
	closetext
	turnobject PLAYER, DOWN
	applymovement SLOWPOKEB2F_SILVER, SilverLeavesMovement
	disappear SLOWPOKEB2F_BLUE
	disappear SLOWPOKEB2F_OAK
	disappear SLOWPOKEB2F_SILVER
	applymovement SLOWPOKEB2F_ELDER, EldertoPlayerMovement
	turnobject PLAYER, UP
	opentext
	writetext ElderThisSurfText_Part1
	waitbutton
	callasm GetLanguage_SlowpokeWellB2F
	ifequal GBPRINTER_NORMAL, .Spanish2_64
	ifequal GBPRINTER_DARKER, .Spanish2_64
	ifequal GBPRINTER_DARKEST, .Japanese2_64
.English2_64:
	writetext ElderThisSurfText_Part2_ENG
	jump .Continue2_64
.Spanish2_64:
	writetext ElderThisSurfText_Part2_ESP
	jump .Continue2_64
.Japanese2_64:
	writetext ElderThisSurfText_Part2_JPN
.Continue2_64:
	waitbutton
	writetext ElderThisSurfText_Part3
	waitbutton
	callasm GetLanguage_SlowpokeWellB2F
	ifequal GBPRINTER_NORMAL, .Spanish4_64
	ifequal GBPRINTER_DARKER, .Spanish4_64
	ifequal GBPRINTER_DARKEST, .Japanese4_64
.English4_64:
	writetext ElderThisSurfText_Part4_ENG
	jump .Continue4_64
.Spanish4_64:
	writetext ElderThisSurfText_Part4_ESP
	jump .Continue4_64
.Japanese4_64:
	writetext ElderThisSurfText_Part4_JPN
.Continue4_64:
	waitbutton
	writetext ElderThisSurfText_Part5
	jump .Continue

.Continue:
	waitbutton
	verbosegiveitem HM_SURF
	setevent EVENT_GOT_HM03_SURF
	writetext ElderThisSurfText2
	waitbutton
	closetext
	applymovement SLOWPOKEB2F_ELDER, EldertExitMovement
	disappear SLOWPOKEB2F_ELDER
	turnobject PLAYER, DOWN
	setevent EVENT_RIVAL_BURNED_TOWER
	setevent EVENT_TEKNOS_BRIDGE_REPAIRED
	setscene SCENE_SLOWPOKE2_NOTHING
	setmapscene OAKS_LAB_ENTRANCE, SCENE_OAK_ENTRANCE_NOTHING
	clearevent EVENT_EXPLODING_TRAP_21
	clearevent EVENT_BIRDON_AIDE_HIDDEN
	end
	
OakLeavesMovement:
	step LEFT
	step LEFT
	step DOWN
	step DOWN
	step DOWN
	step RIGHT
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end
	
SilverLeavesMovement:
	step DOWN
	step LEFT
	step LEFT
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end
	
BlueLeavesMovement:
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end

OakSteptoSpeech:
	step UP
	step UP
	step_end

OakReadyForSpeech:
	step RIGHT
	step RIGHT
	turn_head DOWN
	step_end

TwoStepsUpMovement:
	step UP
	step RIGHT
	step UP
	step_end

OakStepUpMovement:
	step UP
	step_end
	
OakStepBackMovement:
	fix_facing
	step DOWN
	remove_fixed_facing
	step_end
	
RocketWalksToSilver:
	step DOWN
	step DOWN
	step_end
	
RocketWalksToBlue:
	step DOWN
	step RIGHT
	step DOWN
	step_end
	
RocketWalksToMe:
	step DOWN
	step LEFT
	step DOWN
	step_end
	
OneStepUp:
	step UP
	step_end
	
EldertoPlayerMovement:
	slow_step DOWN
	slow_step DOWN
	slow_step DOWN
	slow_step DOWN
	step_end
	
EldertExitMovement:
	slow_step LEFT
	slow_step DOWN
	slow_step DOWN
	slow_step DOWN
	slow_step DOWN
	slow_step DOWN
	slow_step DOWN
	slow_step DOWN
	step_end

SlowpokeWellB2FGymGuyScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_KINGS_ROCK_IN_SLOWPOKE_WELL
	iftrue .GotKingsRock
	callasm GetLanguage_SlowpokeWellB2F
	ifequal GBPRINTER_NORMAL, .Spanish1_63
	ifequal GBPRINTER_DARKER, .Spanish1_63
	ifequal GBPRINTER_DARKEST, .Japanese1_63
.English1_63:
	writetext SlowpokeWellB2FGymGuyText_Part1_ENG
	jump .Continue1_63
.Spanish1_63:
	writetext SlowpokeWellB2FGymGuyText_Part1_ESP
	jump .Continue1_63
.Japanese1_63:
	writetext SlowpokeWellB2FGymGuyText_Part1_JPN
.Continue1_63:
	waitbutton
	writetext SlowpokeWellB2FGymGuyText_Part2
	waitbutton
	callasm GetLanguage_SlowpokeWellB2F
	ifequal GBPRINTER_NORMAL, .Spanish3_63
	ifequal GBPRINTER_DARKER, .Spanish3_63
	ifequal GBPRINTER_DARKEST, .Japanese3_63
.English3_63:
	writetext SlowpokeWellB2FGymGuyText_Part3_ENG
	jump .Continue3_63
.Spanish3_63:
	writetext SlowpokeWellB2FGymGuyText_Part3_ESP
	jump .Continue3_63
.Japanese3_63:
	writetext SlowpokeWellB2FGymGuyText_Part3_JPN
.Continue3_63:
	waitbutton
	writetext SlowpokeWellB2FGymGuyText_Part4
	jump .Continue2

.Continue2:
	buttonsound
	verbosegiveitem KINGS_ROCK
	iffalse .NoRoom
	setevent EVENT_GOT_KINGS_ROCK_IN_SLOWPOKE_WELL
.NoRoom:
	closetext
	end

.GotKingsRock:
	callasm GetLanguage_SlowpokeWellB2F
	ifequal GBPRINTER_NORMAL, .Spanish1_62
	ifequal GBPRINTER_DARKER, .Spanish1_62
	ifequal GBPRINTER_DARKEST, .Japanese1_62
.English1_62:
	writetext SlowpokeWellB2FGymGuyText_GotKingsRock_Part1_ENG
	jump .Continue1_62
.Spanish1_62:
	writetext SlowpokeWellB2FGymGuyText_GotKingsRock_Part1_ESP
	jump .Continue1_62
.Japanese1_62:
	writetext SlowpokeWellB2FGymGuyText_GotKingsRock_Part1_JPN
.Continue1_62:
	waitbutton
	writetext SlowpokeWellB2FGymGuyText_GotKingsRock_Part2
	jump .Continue

.Continue:
	waitbutton
	closetext
	end

SlowpokeWellB2FGymGuyText_Part1_ENG:
	text "Me gustaría ver"
	line "cómo evolucionan"
	cont "los SLOWPOKE."
	done

SlowpokeWellB2FGymGuyText_Part1_ESP:
	text "Me gustaría ver"
	line "cómo evolucionan"
	cont "los FLEMOSTRUOS."
	done

SlowpokeWellB2FGymGuyText_Part1_JPN:
	text "Me gustaría ver"
	line "cómo evolucionan"
	cont "los YADON."
	done

SlowpokeWellB2FGymGuyText_Part2:
	text "Observándolos he"
	line "hecho un nuevo"
	cont "descubrimiento."
	done

SlowpokeWellB2FGymGuyText_Part3_ENG:
	text "Un SLOWPOKE con"
	line "una ROCA DEL REY"
	para "suele ser mordido"
	line "por un TURBAN."
	done

SlowpokeWellB2FGymGuyText_Part3_ESP:
	text "Un FLEMOSTRUO con"
	line "una ROCA DEL REY"
	para "suele ser mordido"
	line "por un TURBÁN."
	done

SlowpokeWellB2FGymGuyText_Part3_JPN:
	text "Un YADON con"
	line "una ROCA DEL REY"
	para "suele ser mordido"
	line "por un TURBAN."
	done

SlowpokeWellB2FGymGuyText_Part4:
	text "Toma, compartiré"
	line "una ROCA DEL REY"
	cont "contigo."
	done

SlowpokeWellB2FGymGuyText_GotKingsRock_Part1_ENG:
	text "Voy a ser como"
	line "SLOWPOKE."
	done

SlowpokeWellB2FGymGuyText_GotKingsRock_Part1_ESP:
	text "Voy a ser como"
	line "FLEMOSTRUO."
	done

SlowpokeWellB2FGymGuyText_GotKingsRock_Part1_JPN:
	text "Voy a ser como"
	line "YADON."
	done

SlowpokeWellB2FGymGuyText_GotKingsRock_Part2:
	text "Tendré paciencia"
	line "y a ver si"
	cont "evoluciona alguno."
	done
	
OakSpeechText_Part1:
	text "OAK: Bueno…"
	para "El viaje de inves-"
	line "tigación no ha ido"
	cont "como planeamos…"
	para "Pero de todos"
	line "modos…"
	done

OakSpeechText_Part2_ENG:
	text "Hemos rescatado a"
	line "los SLOWPOKE."
	done

OakSpeechText_Part2_ESP:
	text "Hemos rescatado a"
	line "los FLEMOSTRUOS."
	done

OakSpeechText_Part2_JPN:
	text "Hemos rescatado a"
	line "los YADON."
	done

OakSpeechText_Part3:
	text "Ahora pueden vivir"
	line "sin que el TEAM"
	para "ROCKET les corte"
	line "sus COLAS."
	para "Pero que el TEAM"
	line "ROCKET haya"
	cont "regresado…"
	para "Son malas"
	line "noticias."
	para "AZUL, será mejor"
	line "que regresemos al"
	cont "laboratorio a"
	cont "investigar."
	para "¡<PLAYER>, <RIVAL>!"
	line "Vosotros dos"
	para "deberíais seguir"
	line "con vuestro viaje."
	para "Si me necesitáis,"
	line "ya sabéis dónde"
	cont "estoy."
	done
	
BlueOutText:
	text "AZUL: Gracias por"
	line "vuestra ayuda hoy,"
	cont "chicos."

	para "Con suerte, el"
	line "Abuelo y yo descu-"
	cont "briremos qué tra-"
	cont "man estos tipos."
	done
	
SilverOutText:
	text "<RIVAL>: ¡Nos"
	line "vemos, <PLAYER>!"
	para "¡No te quedes muy"
	line "atrás!"
	done

RocketsPlan:
	text "¡Hmmm!"
	
	para "No importa."

	para "¡El TEAM ROCKET ha"
	line "avanzado tanto con"
	para "su plan que no"
	line "significan nada"
	para "pequeños contra-"
	line "tiempos como este!"

	para "¡Pronto comproba-"
	line "rás los frutos de"
	para "nuestro trabajo"
	line "cuando todos los"
	cont "#MON estén bajo"
	para "nuestro control!"

	para "¡Equipo, retirada!"
	done

GruntM4SeenText:
	text "¡Agh! ¿Derrotado"
	line "por un niño?"
	done

GruntM4BeatenText:
	text "¡Ja! ¡Te lo dije!"
	done

WeDoWhatWeWantText:
	text "¡El TEAM ROCKET"
	line "hará lo que"
	cont "quiera!"
	para "¡No puedes"
	line "detenernos!"
	done
	
WeAreAllTrainersText:
	text "<RIVAL>: ¡AZUL,"
	line "<PLAYER> y yo somos"
	cont "entrenadores!"
	para "¡Claro que podemos"
	line "deteneros!"
	para "¡Mis #MON son"
	line "más fuertes que"
	cont "los de los demás!"
	done
	
WellSeeText:
	text "¡Ja!"
	para "¡Ya lo veremos!"
	done

BlueProblemText:
	text "AZUL: ¡<PLAYER>!"
	line "¡Menos mal que"
	para "habéis aparecido"
	line "<RIVAL> y tú!"
	para "¡Tenemos un"
	line "problema!"
	done

OakStopThisText_Part1_ENG:
	text "OAK: ¡Estáis"
	line "haciendo daño a"
	cont "estos inocentes"
	cont "SLOWPOKE!"
	done

OakStopThisText_Part1_ESP:
	text "OAK: ¡Estáis"
	line "haciendo daño a"
	cont "estos inocentes"
	cont "FLEMOSTRUOS!"
	done

OakStopThisText_Part1_JPN:
	text "OAK: ¡Estáis"
	line "haciendo daño a"
	cont "estos inocentes"
	cont "YADON!"
	done

OakStopThisText_Part2:
	text "¡No está bien"
	line "cortar sus COLAS y"
	para "venderlas en"
	line "beneficio propio!"
	done
	
ElderThisSurfText_Part1:
	text "¡Ah!"
	done

ElderThisSurfText_Part2_ENG:
	text "¡Gracias por haber"
	line "salvado a los"
	cont "SLOWPOKE!"
	done

ElderThisSurfText_Part2_ESP:
	text "¡Gracias por haber"
	line "salvado a los"
	cont "FLEMOSTRUOS!"
	done

ElderThisSurfText_Part2_JPN:
	text "¡Gracias por haber"
	line "salvado a los"
	cont "YADON!"
	done

ElderThisSurfText_Part3:
	text "Soy el anciano"
	line "del pueblo."
	done

ElderThisSurfText_Part4_ENG:
	text "Estaba yendo a"
	line "visitar a los"
	cont "SLOWPOKE cuando"
	cont "esos tres matones"
	cont "aparecieron."
	para "¡Empezar a cortar"
	line "las COLAS de los"
	cont "pobres SLOWPOKE!"
	done

ElderThisSurfText_Part4_ESP:
	text "Estaba yendo a"
	line "visitar a los"
	cont "FLEMOSTRUOS cuando"
	cont "esos tres matones"
	cont "aparecieron."
	para "¡Empezar a cortar"
	line "las COLAS de los"
	cont "pobres"
	cont "FLEMOSTRUOS!"
	done

ElderThisSurfText_Part4_JPN:
	text "Estaba yendo a"
	line "visitar a los"
	cont "YADON cuando"
	cont "esos tres matones"
	cont "aparecieron."
	para "¡Empezar a cortar"
	line "las COLAS de los"
	cont "pobres YADON!"
	done

ElderThisSurfText_Part5:
	text "Estaba a punto de"
	line "ir a por ellos,"
	cont "pero me has aho-"
	cont "rrado la molestia."
	para "Debo agradecértelo"
	line "de algún modo…"
	para "Por favor, acepta"
	line "esto, que no te dé"
	cont "vergüenza ahora."
	done
	
ElderThisSurfText2:
	text "Esa MO contiene"
	line "SURF."
	
	para "Permitirá a tus"
	line "#MON navegar"
	cont "cualquier agua."
	
	para "Espero que te sea"
	line "de mucha ayuda."
	
	para "Ahora he de regre-"
	line "sar a mi casa."
	
	para "Hasta más ver."
	done

SlowpokeWellB2F_MapEvents:
	db 0, 0 ; filler

	db 1 ; warp events
	warp_event  8, 15, SLOWPOKE_WELL_B1F, 2

	db 1 ; coord events
	coord_event  9, 10, SCENE_DEFAULT, RocketEncounterScript
	

	db 0 ; bg events

	db 9 ; object events
	object_event 11,  8, SPRITE_SILVER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_BURNED_TOWER
	object_event  9,  8, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_BURNED_TOWER
	object_event  8,  8, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_BURNED_TOWER
	object_event  8,  5, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_BURNED_TOWER
	object_event 12,  5, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_BURNED_TOWER
	object_event 10,  5, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_BURNED_TOWER
	object_event  4,  2, SPRITE_GYM_GUY, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SlowpokeWellB2FGymGuyScript, EVENT_EXPLODING_TRAP_21
	object_event 10,  3, SPRITE_ELDER, SPRITEMOVEDATA_STANDING_DOWN, 1, 1, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_GOT_HM03_SURF
