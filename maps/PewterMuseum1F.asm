	object_const_def
	const PEWTERMUSEUM1F_RECEPTIONIST
	const PEWTERMUSEUM1F_SCIENTIST
	const PEWTERMUSEUM1F_VISITOR
	const PEWTERMUSEUM1F_SCIENTIST2
	const PEWTERMUSEUM1F_YOUNGSTER

PewterMuseum1F_MapScripts:
	def_scene_scripts

	def_callbacks

PewterMuseum1FReceptionist:
	faceplayer
	opentext
	readvar VAR_FACING
	ifequal DOWN, .Sneak
	ifequal LEFT, .Sneak
	writetext .WelcomeText
	waitbutton
	closetext
	end

.Sneak:
	writetext .SneakText
	waitbutton
	closetext
	end

.WelcomeText:
	text "Welcome! Entry is"
	line "free, thanks to"
	cont "SILPH CO."

	para "The lab in back"
	line "revives fossils."
	done

.SneakText:
	text "No sneaking in"
	line "the back way!"
	done

PewterMuseum1FVisitor:
	jumptextfaceplayer .Text

.Text:
	text "That is one"
	line "magnificent"
	cont "fossil!"
	done

PewterMuseum1FScientist:
	jumptextfaceplayer .Text

.Text:
	text "We are proud of"
	line "three fossils of"

	para "rare, prehistoric"
	line "#MON!"
	done

PewterMuseum1FYoungster:
	jumptextfaceplayer .Text

.Text:
	text "There are two"
	line "fossils of what"

	para "were once #MON."
	line "Wow!"
	done

PewterMuseum1FKabutopsFossil:
	jumptext .Text

.Text:
	text "KABUTOPS Fossil"
	line "(DOME)"

	para "A primitive and"
	line "rare #MON."
	done

PewterMuseum1FOmastarFossil:
	jumptext .Text

.Text:
	text "OMASTAR Fossil"
	line "(HELIX)"

	para "A primitive and"
	line "rare #MON."
	done

PewterMuseum1FAerodactylFossil:
	jumptext .Text

.Text:
	text "AERODACTYL Fossil"

	para "A primitive and"
	line "rare #MON."
	done

PewterMuseum1FBookshelf:
	jumptext .Text

.Text:
	text "Thick books about"
	line "stone tablets…"
	done

AskResurrectFossilScript:
	faceplayer
	opentext
	; A revival goes to the party, never to BILL's PC.
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, .PartyFull
	checkitem HELIX_FOSSIL
	iftrue .HasHelix
	checkitem DOME_FOSSIL
	iftrue .HasDome
	checkitem OLD_AMBER
	iftrue .AskAmber
	writetext .NoFossilsText
	sjump .Done

.HasHelix:
	checkitem DOME_FOSSIL
	iftrue .HasHelixDome
	checkitem OLD_AMBER
	iftrue .ChooseHelixAmber
	getitemname STRING_BUFFER_3, HELIX_FOSSIL
	scall .Ask
	iftrue .ReviveHelix
	sjump .Cancel

.HasDome:
	checkitem OLD_AMBER
	iftrue .ChooseDomeAmber
	getitemname STRING_BUFFER_3, DOME_FOSSIL
	scall .Ask
	iftrue .ReviveDome
	sjump .Cancel

.AskAmber:
	getitemname STRING_BUFFER_3, OLD_AMBER
	scall .Ask
	iftrue .ReviveAmber
	sjump .Cancel

.HasHelixDome:
	checkitem OLD_AMBER
	iftrue .ChooseAll
	writetext .ChooseText
	loadmenu .HelixDomeMenu
	scall .Choose
	ifequal 1, .ReviveHelix
	ifequal 2, .ReviveDome
	sjump .Cancel

.ChooseHelixAmber:
	writetext .ChooseText
	loadmenu .HelixAmberMenu
	scall .Choose
	ifequal 1, .ReviveHelix
	ifequal 2, .ReviveAmber
	sjump .Cancel

.ChooseDomeAmber:
	writetext .ChooseText
	loadmenu .DomeAmberMenu
	scall .Choose
	ifequal 1, .ReviveDome
	ifequal 2, .ReviveAmber
	sjump .Cancel

.ChooseAll:
	writetext .ChooseText
	loadmenu .AllMenu
	scall .Choose
	ifequal 1, .ReviveHelix
	ifequal 2, .ReviveDome
	ifequal 3, .ReviveAmber
.Cancel:
	writetext .MaybeLaterText
	sjump .Done

.Ask:
	writetext .AskText
	yesorno
	end

.Choose:
	verticalmenu
	closewindow
	end

.ReviveHelix:
	takeitem HELIX_FOSSIL
	scall .RunMachine
	givepoke OMANYTE, 20
	sjump .Revived

.ReviveDome:
	takeitem DOME_FOSSIL
	scall .RunMachine
	givepoke KABUTO, 20
	sjump .Revived

.ReviveAmber:
	takeitem OLD_AMBER
	scall .RunMachine
	givepoke AERODACTYL, 20
.Revived:
	writetext .RevivedText
	sjump .Done

.RunMachine:
	writetext .RevivingText
	waitbutton
	closetext
	turnobject PEWTERMUSEUM1F_SCIENTIST, RIGHT
	playsound SFX_BOOT_PC
	waitsfx
	pause 15
	playsound SFX_4_NOTE_DITTY
	waitsfx
	faceplayer
	opentext
	end

.PartyFull:
	writetext .PartyFullText
.Done:
	waitbutton
	closetext
	end

.NoFossilsText:
	text "I can bring a"
	line "fossil back to"
	cont "life!"

	para "Bring me one from"
	line "MT.MOON sometime."
	done

.AskText:
	text "Shall I revive"
	line "your "
	text_ram wStringBuffer3
	text "?"
	done

.ChooseText:
	text "Which fossil"
	line "should I revive?"
	done

.MaybeLaterText:
	text "Come back if you"
	line "change your mind."
	done

.RevivingText:
	text "Watch the tank…"
	line "It's stirring!"
	done

.RevivedText:
	text "An ancient #MON,"
	line "alive again!"

	para "Take good care"
	line "of it."
	done

.PartyFullText:
	text "Party is full."
	line "Make room for a"
	cont "revived #MON."
	done

.HelixDomeMenu:
	db MENU_BACKUP_TILES
	menu_coords 0, 4, 15, 11
	dw .HelixDomeOptions
	db 1 ; default option

.HelixDomeOptions:
	db STATICMENU_CURSOR
	db 3
	db "HELIX FOSSIL@"
	db "DOME FOSSIL@"
	db "CANCEL@"

.HelixAmberMenu:
	db MENU_BACKUP_TILES
	menu_coords 0, 4, 15, 11
	dw .HelixAmberOptions
	db 1

.HelixAmberOptions:
	db STATICMENU_CURSOR
	db 3
	db "HELIX FOSSIL@"
	db "OLD AMBER@"
	db "CANCEL@"

.DomeAmberMenu:
	db MENU_BACKUP_TILES
	menu_coords 0, 4, 15, 11
	dw .DomeAmberOptions
	db 1

.DomeAmberOptions:
	db STATICMENU_CURSOR
	db 3
	db "DOME FOSSIL@"
	db "OLD AMBER@"
	db "CANCEL@"

.AllMenu:
	db MENU_BACKUP_TILES
	menu_coords 0, 2, 15, 11
	dw .AllOptions
	db 1

.AllOptions:
	db STATICMENU_CURSOR
	db 4
	db "HELIX FOSSIL@"
	db "DOME FOSSIL@"
	db "OLD AMBER@"
	db "CANCEL@"

PewterMuseum1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 10,  7, PEWTER_CITY, 6
	warp_event 11,  7, PEWTER_CITY, 7
	warp_event 16,  7, PEWTER_CITY, 8
	warp_event 17,  7, PEWTER_CITY, 8
	warp_event  7,  7, PEWTER_MUSEUM_2F, 1

	def_coord_events

	def_bg_events
	bg_event  2,  3, BGEVENT_READ, PewterMuseum1FKabutopsFossil
	bg_event  6,  3, BGEVENT_READ, PewterMuseum1FOmastarFossil
	bg_event  3,  6, BGEVENT_READ, PewterMuseum1FAerodactylFossil
	bg_event 12,  1, BGEVENT_READ, PewterMuseum1FBookshelf
	bg_event 13,  1, BGEVENT_READ, PewterMuseum1FBookshelf
	bg_event 14,  1, BGEVENT_READ, PewterMuseum1FBookshelf
	bg_event 15,  1, BGEVENT_READ, PewterMuseum1FBookshelf
	bg_event 17,  1, BGEVENT_READ, PewterMuseum1FBookshelf
	bg_event 18,  1, BGEVENT_READ, PewterMuseum1FBookshelf

	def_object_events
	object_event 12,  4, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterMuseum1FReceptionist, -1
	object_event 18,  3, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, AskResurrectFossilScript, -1
	object_event  1,  7, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PewterMuseum1FVisitor, -1
	object_event 16,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterMuseum1FScientist, -1
	object_event  4,  3, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PewterMuseum1FYoungster, -1
