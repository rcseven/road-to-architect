# Handbook

All rules for classes, deadlines, exams and grades. They are the same for every term, and `./study` applies them, so nobody has to remember or argue about them.

Rules with a star (*) are not in COURSE_PROMPT.md. They fill a gap, and you can have any of them changed. A change starts with the next term, or at once if it helps you.

## A normal week

| When | What |
| --- | --- |
| Monday to Friday, 08:20 | Review cards, 15 minutes. Tuesday and Thursday also have a short SQL problem |
| Monday and Tuesday, 20:30 | Main subject: lesson, then workshop |
| Wednesday, 20:30 | Side subject |
| Thursday, 20:30 | Interview preparation |
| Friday evening | Free, or one extra class |
| Saturday, 08:00 to 10:30 | Quiz, then graded lab |
| Sunday | Rest. No class, no deadline, no reminder |

Nothing is ever placed between 09:00 and 18:00 on a work day, or after 22:00. Assignments are done in class time, so there is no hidden homework.

In weeks 6 and 11 there are only exams and a review. Week 12 is a break. A new wish for a topic goes to backlog.md, and we decide at the end of the term.

## Levels

A level says what you can do in one topic. It decides which topic comes next, and it isn't a grade.

| Level | Meaning | What proves it |
| --- | --- | --- |
| 0 | Not started | |
| 1 | I can explain it | You taught it back in your own words |
| 2 | I can do it with help | Lab passed with hints |
| 3 | I can do it alone | Lab passed without hints |
| 4 | I can fix it when it breaks | Break-fix exercise passed |
| 5 | I can design with it and defend it | Design review passed |

- A topic counts as covered from level 2, and then opens the topics that need it.*
- A graded lab raises its topics by itself when you hand it in.* "Passed" means 75 or more before penalties, because a late lab still shows what you can do.*
- `show me` makes the topic assisted. It comes back a week later* and stays at level 2 until you do it alone. A graded lab passed without help counts as that redo.*

## Review cards

- The waits are 1, 3, 7, 16, 35 and 90 days. A wrong answer starts again at 1 day.
- "Almost" counts as wrong.* The card comes back tomorrow, and that costs nothing.
- A card that is due on a weekend waits for Monday.* SQL problems come on Tuesday and Thursday.
- Cards have no attendance and no grade. On a busy day they are excused.

## Attendance

- Marked busy before the class starts: excused, no penalty.
- Missed without a word: you have 24 hours after the class to mark it as an emergency, three times a term. Illness doesn't count towards the three.
- After that it's an absence and shows on your report card. It costs no points.*
- A class is logged on its own day, or up to 24 hours after it.* Handing in a quiz, lab or exam logs it by itself.

## Busy days

Mark them on the calendar page or with /busy. You always see the result before it is saved, and you can undo it.

**Where a class moves**

1. Friday of the same week at 20:30, for 60 minutes. An exam or a class with graded work in it keeps its full length.*
2. Friday of the next week. If that is taken, Monday to Thursday at 18:45, before the normal class.* That happens twice a week at most.*
3. The weeks after that, in the same order, six weeks ahead at most.*

A graded lab and a hands-on exam need more than 75 minutes, so they only move to a Saturday: 08:00, 10:45 or 14:00.* There is never more than one extra class on a day. Exams get their new slot first, because they have the fewest choices.*

A holiday is only used if nothing else is free, and the preview names it.* You can still choose one yourself. To rest on a holiday that has a class, mark the day as busy.

**Exams** can move twice, and to 7 days after their first date at most, unless you are ill.

**Deadlines** move together with their class.* Moving one before it passes costs nothing.

**How much time is lost**

| Lost | What happens |
| --- | --- |
| One or two class days | The app moves them |
| Three class days or more | It also lists optional classes that could go, and asks for a review of the plan |
| Two weeks or more in one go, or over 20% of the term's class days | It asks for a new plan. With /replan you choose a longer term, fewer topics, or no side subject |

In a new plan, work that leaves the plan counts for nothing, neither for nor against you.*

## Handing in

| Work | Opens | Due | Closes |
| --- | --- | --- | --- |
| Quiz | 30 minutes before its slot* | 21:59 on its day* | 3 days after that |
| Graded lab | On its day | 21:59 on its day* | Never, because you need every lab to pass* |
| Assignment | When its brief is there | 21:45, at the end of the class | 3 days after that |
| Exam | 30 minutes before its slot* | 21:59 on its day | At that moment |

- **Late:** 10 points for each day that has started. Zero after 3 days.
- **A quiz with a timer** is on time if you started it on time.* When the time ends, it hands itself in with every answer saved until then.
- **Questions that come too late are my fault, not yours.*** If a test has no questions when its slot starts, you get 7 days from the moment they are there. A test that never gets questions doesn't count.
- After you hand in, nothing can change any more, neither your answers nor the key.

## Hints

- In class and in practice, hints are free.
- In a graded lab, a hint costs 5 points, and `show me` gives zero for that task.
- In a quiz or exam there are none.

## Exams

Timed, in one sitting, without notes, internet or AI tools, unless the exam says something else. No answer means zero.

- The main subject has a written part on Monday and a hands-on part on Saturday.
- The side subject and interview preparation do both halves in one evening. Each half counts the same, however many points it has.*
- For interview preparation, the hands-on half is a full mock interview.

**A retake** has new questions and comes at least 7 days after the first grade. Before it, you repeat the modules you failed. It can score 80 at most, and the better score counts.*

## How a score is made

1. The key and the rubric exist before you see the test. They lie in grading/sealed/, and their fingerprint (SHA-256) is in the database. If either changes, the test can't be scored any more.
2. A script checks at least 60% of the points: exact answers, numbers, choices and results of check.sh. Under a number, the page shows how it was read, so look at that before you hand in. Assignments, mock interviews, design documents and briefs can't have that, so graders score them completely.
3. Two graders score each open answer. They see the question, the rubric and your answer, and nothing else. They give points for each rubric line in steps of 0.5*, and the average counts.
4. If they are more than 10 points of 100 apart, a third one joins, and the middle one counts.
5. For every lost point, you see the rubric line and the words of your answer that missed it.
6. Effort, length and confidence give nothing. Spelling costs nothing.

**A mock interview** also gets a verdict: 90 or more is a strong hire, 75 or more a hire, 50 or more a no hire, and below 50 a strong no hire.*

**Appeals:** say which point is wrong and show your evidence, such as a link to official docs or the output of a command. Two fresh graders look at it, without the old score. The score can go up or down, and the old one stays on record. One appeal for each piece of work, unless there is new evidence.*

**My own grading** is tested twice a term, in weeks 5 and 9.* Fresh graders score three old answers again, and you see the difference in grading/results/self-check.md. I also compare your level with a test from outside, such as an official practice exam.

## Your grade

| Part | Weight |
| --- | --- |
| Quizzes | 15% |
| Graded labs, or mock interviews for interview preparation | 25% |
| Assignments | 15% |
| Midterm | 15% |
| Final, half written and half hands-on | 30% |

| Score | 97 | 94 | 91 | 88 | 85 | 82 | 79 | 76 | 75 | Below 75 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Grade | 1.00 | 1.25 | 1.50 | 1.75 | 2.00 | 2.25 | 2.50 | 2.75 | 3.00 | 5.00, failed |

**You pass a subject with all three:**

- a total of 75 or more
- 75 or more on the hands-on half of the final
- every graded lab handed in, even if it scores zero

Nothing is rounded up. 74.99 fails. During the term, your average shows only the parts that have a score so far.

**At the end of the term** you get a general average, weighted by units: 3 for the main subject, 1 for the side subject and 1 for interview preparation. It is rounded against you.*

- Two failed subjects: no new material until they are fixed.
- An average worse than 2.50: the next term gets lighter.

## When it's too much

Sleep and family come first. I speak up and suggest less when I see one of these:*

- more than 12 hours of study in a week
- three missed classes or more in two weeks
- three pieces of late work or more in two weeks

## Reminders

- **Calendar:** 10 minutes before each class, and 3 days and 1 day before each deadline. An alert that would fall on a Sunday comes a day earlier.*
- **Mac notifications:** at 08:10, 18:30 and 20:20, and only if something is due. They stay silent on Sundays, in work hours and after 22:00.
- An imported calendar file doesn't update itself. After a change, run `./study calendar --open` and choose the calendar named Study.

## Your data

- Every answer is saved while you type. "Saved" appears only after the database has confirmed it.
- A backup is made after every session and once a day. Each one is restored next to your data and compared before it counts as good. A second copy goes to iCloud Drive.
- All backups of the last 2 days stay*, then the newest of 14 days and of 12 months.
- If the last good backup is older than 2 days, the start of the session and the Today page say so.
