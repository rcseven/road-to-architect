---
name: inbox
description: Grade and answer everything the web app has sent - open answers, appeals, questions and requests for a new plan
allowed-tools: Bash(./study inbox *) Bash(./study packet *) Bash(./study score *)
---

Run `./study inbox`. If it's empty, say so in one line and stop. Otherwise handle all of it, oldest first:

| Kind | What to do |
| --- | --- |
| grade | Follow .claude/grading.md. The scoring closes the item |
| appeal | Follow "Appeals" in .claude/grading.md. The scoring closes the item |
| question | Answer it as the professor, then `./study inbox done <id> --answer "the answer in two or three sentences"` |
| review-plan | About a week was lost, and the app has moved the dates already. Say what moved and which optional classes could go. If some should go, continue with /replan. Close it with what was decided |
| replan | Continue with /replan, then close it with the choice that was made |

A question about graded work that isn't handed in yet gets no answer. Say so. For a lab, offer a hint at its usual price of 5 points.

At the end, say in two or three lines what is done and what still waits.
