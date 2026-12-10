	object_const_def
	const VIRIDIANFOREST_BUG_CATCHER1
	const VIRIDIANFOREST_BUG_CATCHER2
	const VIRIDIANFOREST_BUG_CATCHER3
	const VIRIDIANFOREST_BUG_CATCHER4
	const VIRIDIANFOREST_BUG_CATCHER5
	const VIRIDIANFOREST_POKE_BALL1
	const VIRIDIANFOREST_POKE_BALL2

ViridianForest_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerBugCatcherDane:
	trainer BUG_CATCHER, DANE, EVENT_BEAT_BUG_CATCHER_DANE, BugCatcherDaneSeenText, BugCatcherDaneBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BugCatcherDaneAfterBattleText
	waitbutton
	closetext
	end

TrainerBugCatcherDion:
	trainer BUG_CATCHER, DION, EVENT_BEAT_BUG_CATCHER_DION, BugCatcherDionSeenText, BugCatcherDionBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BugCatcherDionAfterBattleText
	waitbutton
	closetext
	end

TrainerBugCatcherStacey:
	trainer BUG_CATCHER, STACEY, EVENT_BEAT_BUG_CATCHER_STACEY, BugCatcherStaceySeenText, BugCatcherStaceyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BugCatcherStaceyAfterBattleText
	waitbutton
	closetext
	end

TrainerBugCatcherEllis:
	trainer BUG_CATCHER, ELLIS, EVENT_BEAT_BUG_CATCHER_ELLIS, BugCatcherEllisSeenText, BugCatcherEllisBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BugCatcherEllisAfterBattleText
	waitbutton
	closetext
	end

TrainerBugCatcherAbner:
	trainer BUG_CATCHER, ABNER, EVENT_BEAT_BUG_CATCHER_ABNER, BugCatcherAbnerSeenText, BugCatcherAbnerBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BugCatcherAbnerAfterBattleText
	waitbutton
	closetext
	end

ViridianForestDireHit:
	itemball DIRE_HIT

ViridianForestMaxPotion:
	itemball MAX_POTION

ViridianForestSign1:
	jumptext ViridianForestSign1Text

ViridianForestSign2:
	jumptext ViridianForestSign2Text

ViridianForestSign3:
	jumptext ViridianForestSign3Text

ViridianForestSign4:
	jumptext ViridianForestSign4Text

ViridianForestSign5:
	jumptext ViridianForestSign5Text

ViridianForestSign6:
	jumptext ViridianForestSign6Text

ViridianForestHiddenMaxEther:
	hiddenitem MAX_ETHER, EVENT_ROUTE_2_HIDDEN_MAX_ETHER

ViridianForestHiddenFullHeal:
	hiddenitem FULL_HEAL, EVENT_ROUTE_2_HIDDEN_FULL_HEAL

ViridianForestHiddenTinyMushroom:
	hiddenitem TINYMUSHROOM, EVENT_VIRIDIAN_FOREST_HIDDEN_TINYMUSHROOM

ViridianForestHiddenBigMushroom:
	hiddenitem BIG_MUSHROOM, EVENT_VIRIDIAN_FOREST_HIDDEN_BIG_MUSHROOM

ViridianForestHiddenLeafStone:
	hiddenitem LEAF_STONE, EVENT_VIRIDIAN_FOREST_HIDDEN_LEAF_STONE

BugCatcherDaneSeenText:
	text "Welcome to"
	line "VIRIDIAN FOREST."
	cont "Enjoy my Bug-type"
	cont "#MON."
	done

BugCatcherDaneBeatenText:
	text "That's wonderful…"
	done

BugCatcherDaneAfterBattleText:
	text "Pretty"
	line "impressive!"

	para "I'm sure you can"
	line "go anywhere with"
	cont "that skill!"
	done

BugCatcherDionSeenText:
	text "Shh! Be quiet!"
	line "The bug #MON"
	cont "will run away!"
	done

BugCatcherDionBeatenText:
	text "Phew…"
	done

BugCatcherDionAfterBattleText:
	text "Bug-type #MON"
	line "make all kinds of"
	cont "sounds."

	para "For bug #MON"
	line "fans, knowing how"
	cont "to distinguish"
	cont "them is key!"
	done

BugCatcherStaceySeenText:
	text "Wow, that's a"
	line "HUGE #MON!"

	para "…What kind of"
	line "trainer?!"
	done

BugCatcherStaceyBeatenText:
	text "I couldn't catch"
	line "it!"
	done

BugCatcherStaceyAfterBattleText:
	text "Has anyone ever"
	line "told you that"
	cont "from behind you"
	cont "look like a"
	cont "VENONAT?"
	done

BugCatcherEllisSeenText:
	text "There's nothing"
	line "more efficient"
	cont "and beautiful"
	cont "than a Bug-type"
	cont "#MON."
	done

BugCatcherEllisBeatenText:
	text "I lost"
	line "beautifully!"
	done

BugCatcherEllisAfterBattleText:
	text "If this is it,"
	line "then I don't mind"
	cont "losing!"
	done

BugCatcherAbnerSeenText:
	text "Many people"
	line "prefer solid bug"
	cont "#MON over"
	cont "squishy bug"
	cont "#MON."
	done

BugCatcherAbnerBeatenText:
	text "Thanks for your"
	line "hard work, my"
	cont "lovely #MON…"
	done

BugCatcherAbnerAfterBattleText:
	text "Doesn't matter"
	line "what kind of"
	cont "#MON--"

	para "as long as you"
	line "like them, they"
	cont "all look cute."
	done

ViridianForestSign1Text:
	text "Leaving"
	line "VIRIDIAN FOREST."
	cont "PEWTER CITY"
	cont "is ahead."
	done

ViridianForestSign2Text:
	text "TRAINER TIPS"

	para "Hold on to that"
	line "BIG MUSHROOM!"

	para "Some people will"
	line "pay lots of"
	cont "money for"
	cont "useless items!"
	done

ViridianForestSign3Text:
	text "TRAINER TIPS"

	para "Grass-type"
	line "#MON ignore"
	cont "any effect from"
	cont "powder and spore"
	cont "moves!"
	done

ViridianForestSign4Text:
	text "For poison, use"
	line "ANTIDOTE! Get it"
	cont "at #MON MARTS!"
	done

ViridianForestSign5Text:
	text "TRAINER TIPS"

	para "Poison-types"
	line "can't be poisoned"
	cont "themselves!"
	done

ViridianForestSign6Text:
	text "TRAINER TIPS"

	para "Weaken #MON"
	line "before attempting"
	cont "capture!"

	para "When healthy,"
	line "they may escape!"
	done

ViridianForest_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  5, VIRIDIAN_FOREST_PEWTER_GATE, 1
	warp_event 18, 47, VIRIDIAN_FOREST_VIRIDIAN_GATE, 1
	warp_event 19, 47, VIRIDIAN_FOREST_VIRIDIAN_GATE, 2

	def_coord_events

	def_bg_events
	bg_event  4,  7, BGEVENT_READ, ViridianForestSign1
	bg_event  6, 26, BGEVENT_READ, ViridianForestSign2
	bg_event 28, 19, BGEVENT_READ, ViridianForestSign3
	bg_event 18, 34, BGEVENT_READ, ViridianForestSign4
	bg_event 26, 42, BGEVENT_READ, ViridianForestSign5
	bg_event 20, 44, BGEVENT_READ, ViridianForestSign6
	bg_event 32, 44, BGEVENT_ITEM, ViridianForestHiddenMaxEther
	bg_event 18, 43, BGEVENT_ITEM, ViridianForestHiddenFullHeal
	bg_event  4, 43, BGEVENT_ITEM, ViridianForestHiddenTinyMushroom
	bg_event 30,  9, BGEVENT_ITEM, ViridianForestHiddenBigMushroom
	bg_event  3, 14, BGEVENT_ITEM, ViridianForestHiddenLeafStone

	def_object_events
	object_event 29, 42, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 2, TrainerBugCatcherDane, -1
	object_event 33, 35, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 5, TrainerBugCatcherDion, -1
	object_event 32, 21, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 4, TrainerBugCatcherStacey, -1
	object_event 31,  4, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerBugCatcherEllis, -1
	object_event  5, 24, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 4, TrainerBugCatcherAbner, -1
	object_event 14, 31, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, ViridianForestDireHit, EVENT_ROUTE_2_DIRE_HIT
	object_event  3, 33, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, ViridianForestMaxPotion, EVENT_ROUTE_2_MAX_POTION
