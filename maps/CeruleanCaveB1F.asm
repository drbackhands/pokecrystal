	object_const_def
	const CERULEANCAVEB1F_MEWTWO
	const CERULEANCAVEB1F_GRAND_SAGE

CeruleanCaveB1F_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, CeruleanCaveB1FGrandSageCallback

CeruleanCaveB1FGrandSageCallback:
	checkevent EVENT_FOUGHT_MEWTWO
	iffalse .NoAppear
	checkflag ENGINE_BATTLED_GRAND_SAGE
	iftrue .NoAppear
	readvar VAR_WEEKDAY
	ifequal THURSDAY, .Appear
.NoAppear:
	disappear CERULEANCAVEB1F_GRAND_SAGE
	endcallback

.Appear:
	appear CERULEANCAVEB1F_GRAND_SAGE
	endcallback

CeruleanCaveGrandSageBattle:
	faceplayer
	opentext
	writetext GrandSageSeenText
	waitbutton
	closetext
	winlosstext GrandSageWinText, GrandSageLossText
	loadtrainer GRAND_SAGE, GRAND_SAGE1
	startbattle
	reloadmapafterbattle
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	disappear CERULEANCAVEB1F_GRAND_SAGE
	pause 30
	setflag ENGINE_BATTLED_GRAND_SAGE
	special FadeInFromBlack
	end

CeruleanCaveMewtwo:
	opentext
	writetext MewtwoCryText
	pause 15
	cry MEWTWO
	closetext
	loadwildmon MEWTWO, 70
	loadvar VAR_BATTLETYPE, BATTLETYPE_FORCESHINY
	startbattle
	ifequal LOSE, .NotBeaten
	disappear CERULEANCAVEB1F_MEWTWO
	setevent EVENT_FOUGHT_MEWTWO
.NotBeaten:
	reloadmapafterbattle
	special CheckCaughtCelebi
	iftrue .Caught
	opentext
	writetext MewtwoFledText
	closetext
.Caught:
	end

GrandSageSeenText:
	text "..."
	done

GrandSageWinText:
	text "...!"
	done

GrandSageLossText:
	text "..."
	done

MewtwoCryText:
	text "MEWTWO: Myuu!"
	done

MewtwoFledText:
	text "MEWTWO vanished"
	line "..."
	done

CeruleanCaveB1FMaxElixer:
	itemball MAX_ELIXER

CeruleanCaveB1FUltraBall:
	itemball ULTRA_BALL

CeruleanCaveB1FHiddenMaxRevive:
	hiddenitem MAX_REVIVE, EVENT_CERULEAN_CAVE_B1F_HIDDEN_MAX_REVIVE

CeruleanCaveB1FHiddenUltraBall:
	hiddenitem ULTRA_BALL, EVENT_CERULEAN_CAVE_B1F_HIDDEN_ULTRA_BALL

CeruleanCaveB1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5,  7, CERULEAN_CAVE, 5
	warp_event  7, 14, NEW_BARK_TOWN, 3 ; DEBUG: beside Mewtwo

	def_coord_events

	def_bg_events
	bg_event  8,  6, BGEVENT_ITEM, CeruleanCaveB1FHiddenMaxRevive
	bg_event 24, 11, BGEVENT_ITEM, CeruleanCaveB1FHiddenUltraBall

	def_object_events
	object_event  7, 13, SPRITE_MEWTWO, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CeruleanCaveMewtwo, EVENT_SHINY_MEWTWO
	object_event  8, 13, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, CeruleanCaveGrandSageBattle, EVENT_GRAND_SAGE
	object_event 26,  9, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CeruleanCaveB1FMaxElixer, EVENT_CERULEAN_CAVE_B1F_MAX_ELIXER
	object_event 26,  3, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CeruleanCaveB1FUltraBall, EVENT_CERULEAN_CAVE_B1F_ULTRA_BALL
