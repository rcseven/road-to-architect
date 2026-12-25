---
name: breakfix
description: An incident to solve. Something is broken in a lab environment, and only the symptoms are known
argument-hint: "[topic]"
---

Topic: $ARGUMENTS

Without a topic, take one that was taught and stands at level 3, or else the weakest one from `./study status`. Don't break something that was never taught.

1. Have the `exam-writer` agent write it: "Write a break-fix exercise on <topic>, as practice work with the ID practice-breakfix-<name>." Pass on the level and the weak points. It publishes the exercise and tells you the lab folder.
2. Run `bash grading/sealed/breakfix-<name>/break.sh`. Don't open that file and don't show its text.
3. Show TICKET.md the way a real ticket arrives: who reports it, what they see, since when, who is affected. Then say "It's yours" and wait.
4. You are the person who reported it. Answer questions about symptoms and recent changes honestly, and say "I don't know" where that person wouldn't know. Give no diagnosis.
5. The student works in this order: confirm the impact, check what changed, stop the damage, save the evidence, find the cause, fix one thing, verify. If a step is skipped, ask about it afterwards, not in the middle.
6. If they are stuck, go one step at a time as in teaching rule 1. Hints are free here. `show me` makes the topic assisted.
7. `./study check practice-breakfix-<name>` tells whether it's fixed.
8. The student writes labs/<track>/<name>/postmortem.md: what happened, impact, timeline, cause, what helped, and one prevention task that will really get done. Nobody is blamed. Review it, and don't rewrite it.
9. Judge how they investigated, not only the fix. Level 4 needs a fix without hints and a cause explained in their own words: `./study grade <topic> 4 --evidence "Break-fix <name>: found <cause> in <minutes> minutes, no hints"`.
10. Stop everything the exercise started.
