	object_const_def
	const FIERY_CAVE_RED_SAGE
	const FIERY_CAVE_MOLTRES

FieryCave_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, FieryCaveRedSageCallback

FieryCaveRedSageCallback:
	checkevent EVENT_FOUGHT_MOLTRES
	iffalse .NoAppear
	checkflag ENGINE_BATTLED_RED_SAGE
	iftrue .NoAppear
	readvar VAR_WEEKDAY
	ifequal WEDNESDAY, .Appear
.NoAppear:
	disappear FIERY_CAVE_RED_SAGE
	endcallback

.Appear:
	appear FIERY_CAVE_RED_SAGE
	endcallback

RedSageBattle:
	faceplayer
	opentext
	writetext RedSageSeenText
	waitbutton
	closetext
	winlosstext RedSageWinText, RedSageLossText
	loadtrainer RED_SAGE, RED_SAGE1
	startbattle
	reloadmapafterbattle
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	disappear FIERY_CAVE_RED_SAGE
	pause 30
	setflag ENGINE_BATTLED_RED_SAGE
	special FadeInFromBlack
	end

ShinyMoltres:
	opentext
	writetext MoltresCryText
	pause 15
	cry MOLTRES
	closetext
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	disappear FIERY_CAVE_MOLTRES
	playsound SFX_FLY
	waitsfx
	setval MOLTRES
	special InitRoamBird
	pause 15
	special FadeInFromBlack
	opentext
	writetext MoltresFledText
	closetext
	end

RedSageSeenText:
	text "..."
	done

RedSageWinText:
	text "...!"
	done

RedSageLossText:
	text "..."
	done

MoltresCryText:
	text "MOLTRES: Kraaww!"
	done

MoltresFledText:
	text "MOLTRES flew away"
	line "..."
	done

FieryCave_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5,  7, VICTORY_ROAD, 11
	warp_event  4,  7, VICTORY_ROAD, 11

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, RedSageBattle, EVENT_RED_SAGE
	object_event  4,  2, SPRITE_MOLTRES, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ShinyMoltres, EVENT_SHINY_MOLTRES
