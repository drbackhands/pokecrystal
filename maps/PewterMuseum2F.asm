	object_const_def
	const PEWTERMUSEUM2F_GUIDE
	const PEWTERMUSEUM2F_CHILD
	const PEWTERMUSEUM2F_TEACHER
	const PEWTERMUSEUM2F_LASS
	const PEWTERMUSEUM2F_HIKER

PewterMuseum2F_MapScripts:
	def_scene_scripts

	def_callbacks

PewterMuseum2FMeteorite:
	jumptext .Text

.Text:
	text "Meteorite that"
	line "fell on MT.MOON."
	cont "(MOON STONE)"
	done

PewterMuseum2FShuttle:
	jumptext .Text

.Text:
	text "SPACE SHUTTLE"
	line "A scale model."

	para "There's a tiny"
	line "astronaut waving"
	cont "from the window!"
	done

PewterMuseum2FGuide:
	jumptextfaceplayer .Text

.Text:
	text "Meteorites struck"
	line "MT.MOON near"
	cont "PEWTER CITY."

	para "We have one on"
	line "display."

	para "It seems to emit"
	line "strange energy…"
	done

PewterMuseum2FChild:
	jumptextfaceplayer .Text

.Text:
	text "Want to see my"
	line "MOON STONE?"

	para "No? Too bad!"
	done

PewterMuseum2FTeacher:
	jumptextfaceplayer .Text

.Text:
	text "July 20, 1969!"

	para "The 1st lunar"
	line "landing!"

	para "I bought a color"
	line "TV just so I"

	para "could watch it"
	line "happen!"
	done

PewterMuseum2FLass:
	jumptextfaceplayer .Text

.Text:
	text "#MON revived"
	line "from fossils are"

	para "all part ROCK-"
	line "type."

	para "Were they always"
	line "that way?"
	done

PewterMuseum2FHiker:
	jumptextfaceplayer .Text

.Text:
	text "The space shuttle"
	line "used to fly high"

	para "above the earth,"
	line "defying gravity!"
	done

PewterMuseum2FJournal:
	jumptext .Text

.Text:
	text "#MON JOURNAL"

	para "Special Feature:"
	line "Rising Stars!"
	done

PewterMuseum2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  7,  7, PEWTER_MUSEUM_1F, 5

	def_coord_events

	def_bg_events
	bg_event  3,  6, BGEVENT_READ, PewterMuseum2FMeteorite
	bg_event 11,  2, BGEVENT_READ, PewterMuseum2FShuttle
	bg_event  0,  1, BGEVENT_READ, PewterMuseum2FJournal
	bg_event  1,  1, BGEVENT_READ, PewterMuseum2FJournal
	bg_event  4,  1, BGEVENT_READ, PewterMuseum2FJournal
	bg_event  5,  1, BGEVENT_READ, PewterMuseum2FJournal

	def_object_events
	object_event  7,  5, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PewterMuseum2FGuide, -1
	object_event  1,  7, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, PewterMuseum2FChild, -1
	object_event  2,  7, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, PewterMuseum2FTeacher, -1
	object_event  2,  1, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, PewterMuseum2FLass, -1
	object_event 12,  5, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PewterMuseum2FHiker, -1
