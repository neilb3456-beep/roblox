# Security Plan

All player-controlled input is untrusted. Before a feed reward, the server verifies the player is alive, the food key exists, the object is still active and unclaimed, the character is within a small configured distance, and the player's feed cooldown has elapsed. The server atomically claims/removes the food before granting XP so simultaneous requests cannot double-award it.

Ability requests accept enumerated keys only, require an unlocked ability, validate character state, apply server cooldowns, and reject malformed or non-finite values. The client cannot set XP, level, currency, family points, discoveries, mutation keys, challenge rewards, or save records. Rate limits are per-player and remote.

Data loading fails closed: if a stored record cannot be read, the player must not receive a default record that can overwrite existing progress. Save calls use bounded retries and session-safe update semantics. Developer products, passes, trading, and real purchases are absent from the slice.

Before release, test invalid IDs/types, out-of-range feed attempts, repeated prompts/remotes, concurrent claims from two clients, stale character references, and save/load service failures in an isolated private place.

