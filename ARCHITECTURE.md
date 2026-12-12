# Architecture Notes

## Source of truth

Use one checked-in Luau source tree and one Roblox Studio project mapping (Rojo if already available; otherwise Studio MCP script insertion). Do not edit a second copy independently. The connected Studio place is authoritative for runtime verification, and changes should be synchronized back into source before continuing.

## Proposed tree

```text
src/
  ReplicatedStorage/Shared/
    Types.lua
    Config/FoodDefinitions.lua
    Config/MutationDefinitions.lua
    Config/ProgressionDefinitions.lua
  ServerScriptService/
    Bootstrap.server.lua
    Services/PlayerDataService.lua
    Services/FeedingService.lua
    Services/MutationService.lua
    Services/WorldService.lua
    Services/ChallengeService.lua
    Services/SecurityService.lua
  StarterPlayer/StarterPlayerScripts/
    GameController.client.lua
```

## Authority boundaries

- Server validates food identity, world ownership, distance, character state, cooldown, and one-time claim before granting anything.
- Server computes XP, level, family affinity, mutation unlocks, challenge credit, and saved inventory.
- Client handles input, presentation, local sound/VFX, settings, and journal rendering. It never declares rewards or mutation outcomes.
- Shared definitions are immutable configuration replicated to both sides; private save/session data remains server-only.

## Data

Use a schema version and a single player record with XP, derived level, food discovery keys, family affinity, mutation unlock keys, active mutation, settings, and challenge milestones. Do not persist transient world food claims or session state. In Studio tests use an isolated data adapter; production DataStore keys are disabled until configured and reviewed.

## Network shape

Prefer server-visible ProximityPrompt events for food interactions, while rechecking distance and object state on the server. Ability remotes accept only a known ability key and enforce server cooldown/state checks. Client UI receives compact state snapshots and event deltas. Rate-limit every client-originated request.

