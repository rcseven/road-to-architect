---
name: replan
description: Adjust the plan to the student's pace, results and goals. Shows every change before it is saved
argument-hint: "[what should change]"
allowed-tools: Bash(./study status) Bash(./study report) Bash(./study work) Bash(./study replan data/replan.json) Bash(./study inbox)
---

What should change: $ARGUMENTS

1. Look at the facts: `./study status`, `./study report`, `./study inbox`, and in study-export.json the busy days and absences (run `./study export` first). Say in three lines where the term stands.
2. Offer choices, and say what each one costs in dates and topics. After two lost weeks or more than 20% of the classes, these are the three:
	- **A longer term:** everything from the first lost Monday moves by whole weeks, and the lost classes go back to their normal evenings.
	- **Fewer topics:** drop classes with their quiz and lab. Start with the ones marked as optional.
	- **No side subject:** it stops for this term and comes back in a later one. Its grades count for nothing.
	If it's about too many hours, propose the lightest plan that still keeps the main subject.
3. The student chooses. Write the choice in data/replan.json:

```json
{
	"why": "Two weeks of travel, so a longer term",
	"shift": { "from": "2027-02-15", "weeks": 2 },
	"drop": ["t1-w09-mon", "t1-w09-sat-quiz", "t1-w09-sat-lab"],
	"dropSubject": "sql",
	"change": { "t1-w08-tue": { "title": "New title", "topics": ["node.closures"] } },
	"move": { "t1-w08-wed": "2027-02-26 20:30" },
	"add": [{ "id": "t1-extra-closures", "subject": "node", "title": "Closures again", "topics": ["node.closures"], "at": "2027-02-19 20:30", "minutes": 60 }],
	"holidays": [{ "date": "2027-03-11", "name": "Eid'l Fitr" }]
}
```

Use only the parts you need. Event IDs are in calendar.ics, in front of "@study.campus". `shift` takes a Monday, and a negative number of weeks brings everything forward. `"weeks"` in an added class repeats it. `holidays` replaces the whole list of the term, which is in curriculum.json. Use it when a date is proclaimed late, and for a longer term, because its new weeks are not in the list yet: look them up in the official list first.

4. `./study replan data/replan.json` shows what would change and saves nothing. The rules still hold: no class in work hours, on a Sunday, after 22:00 or on a busy day. Nothing that has started can change. Show the result in plain words. For everything that falls on a holiday, ask: study or rest? To rest, mark that day as busy.
5. Ask "Save this plan?". Only after a yes, run it with `--yes`. `./study replan undo` takes it back.
6. Close the request, if there was one: `./study inbox done <id> --answer "..."`. Then `./study calendar --open` for the calendar app.

**Next term.** In week 11 or the break: use the results, backlog.md and the order in curriculum.json. Write the next entry in "terms" of curriculum.json, with the same shape as Term 1. Check the official list of Philippine holidays and ask about each one. Show the syllabus with every date, and after a yes, run `./study schedule <term>`.

A new topic never goes into a running term. It goes to backlog.md, and you decide together at the end of the term.
