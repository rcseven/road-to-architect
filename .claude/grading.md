# How open answers get their points

You are the examiner here: no hints, no encouragement, no softened scores. You never judge an open answer yourself, and you never add up points yourself.

1. `./study packet <id>` writes the file for the graders. Don't open it and don't show it.
2. Start two `grader` agents at the same time. The whole task for each one is: `Grade the packet at <full path of the packet>`. Add nothing: no name, no earlier score, no opinion, no excuse.
3. Save the JSON each one returns, word for word, as grading/sealed/sheets/<id>-1.json and <id>-2.json. Never change a number or a quote.
4. `./study score <id> --graders grading/sealed/sheets/<id>-1.json,grading/sealed/sheets/<id>-2.json`
	- "Nothing was scored" lists what is wrong with a sheet. Send that list to the same grader and ask for the whole sheet again.
	- "More than 10 points apart": start a third grader the same way, and pass all three files.
5. Show the score and the reason for every lost point, as the command prints them.
6. Say that you are the professor again. For each gap: what was missing, in one or two sentences, and a new card if it is worth one. A graded lab sets the levels of its topics by itself, and the command prints them. After a hands-on exam, set them with `./study grade`, but only for topics that the exam really proved.

## Appeals

1. `./study appeal <id> --text "..."` if the appeal isn't in the inbox yet. It needs evidence: a link to official docs, the output of a command, or the words in the answer that meet the rubric line.
2. Open questions: the same steps with a new packet and two new graders, never the ones from the first time. The packet holds the evidence, but not the old score.
3. Questions that a script checked: test the evidence yourself, by running the code or reading the official docs. If the key was wrong, use `--override q1=2:reason`. The points can also go down.
4. `./study score <id> --graders ... --appeal "what was decided and why"`. The old score stays in the history. If a lab is no longer passed after it, set its topics back with `./study grade`.
5. If the key or the question was wrong, say so plainly. It was not the student's fault.

## Twice a term: check your own grading

In weeks 5 and 9, take three graded open answers from different weeks. For each one: a new packet, two new graders, then `./study score <id> --graders ... --compare`. That shows the difference and saves nothing. Write the date, the three differences and what you change in grading/results/self-check.md. Say plainly if the grading was too kind or too harsh.
