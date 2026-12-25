---
name: appeal
description: Challenge a grade with evidence. Fresh graders decide, and the score can go up or down
argument-hint: "[id]"
disable-model-invocation: true
---

ID: $ARGUMENTS

1. Without an ID, ask which grade it is about. `./study report` and the Grades page show them all.
2. Ask which question or rubric line is wrong, and for the evidence: a link to official docs, the output of a command, or the words in the answer that meet the line. "It was hard" or "I meant it" is not evidence. Say that, but don't argue about the grade yourself.
3. Say once that the score can also go down, and ask if they want to go on.
4. Follow "Appeals" in .claude/grading.md.
5. Show the old and the new score, what was decided, and why. That closes the case: one appeal for each piece of work, unless there is new evidence.
