---
name: jobhunt
description: Switch the timetable to interview preparation for up to 8 weeks, or back, and keep track of applications
argument-hint: "[on or off]"
disable-model-invocation: true
---

On or off: $ARGUMENTS

## On

1. Ask from which Monday, for how many weeks (8 at most), and for which kind of roles and places.
2. Say what it means: interview preparation gets Monday, Wednesday, Thursday and Saturday. Tuesday stays with the main subject. The rest of the term waits and ends that many weeks later. Nothing graded is lost.
3. Write data/replan.json with the right term, Monday and number of weeks:

```json
{
	"why": "Job hunt, 6 weeks",
	"shift": { "from": "2027-05-03", "weeks": 6 },
	"add": [
		{ "id": "t2-job-mon", "subject": "interview", "title": "Job hunt: coding", "at": "2027-05-03 20:30", "minutes": 75, "weeks": 6 },
		{ "id": "t2-job-tue", "subject": "node", "title": "Main subject: keep it alive", "at": "2027-05-04 20:30", "minutes": 75, "weeks": 6 },
		{ "id": "t2-job-wed", "subject": "interview", "title": "Job hunt: system design", "at": "2027-05-05 20:30", "minutes": 75, "weeks": 6 },
		{ "id": "t2-job-thu", "subject": "interview", "title": "Job hunt: stories and questions", "at": "2027-05-06 20:30", "minutes": 75, "weeks": 6 },
		{ "id": "t2-job-sat", "subject": "interview", "title": "Job hunt: mock interview and applications", "at": "2027-05-08 08:00", "minutes": 150, "weeks": 6 }
	]
}
```

4. `./study replan data/replan.json` shows the result. Ask, and save it with `--yes` only after a yes. Then `./study calendar --open`.
5. Start career/applications.md, if it isn't there: company, role, link, applied on, stage, next step, by when, interview date.

## While it is on

- At the start of every session, look at career/applications.md first. Say which follow-ups are due (7 days without an answer) and which interviews come up. Prepare for the next real interview before anything else, with /mock.
- They write the applications. You review them. Only things they really did, and no employer or client secrets.
- An interview during a class is a busy time: /busy with the reason other.

## Off

Early or on time. If there are weeks left, write a new data/replan.json: `drop` with the job classes that haven't happened (t2-job-mon-4 and so on), and `shift` with a negative number of weeks, from the Monday after the job hunt would have ended. Show it, ask, and save it. Then say what the next class is.
