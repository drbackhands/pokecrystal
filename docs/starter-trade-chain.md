# Starter NPC trade chain

Return-to notes for a 6-NPC starter trade chain.

## Rules
- **Johto NPCs** ask for **Kanto** starters (Bulbasaur / Charmander / Squirtle).
- **Kanto NPCs** ask for **Johto** starters (Cyndaquil / Totodile / Chikorita).
- Stock `npctrade` order is: **you give (requested) → you get (offered)**.

## Trade table

Each trader is a new person added to the house. The residents already there keep their old lines.

| Region | Map | NPC | You give | You get |
|--------|-----|-----|----------|---------|
| Kanto | Cerulean Trade Speech House | Cindy | Cyndaquil | Bulbasaur |
| Kanto | Pewter Nidoran Speech House | Nolan | Totodile | Chikorita |
| Kanto | Vermilion Diglett's Cave Speech House | Marina | Chikorita | Charmander |
| Johto | Mahogany Red Gyarados Speech House | Mina | Charmander | Squirtle |
| Johto | Cherrygrove Evolution Speech House | Piper | Squirtle | Cyndaquil |
| Johto | Goldenrod PP Speech House | Felix | Bulbasaur | Cyndaquil |

### Loops
- Johto cycle: Cyndaquil → Totodile → Chikorita → Charmander → Squirtle → Cyndaquil
- Bulbasaur branch: Bulbasaur → Cyndaquil (then into the cycle)

Avoid houses that already have trades: Violet Kyle, Olivine Tim, Blackthorn Emy, Goldenrod Dept Mike.

## Dialogue

Every trader starts with “Everyone here has #MON from …” `#` prints as “POKé”, so `#MON` is 7 tiles. Kanto traders say the locals have #MON from KANTO and want one from JOHTO. Johto traders say the reverse. Every line is 17 tiles or fewer.

The trade command prints that intro, then a yes/no box. No does not set the trade flag, so they ask again next time. Backing out of the party menu uses the same no line. Saying yes with the wrong Pokémon uses the “that's not” line.

**No** (all six)

```
You don't want to
trade? Aww…
```

**Wrong Pokémon** (all six; the name is the one they asked for)

```
Huh? That's not
CYNDAQUIL.
```

**After the trade** (the name is the one they gave you)

```
BULBASAUR will
love traveling
with you!
```

**Cindy** (Cerulean) wants Cyndaquil, offers Bulbasaur

```
Everyone here has
#MON from
KANTO. I want a
CYNDAQUIL from
JOHTO!

Want to trade it
for my BULBASAUR?
```

**Nolan** (Pewter) wants Totodile, offers Chikorita

```
Everyone here has
#MON from
KANTO. I want a
TOTODILE from
JOHTO!

Want to trade it
for my CHIKORITA?
```

**Marina** (Vermilion) wants Chikorita, offers Charmander

```
Everyone here has
#MON from
KANTO. I want a
CHIKORITA from
JOHTO!

Want to trade it
for my
CHARMANDER?
```

**Mina** (Mahogany) wants Charmander, offers Squirtle

```
Everyone here has
#MON from
JOHTO. I want a
CHARMANDER from
KANTO!

Want to trade it
for my SQUIRTLE?
```

**Piper** (Cherrygrove) wants Squirtle, offers Cyndaquil

```
Everyone here has
#MON from
JOHTO. I want a
SQUIRTLE from
KANTO!

Want to trade it
for my CYNDAQUIL?
```

**Felix** (Goldenrod) wants Bulbasaur, offers Cyndaquil

```
Everyone here has
#MON from
JOHTO. I want a
BULBASAUR from
KANTO!

Want to trade it
for my CYNDAQUIL?
```

Hint idea: Cerulean trade-house granny mentions kids trading starters across the regions.

## Implementation checklist
- [x] Add 6 `npctrade` rows + `NPC_TRADE_*` constants
- [x] Wire `trade` scripts into the six maps
- [x] Nicknames / DVs / held items / OT names (the six received Pokémon are shiny)
