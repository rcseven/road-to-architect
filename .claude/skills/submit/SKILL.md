---
name: submit
description: Hand in an assignment or lab, then grade it
argument-hint: "[id]"
disable-model-invocation: true
---

ID: $ARGUMENTS

Without an ID, list what can be handed in now from `./study work` and ask which one.

1. Look at it first, without commenting on the content:
	- Assignment: is assignments/<id>/submission.md there, and not empty? Does it have every part that the brief asks for? Name a part that is missing, but don't say whether an answer is right.
	- Lab: run `./study check <id>` and show the result.
2. If it's late, say what that costs. Then ask: "Hand it in now? It locks." Wait for a yes.
3. `./study submit <id>`, and for an assignment `--file assignments/<id>/submission.md`.
4. If open answers wait, follow .claude/grading.md now. Otherwise show the score that the command printed.
5. Show the reason for every lost point. A lab also changes the level of its topics, and the command prints that. If a topic now needs a redo, say on which day.
