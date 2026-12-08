	const_def 2 ; object constants
	const KANTOHOUSE_4_FISHING_GURU
GetLanguage_KantoHouse4:
    ld a, [wGBPrinter]
    ld [wScriptVar], a
    ret

KantoHouse4_MapScripts:
	db 0 ; scene scripts

	db 0 ; callbacks
	
KantoHouse4FishingGuru:
	faceplayer
	opentext
	checkevent EVENT_KANTO_FISHING_GURU_ELIXIR_ON_STANDBY
	iftrue .GetReward
	checkevent EVENT_KANTO_FISHING_GURU_ASKED_FOR_MAGIKARP
	iftrue .AskedForMagikarp
	checkevent EVENT_CLEARED_RADIO_TOWER
	iftrue .ClearedRocketHideout
	checkevent EVENT_KANTO_FISHING_GURU_EXPLAINED_WEIRD_MAGIKARP
	iftrue .ExplainedHistory
	writetext MagikarpLengthRaterText_LakeOfRageHistory
	waitbutton
	closetext
	setevent EVENT_KANTO_FISHING_GURU_EXPLAINED_WEIRD_MAGIKARP
	end

.ExplainedHistory:
	writetext MagikarpLengthRaterText_MenInBlack
	waitbutton
	closetext
	end

.ClearedRocketHideout:
	callasm GetLanguage_KantoHouse4
	ifequal GBPRINTER_LIGHTEST, .English3
	ifequal GBPRINTER_LIGHTER, .English3
	ifequal GBPRINTER_NORMAL, .Spanish3
	ifequal GBPRINTER_DARKER, .Spanish3
	ifequal GBPRINTER_DARKEST, .Japanese3
.English3:
	writetext MagikarpLengthRaterText_WorldsLargestMagikarp_ENG
	jump .Continue3
.Spanish3:
	writetext MagikarpLengthRaterText_WorldsLargestMagikarp_ESP
	jump .Continue3
.Japanese3:
	writetext MagikarpLengthRaterText_WorldsLargestMagikarp_JPN
	jump .Continue3
.Continue3:
	waitbutton
	closetext
	setevent EVENT_KANTO_FISHING_GURU_ASKED_FOR_MAGIKARP
	end

.AskedForMagikarp:
	writebyte MAGIKARP
	special FindPartyMonThatSpecies
	iffalse .ClearedRocketHideout
	callasm GetLanguage_KantoHouse4
	ifequal GBPRINTER_LIGHTEST, .English2
	ifequal GBPRINTER_LIGHTER, .English2
	ifequal GBPRINTER_NORMAL, .Spanish2
	ifequal GBPRINTER_DARKER, .Spanish2
	ifequal GBPRINTER_DARKEST, .Japanese2
.English2:
	writetext MagikarpLengthRaterText_YouHaveAMagikarp_ENG
	jump .Continue2
.Spanish2:
	writetext MagikarpLengthRaterText_YouHaveAMagikarp_ESP
	jump .Continue2
.Japanese2:
	writetext MagikarpLengthRaterText_YouHaveAMagikarp_JPN
	jump .Continue2

.Continue2:
	waitbutton
	special CheckMagikarpLength
	ifequal MAGIKARPLENGTH_NOT_MAGIKARP, .NotMagikarp
	ifequal MAGIKARPLENGTH_REFUSED, .Refused
	ifequal MAGIKARPLENGTH_TOO_SHORT, .TooShort
	jump .GetReward

.GetReward:
	writetext MagikarpLengthRaterText_Memento
	buttonsound
	verbosegiveitem ELIXER
	iffalse .NoRoom
	writetext MagikarpLengthRaterText_Bonus
	waitbutton
	closetext
	clearevent EVENT_KANTO_FISHING_GURU_ELIXIR_ON_STANDBY
	end

.NoRoom:
	closetext
	setevent EVENT_KANTO_FISHING_GURU_ELIXIR_ON_STANDBY
	end

.TooShort:
	writetext MagikarpLengthRaterText_TooShort
	waitbutton
	closetext
	end

.NotMagikarp:
	callasm GetLanguage_KantoHouse4
	ifequal GBPRINTER_LIGHTEST, .English
	ifequal GBPRINTER_LIGHTER, .English
	ifequal GBPRINTER_NORMAL, .Spanish
	ifequal GBPRINTER_DARKER, .Spanish
	ifequal GBPRINTER_DARKEST, .Japanese
.English:
	writetext MagikarpLengthRaterText_NotMagikarp_ENG
	jump .Continue
.Spanish:
	writetext MagikarpLengthRaterText_NotMagikarp_ESP
	jump .Continue
.Japanese:
	writetext MagikarpLengthRaterText_NotMagikarp_JPN
	jump .Continue

.Continue:
	waitbutton
	closetext
	end

.Refused:
	writetext MagikarpLengthRaterText_Refused
	waitbutton
	closetext
	end

MagikarpHouseBookshelf:
	jumpstd difficultbookshelf

MagikarpLengthRaterText_LakeOfRageHistory:  ; wasting a lot of space on unused text tbh
	text "SIN USAR"
	done

MagikarpLengthRaterText_MenInBlack:
	text "Vete de aquí,"
	line "joven."
	done

MagikarpLengthRaterText_WorldsLargestMagikarp_ENG:
	text "Desde que era"
	line "pequeño, he"
	cont "adorado a los"
	cont "MAGIKARP."
	para "Quizá se cumpla mi"
	line "sueño de ver al"
	para "MAGIKARP más"
	line "grande del mundo."
	para "¿Tienes una CAÑA?"
	line "Si tienes una,"
	cont "ayúdame por favor."
	done
MagikarpLengthRaterText_WorldsLargestMagikarp_ESP:
	text "Desde que era"
	line "pequeño, he"
	cont "adorado a las"
	cont "MAGICARPAS."
	para "Quizá se cumpla mi"
	line "sueño de ver a la"
	para "MAGICARPA más"
	line "grande del mundo."
	para "¿Tienes una CAÑA?"
	line "Si tienes una,"
	cont "ayúdame por favor."
	done
MagikarpLengthRaterText_WorldsLargestMagikarp_JPN:
	text "Desde que era"
	line "pequeño, he"
	cont "adorado a los"
	cont "KOIKING."
	para "Quizá se cumpla mi"
	line "sueño de ver al"
	para "KOIKING más"
	line "grande del mundo."
	para "¿Tienes una CAÑA?"
	line "Si tienes una,"
	cont "ayúdame por favor."
	done

MagikarpLengthRaterText_YouHaveAMagikarp_ENG:
	text "¡Ah, tienes un"
	line "MAGIKARP! A ver lo"
	cont "grande que es ese"
	cont "bebé."
	done

MagikarpLengthRaterText_YouHaveAMagikarp_ESP:
	text "¡Ah, tienes una"
	line "MAGICARPA! A ver"
	cont "lo grande que es"
	cont "ese bebé."
	done

MagikarpLengthRaterText_YouHaveAMagikarp_JPN:
	text "¡Ah, tienes un"
	line "KOIKING! A ver lo"
	cont "grande que es ese"
	cont "bebé."
	done

MagikarpLengthRaterText_Memento:
	text "¡Uau! ¡Éste es"
	line "impresionante!"
	para "¡Me quito el"
	line "sombrero ante ti!"
	para "¡Toma esto como"
	line "recuerdo!"
	done

MagikarpLengthRaterText_Bonus:
	text "Lo importante es"
	line "el récord. ¡Piensa"
	para "en él como una"
	line "bonificación!"
	done

MagikarpLengthRaterText_TooShort:
	text "¡Uau! ¡Éste es"
	line "impresionante!"
	para "Ojalá no tuviera"
	line "que decirlo, pero"
	para "he visto uno más"
	line "grande antes."
	done

MagikarpLengthRaterText_NotMagikarp_ENG:
	text "¿Qué? ¡Eso no es"
	line "un MAGIKARP!"
	done

MagikarpLengthRaterText_NotMagikarp_ESP:
	text "¿Qué? ¡Eso no es"
	line "una MAGICARPA!"
	done

MagikarpLengthRaterText_NotMagikarp_JPN:
	text "¿Qué? ¡Eso no es"
	line "un KOIKING!"
	done

MagikarpLengthRaterText_Refused:
	text "¿No tienes ninguno"
	line "bueno que"
	para "enseñarme? Quizá"
	line "la próxima vez."
	done


KantoHouse4_MapEvents:
	db 0, 0 ; filler

	db 2 ; warp events
	warp_event  4,  7, KANTO_REGION, 28
	warp_event  5,  7, KANTO_REGION, 28

	db 0 ; coord events

	db 0 ; bg events

	db 1 ; object events
	object_event  4,  3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, KantoHouse4FishingGuru, -1

