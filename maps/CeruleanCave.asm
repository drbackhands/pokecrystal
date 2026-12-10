	object_const_def

CeruleanCave_MapScripts:
	def_scene_scripts
	scene_script CeruleanCave1FNoopScene, SCENE_CERULEANCAVE1F_BRIDGE_UNDERFOOT
	scene_script CeruleanCave1FNoopScene, SCENE_CERULEANCAVE1F_BRIDGE_OVERHEAD

	def_callbacks
	callback MAPCALLBACK_TILES, CeruleanCave1FTilesCallback

CeruleanCave1FNoopScene:
	end

CeruleanCave1FTilesCallback:
	checkscene
	iftrue .Underfoot
	changeblock 10, 1, $76
	changeblock 11, 1, $77
	changeblock 10, 2, $7a
	changeblock 11, 2, $7b
	changeblock 10, 3, $59
	changeblock 11, 3, $5b
	endcallback

.Underfoot:
	changeblock 10, 1, $74
	changeblock 11, 1, $75
	changeblock 10, 2, $78
	changeblock 11, 2, $79
	changeblock 10, 3, $55
	changeblock 11, 3, $57
	endcallback

CeruleanCave1FBridgeOverhead:
	changeblock 10, 1, $76
	changeblock 11, 1, $77
	changeblock 10, 2, $7a
	changeblock 11, 2, $7b
	changeblock 10, 3, $59
	changeblock 11, 3, $5b
	setscene SCENE_CERULEANCAVE1F_BRIDGE_UNDERFOOT
	end

CeruleanCave1FBridgeUnderfoot:
	changeblock 10, 1, $74
	changeblock 11, 1, $75
	changeblock 10, 2, $78
	changeblock 11, 2, $79
	changeblock 10, 3, $55
	changeblock 11, 3, $57
	setscene SCENE_CERULEANCAVE1F_BRIDGE_OVERHEAD
	end

CeruleanCave1FBigNugget:
	itemball NUGGET

CeruleanCave1FFullRestore:
	itemball FULL_RESTORE

CeruleanCave1FMaxRevive:
	itemball MAX_REVIVE

CeruleanCave1FHiddenUltraBall:
	hiddenitem ULTRA_BALL, EVENT_CERULEAN_CAVE_1F_HIDDEN_ULTRA_BALL

CeruleanCave1FHiddenPPUp:
	hiddenitem PP_UP, EVENT_CERULEAN_CAVE_1F_HIDDEN_PP_UP

CeruleanCave1FHiddenRareCandy:
	hiddenitem RARE_CANDY, EVENT_CERULEAN_CAVE_1F_HIDDEN_RARE_CANDY

CeruleanCave1FHiddenBerserkGene:
	hiddenitem BERSERK_GENE, EVENT_CERULEAN_CAVE_1F_HIDDEN_BERSERK_GENE

CeruleanCave_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 27, 21, CERULEAN_CITY, 7
	warp_event  9,  5, CERULEAN_CAVE_2F, 1
	warp_event 29,  5, CERULEAN_CAVE_2F, 2
	warp_event  3,  7, CERULEAN_CAVE_2F, 3
	warp_event  2, 10, CERULEAN_CAVE_B1F, 1
	warp_event 25, 11, CERULEAN_CAVE_2F, 4
	warp_event 20, 13, CERULEAN_CAVE_2F, 5
	warp_event  5, 15, CERULEAN_CAVE_2F, 6

	def_coord_events
	coord_event 20,  4, SCENE_CERULEANCAVE1F_BRIDGE_OVERHEAD, CeruleanCave1FBridgeOverhead
	coord_event 20,  5, SCENE_CERULEANCAVE1F_BRIDGE_OVERHEAD, CeruleanCave1FBridgeOverhead
	coord_event 23,  4, SCENE_CERULEANCAVE1F_BRIDGE_OVERHEAD, CeruleanCave1FBridgeOverhead
	coord_event 23,  5, SCENE_CERULEANCAVE1F_BRIDGE_OVERHEAD, CeruleanCave1FBridgeOverhead
	coord_event 21,  7, SCENE_CERULEANCAVE1F_BRIDGE_UNDERFOOT, CeruleanCave1FBridgeUnderfoot
	coord_event 22,  7, SCENE_CERULEANCAVE1F_BRIDGE_UNDERFOOT, CeruleanCave1FBridgeUnderfoot

	def_bg_events
	bg_event 10, 13, BGEVENT_ITEM, CeruleanCave1FHiddenUltraBall
	bg_event  5, 16, BGEVENT_ITEM, CeruleanCave1FHiddenPPUp
	bg_event 16, 15, BGEVENT_ITEM, CeruleanCave1FHiddenRareCandy
	bg_event 25,  2, BGEVENT_ITEM, CeruleanCave1FHiddenBerserkGene

	def_object_events
	object_event  7,  6, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CeruleanCave1FBigNugget, EVENT_CERULEAN_CAVE_1F_NUGGET
	object_event  9, 17, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CeruleanCave1FFullRestore, EVENT_CERULEAN_CAVE_1F_FULL_RESTORE
	object_event 14,  2, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CeruleanCave1FMaxRevive, EVENT_CERULEAN_CAVE_1F_MAX_REVIVE
