# Starter NPC trade chain (planned)

Return-to notes for a 6-NPC starter trade chain.

## Rules
- **Johto NPCs** ask for **Kanto** starters (Bulbasaur / Charmander / Squirtle).
- **Kanto NPCs** ask for **Johto** starters (Cyndaquil / Totodile / Chikorita).
- Stock `npctrade` order is: **you give (requested) → you get (offered)**.

## Trade table

| Region | Map | You give | You get | Notes |
|--------|-----|----------|---------|-------|
| **Kanto** | **Cerulean Trade Speech House** (Cindy) | Cyndaquil | **Bulbasaur** | Existing WIP in `Poke Crystal Hack/ASM/2024-11/CeruleanTradeSpeechHouse.asm`; OW Bulbasaur sprite |
| **Kanto** | **Pewter Nidoran Speech House** | Totodile | Chikorita | Quiet early-Kanto house |
| **Kanto** | **Vermilion Diglett’s Cave Speech House** | Chikorita | Charmander | Port / “from far away” flavor |
| **Johto** | **Mahogany Red Gyarados Speech House** | Charmander | Squirtle | Remembered Mahogany slot |
| **Johto** | **Cherrygrove Evolution Speech House** | Squirtle | Cyndaquil | Closes water → fire loop |
| **Johto** | **Goldenrod PP Speech House** | Bulbasaur | Cyndaquil | Second Cyndaquil sink so Bulbasaur isn’t a dead end |

### Loops
- Johto cycle: Cyndaquil → Totodile → Chikorita → Charmander → Squirtle → Cyndaquil
- Bulbasaur branch: Bulbasaur → Cyndaquil (then into the cycle)

Avoid houses that already have trades: Violet Kyle, Olivine Tim, Blackthorn Emy, Goldenrod Dept Mike.

## Dialogue flavor (Crystal-short)

Wrap `trade` with a short faceplayer line. Suggested dialog sets: `GIRL` (Cindy / Cherrygrove / Vermilion), `COLLECTOR` (Pewter / Goldenrod), `HAPPY` (Mahogany).

**Cindy (Cerulean) — wants Cyndaquil, offers Bulbasaur**
> “Everyone here has KANTO #MON. I want a CYNDAQUIL from JOHTO!”
> After: “BULBASAUR will love traveling with you!”

**Pewter — wants Totodile, offers Chikorita**
> “A water #MON from JOHTO would be perfect for my collection.”

**Vermilion — wants Chikorita, offers Charmander**
> “I saw a CHIKORITA on TV… Trade you my CHARMANDER for one?”

**Mahogany — wants Charmander, offers Squirtle**
> “It’s freezing here. A CHARMANDER would warm this place up!”

**Cherrygrove — wants Squirtle, offers Cyndaquil**
> “I got this CYNDAQUIL, but I keep dreaming of the sea…”

**Goldenrod — wants Bulbasaur, offers Cyndaquil**
> “BULBASAUR are famous in KANTO. I’ll trade my CYNDAQUIL for one!”

Hint idea: Cerulean trade-house granny mentions kids trading starters across the regions.

## Implementation checklist (not done)
- [ ] Add 6 `npctrade` rows + `NPC_TRADE_*` constants
- [ ] Port/adapt Cindy script from WIP; define `ENGINE_NPC_TRADE_CINDY` if used
- [ ] Wire `trade` scripts into the six maps
- [ ] Nicknames / DVs / held items / OT names
- [ ] Optional OW starter sprite only on Cindy (as in WIP)
