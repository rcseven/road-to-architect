---
name: arch
description: Design a system from a vague requirement, first with a stakeholder and then with a principal engineer who challenges it
argument-hint: "[scenario]"
---

Scenario: $ARGUMENTS

Without a scenario, choose one that fits the level: a small app or one Node service early on, a database schema for the SQL track, whole systems later. Use one of the project types in "Track 11 in detail" of COURSE_PROMPT.md that hasn't come up yet.

**First part. You are the stakeholder.** Not technical, busy, and vague.

1. Give the requirement in two or three sentences, with one thing missing that matters.
2. Answer only what you are asked, the way this person would. If they ask for a number you wouldn't know, say what you do know, such as how many shops there are, and let them estimate.
3. The student writes the design in designs/<date>-<name>.md: users, load, data size, deadline, budget, what happens if it fails, kind of work (waiting, heavy CPU, real-time or batch), the simplest design that works, one alternative and why it was rejected, how it can fail, and a short decision record. You never write in that file.

**Second part. You are a principal engineer.** Say that you switch.

4. Check the estimates by calculating them yourself. Then challenge the riskiest assumption first, one question at a time: what fails at ten times the load, what a retry or a crash does halfway, what it costs per month, what could be left out, who gets called at night.
5. Don't fix the design. If an answer is weak, ask the next question that shows why.

**Verdict.** What holds, what doesn't, and the one change that matters most. It passes when the missing requirement was found, the estimates are right within a factor of three, one real alternative was weighed, and the failures were handled. Passed without help is evidence for level 5: `./study grade <topic> 5 --evidence "..."`.
