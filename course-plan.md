# Course plan

**Status: approved on 25 December 2026.** Written after the first two sittings of the placement test. curriculum.json has every topic, and `./study work` shows every date as it is now.

## Where you start

| Track | Test result | Where you start |
| --- | --- | --- |
| Node and TypeScript | 0 of 4 points. TypeScript wasn't reached | First topic: how code runs |
| System design | 8.5 of 16 | First topic. Caching goes straight to its lab later |
| Databases and SQL | 7 of 16 | SQL from zero |
| Networking | 8 of 16 | First topic, in Term 3 |

You're at level 1 on caching basics and level 0 on everything else. Level 0 means you couldn't explain the basics from memory yet. It doesn't mean you can't use them at work.

Linux, security, DevOps, LLMs, ML and leadership get a short test just before they start, so the results are fresh.

**What the test changed**

- **Timing comes first.** The same gap showed up in Node, system design and databases: what happens while something is still running, or after a crash. The first three weeks are about that.
- **Every Saturday quiz has one load estimate,** because that question scored 0 of 2.
- **SQL starts from your MongoDB designs.** You linked your collections correctly, but not your tables.

## Weekly timetable

| When | Class | Time |
| --- | --- | --- |
| Monday to Friday, 08:20 to 08:35 | Review cards. Tuesday and Thursday also have a short SQL problem | 15 min |
| Monday, 20:30 to 21:45 | Node and system design: lesson | 75 min |
| Tuesday, 20:30 to 21:45 | Node and system design: workshop and assignment work | 75 min |
| Wednesday, 20:30 to 21:45 | Database design and SQL | 75 min |
| Thursday, 20:30 to 21:45 | Interview preparation | 75 min |
| Friday evening | Free, or catching up | up to 60 min |
| Saturday, 08:00 to 10:30 | Quiz (30 min), then graded lab (2 hours) | 150 min |
| Sunday | Rest | |

That's 8 hours 45 minutes a week, and about 94 hours for the whole term.

## Term 1, week by week

| Week | Monday and Tuesday: Node and system design | Saturday: quiz and graded lab | Wednesday: SQL | Thursday: interviews |
| --- | --- | --- | --- | --- |
| 1. 4 to 10 Jan | How code runs: call stack, heap, event loop | Predict the order of 10 small programs. Block the event loop and measure it | Tables, keys and your first SELECT | CV check and one timed coding problem, not graded |
| 2. 11 to 17 Jan | Promises, microtasks and timers. Errors in async code | Repair a program that loses errors | WHERE, ORDER BY and NULL | Timed coding 1 |
| 3. 18 to 24 Jan | Closures. What can happen while your code waits | Cause a double booking, then prevent it | Inner joins. Quiz 1 | How to structure a system design answer |
| 4. 25 to 31 Jan | Prototypes and `this`. ESM, CommonJS, npm and lockfiles | Build and test a small module | Graded lab 1: queries with joins | Mock interview 1 |
| 5. 1 to 7 Feb | TypeScript: types, narrowing, strict mode. Assignment 1 due | Move a small API to strict TypeScript | LEFT JOIN and GROUP BY. Quiz 2 | Timed coding 2 |
| 6. 8 to 14 Feb | Midterm, written part on Monday | Midterm, hands-on part | Midterm | Midterm |
| 7. 15 to 21 Feb | TypeScript generics. Checking data where it enters | Protect an API that trusts its input | Constraints. Assignment due | Interview stories in STAR format |
| 8. 22 to 28 Feb | Coupling, SOLID, and who owns which data inside one app | Separate booking from billing | Graded lab 2: let the database refuse a double booking | Timed coding 3 |
| 9. 1 to 7 Mar | API design, safe retries, slow work in the background | Build a payment endpoint that survives retries and crashes | Normalization. Quiz 3 | Mock interview 2 |
| 10. 8 to 14 Mar | Login with sessions and tokens. Choosing a database. Assignment 2 due | Design a small system from a vague brief | From requirements to an entity diagram | CV piece due |
| 11. 15 to 21 Mar | Final, written part on Monday | Final, hands-on part | Final | Final: full mock interview |
| 12. 22 to 28 Mar | Break, in Holy Week | | | |

**Graded work with fixed dates**

| Subject | Quizzes | Graded labs | Assignments due | Midterm | Final |
| --- | --- | --- | --- | --- | --- |
| Node and system design | Sat 9, 16, 23, 30 Jan, 6, 20, 27 Feb, 6, 13 Mar | Same Saturdays | Tue 2 Feb: explain what happens when two requests arrive at once. Tue 9 Mar: a decision memo on one app or several services | Mon 8 and Sat 13 Feb | Mon 15 and Sat 20 Mar |
| Database design and SQL | Wed 20 Jan, 3 Feb, 3 Mar | Wed 27 Jan, 24 Feb | Wed 17 Feb: turn your clinic design into tables, with 8 queries | Wed 10 Feb | Wed 17 Mar |
| Interview preparation | Timed coding: Thu 14 Jan, 4 Feb, 25 Feb | Mock interviews: Thu 28 Jan, 4 Mar | Thu 11 Mar: CV or portfolio piece | Thu 11 Feb | Thu 18 Mar |

Assignments are done in class time. Two class days are, or may be, holidays: Saturday 6 February (Chinese New Year) and Wednesday 10 March (Eid'l Fitr, not proclaimed yet). Classes run as normal unless you mark the day as busy before class, which costs nothing.

## Later terms

| Terms | Main subject | Ends about | Side subject |
| --- | --- | --- | --- |
| 2 to 3 | Node in depth, then database design and SQL | Sep 2027 | SQL basics, then bigger system design |
| 3 to 4 | Networking | Dec 2027 | Bigger system design |
| 4 to 5 | Linux | Feb 2028 | Bigger system design |
| 5 to 7 | Security | Aug 2028 | LLM basics on local models |
| 7 to 8 | DevOps | Nov 2028 | LLM basics on local models |
| 9 | AI agents on local models | Jan 2029 | ML basics on the Mac |
| 9 to 12 | Advanced Linux, networking and security | Oct 2029 | ML basics, then selected advanced topics |

- **Total:** about 635 hours over 12 terms, or 33 months, plus interview preparation. The test didn't change this, because almost nothing can be skipped yet.
- **Shortened for a Security lead:** ML stops after the basics. Advanced Node, databases and large systems become a short list of selected topics.
- **Parked until you have the resources:** cloud with the AWS exam, GPU work, and paid Claude API labs. Cloud fits best after Term 5, from about March 2028.
