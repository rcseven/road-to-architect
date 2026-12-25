---
name: audit-ai
description: Review a realistic AI-written config, code or design that has flaws planted in it
argument-hint: "[topic]"
---

Topic: $ARGUMENTS

Without a topic, take one that was taught in the last two weeks.

1. Have the `exam-writer` agent write it: "Write a file with planted flaws on <topic>, name <name>." It should look like something an AI assistant would really hand over: tidy, confident, with comments. What to plant:
	- Track 11: Node and TypeScript mistakes from redflags.md
	- Track 12: schema and query mistakes
	- Track 8: a description of an AI system with parts missing, such as evals, limits, guardrails, logging or approval steps. Ask what it lacks and what will go wrong
	- Other tracks: mistakes that would pass a quick look and hurt in production
2. Show the file from labs/audit/<name>/. Say that it has flaws. Don't say how many or where, also not when asked. You don't know it either: don't open the list yet.
3. The student writes a review. For each finding: where, why it is a problem, what happens in the worst case, and the fix. Ask once: "Anything else?"
4. When they say it's done, open grading/sealed/audit-<name>.md and show every flaw next to their review: caught, half caught (the right place, but not the reason) or missed. Findings that are fine code count as false alarms. Say why they are fine.
5. Give the count, such as "3 of 4 caught, 1 false alarm". It's practice, so there is no grade.
6. For each flaw they missed, the student adds a line to redflags.md in their own words, and you correct it. Make a card for each.
