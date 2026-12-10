	object_const_def
	const SEAFOAM_CAVE_BLUE_SAGE
	const SEAFOAM_CAVE_ARTICUNO

SeafoamCave_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, SeafoamCaveBlueSageCallback

SeafoamCaveBlueSageCallback:
	checkevent EVENT_FOUGHT_ARTICUNO
	iffalse .NoAppear
	checkflag ENGINE_BATTLED_BLUE_SAGE
	iftrue .NoAppear
	readvar VAR_WEEKDAY
	ifequal MONDAY, .Appear
.NoAppear:
	disappear SEAFOAM_CAVE_BLUE_SAGE
	endcallback

.Appear:
	appear SEAFOAM_CAVE_BLUE_SAGE
	endcallback

BlueSageBattle:
	faceplayer
	opentext
	writetext BlueSageSeenText
	waitbutton
	closetext
	winlosstext BlueSageWinText, BlueSageLossText
	loadtrainer BLUE_SAGE, BLUE_SAGE1
	startbattle
	reloadmapafterbattle
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	disappear SEAFOAM_CAVE_BLUE_SAGE
	pause 30
	setflag ENGINE_BATTLED_BLUE_SAGE
	special FadeInFromBlack
	end

ShinyArticuno:
	opentext
	writetext ArticunoCryText
	pause 15
	cry ARTICUNO
	closetext
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	disappear SEAFOAM_CAVE_ARTICUNO
	playsound SFX_FLY
	waitsfx
	setval ARTICUNO
	special InitRoamBird
	pause 15
	special FadeInFromBlack
	opentext
	writetext ArticunoFledText
	closetext
	end

BlueSageSeenText:
	text "..."
	done

BlueSageWinText:
	text "...!"
	done

BlueSageLossText:
	text "..."
	done

ArticunoCryText:
	text "ARTICUNO: Koooo!"
	done

ArticunoFledText:
	text "ARTICUNO flew away"
	line "..."
	done

SeafoamCave_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4,  5, ROUTE_20, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, BlueSageBattle, EVENT_BLUE_SAGE
	object_event  4,  2, SPRITE_ARTICUNO, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ShinyArticuno, EVENT_SHINY_ARTICUNO
