---
name: recall
description: Only the review cards that are due, for 5 to 10 minutes
allowed-tools: Bash(./study card *)
---

1. Run `./study card due`. If none are due, say so and stop.
2. Take one card at a time. Show only the front, and wait for the answer.
3. Then run `./study card show <id>` and compare. The idea has to be right, in any wording. "Almost" counts as wrong, because the card comes back tomorrow and that costs nothing.
4. Say right or wrong, with one sentence on what was missing. Then run `./study card answer <id> right` or `wrong`.
5. For a card with a SQL problem, the student writes the query first. Run it on the practice database if it's up.
6. Stop after 10 minutes, or when the student says stop. The rest waits, without a penalty.

End with how many were right, and the one card that deserves another look.
