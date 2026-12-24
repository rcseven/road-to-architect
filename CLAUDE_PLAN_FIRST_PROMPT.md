# Plan: build and start the course in COURSE_PROMPT.md, free and on your Mac

## Context

[COURSE_PROMPT.md](COURSE_PROMPT.md) describes a personal engineering course: a placement test, timetable, grading, a small web app and 12 tracks. The folder holds only that file and [DEPLOY.md](DEPLOY.md), so this is a fresh build. You have no budget for cloud or GPU hardware right now, so this version runs entirely on your Mac and follows your order: Node and system design, databases, networking, Linux. The first class is on Monday 4 January 2027.

**Approving this plan starts the placement test only.** Nothing is installed or built until you approve the course plan in Step 2, as your spec asks.

**Your other answers:** Security as lead role, the timetable as written, alerts in Apple Calendar and on your iPhone, and you make every commit.

## What you study, in order

| Order | Main subject                                    | Terms   | Ends about | What it runs on                                                  |
| ----- | ----------------------------------------------- | ------- | ---------- | ---------------------------------------------------------------- |
| 1     | Node and TypeScript basics, small system design | 1       | Mar 2027   | Node 26                                                          |
| 2     | Node in depth, then database design and SQL     | 2 to 3  | Sep 2027   | PostgreSQL in Docker, MongoDB                                    |
| 3     | Networking                                      | 3 to 4  | Dec 2027   | Node, packet capture, local containers                           |
| 4     | Linux                                           | 4 to 5  | Feb 2028   | A small Ubuntu VM                                                |
| 5     | Security                                        | 5 to 7  | Aug 2028   | PortSwigger's free labs, a deliberately vulnerable app in Docker |
| 6     | DevOps                                          | 7 to 8  | Nov 2028   | Docker, a small local Kubernetes cluster, monitoring tools       |
| 7     | AI agents                                       | 9       | Jan 2029   | Small open models in Ollama or MLX                               |
| 8     | Advanced Linux, networking and security         | 9 to 12 | Oct 2029   | The same VM and containers                                       |

One side subject runs next to these every week:

| Side subject                                                  | Terms    |
| ------------------------------------------------------------- | -------- |
| Database design and SQL basics                                | 1 to 2   |
| Bigger system design: caching, queues, replication, capacity  | 2 to 5   |
| LLM basics on local models                                    | 5 to 8   |
| ML basics on the Mac                                          | 8 to 10  |
| Selected advanced topics in Node, databases and large systems | 10 to 12 |

- **Your four priorities reach intermediate level by about February 2028.** Database design starts in Term 1 too, as the side subject.
- **System design comes in two parts.** Small systems go with Node in Term 1. The harder part builds on databases and networking, so it runs beside them.
- **Total:** about 635 hours over 12 terms, or 33 months. Interview preparation and leadership are extra, in their own slots. These are my own estimates, and the placement test will change them.

**Parked until you have the resources**

- **Cloud:** all of AWS, Azure and Google Cloud, including the AWS exam. It needs about 115 hours, or three terms. It fits best after Term 5, because it builds on Linux and networking.
- **GPU work:** CUDA, large training runs, and serving many video streams.
- **Paid Claude API labs:** the agent labs use a local model instead.
- **The paid system design book:** I use the free [System Design Primer](https://github.com/donnemartin/system-design-primer) and [Google's SRE books](https://sre.google/books/).

**Other free resources for Term 1:** [Node's official guides](https://nodejs.org/learn), [Node best practices](https://github.com/goldbergyoni/nodebestpractices), [PostgreSQL exercises](https://pgexercises.com/) and freeCodeCamp's [database design course](https://www.freecodecamp.org/news/learn-relational-database-design-1).

## Where I'd change the spec

| What I found                                                                                                                                                                   | What I'll do                                                                                                                                                                                                      |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| The spec starts with Linux and networking, and has a cloud stage.                                                                                                              | Use the order above and park cloud and GPU work.                                                                                                                                                                  |
| Your work MongoDB 4.4 runs in Docker on port 27017. The check in DEPLOY.md only looks at Homebrew, so it misses it, and the commands that follow use the same port.            | Install MongoDB 8.0 separately on port 27027 with its own data folder, and correct the port in five places in DEPLOY.md. I don't touch your work containers.                                                      |
| Your default Node (22.13.1) can't run TypeScript files directly, and the current MongoDB driver needs 22.24 or newer. Your `claude` command is installed under that same Node. | Install Node 26, the current LTS, next to it and leave your default alone. A small `./study` script always picks Node 26 for you, the session hook and the reminders.                                             |
| Node runs TypeScript but never checks the types, and the spec allows only the `mongodb` package.                                                                               | **Your call:** I'd add `typescript` and `@types/node` for development only. They never ship with the app. If you say no, nothing checks the types.                                                                |
| The app needs the answer keys to score exact answers at once, but you must not see them.                                                                                       | Keys go in a separate collection that the pages can't read. They stay out of git and the progress export, because you'd see them there when you commit. A subagent writes them, so they don't appear in our chat. |
| `/app` is already an alias of Claude Code's `/desktop`. The other 17 names are free in the current docs.                                                                       | Rename it to `/campus`.                                                                                                                                                                                           |
| Your global rule says I never commit. The spec says to commit after each session.                                                                                              | You commit. I end each session with commands ready to paste.                                                                                                                                                      |
| The caveman plugin is enabled. It doesn't seem to have run since 2 November, but if it starts again, it works against your plain-English rule.                                 | Switch it off for this folder only.                                                                                                                                                                               |

The changes you agree to go into the project CLAUDE.md, so every session sees them. COURSE_PROMPT.md stays as you wrote it.

## Timeline

| When             | What                                     | Time                                      |
| ---------------- | ---------------------------------------- | ----------------------------------------- |
| 26 to 30 Dec     | Placement test, 5 sittings, one a day    | 45 min each                               |
| 30 Dec to 2 Jan  | Course plan. **Stops for your approval** | 30 min                                    |
| By Sun 3 Jan     | Build, then five try-outs together       | About an hour of my work, 45 min of yours |
| Mon 4 Jan, 20:30 | First class                              | 75 min                                    |

If the holidays get in the way, Term 1 only needs sittings 1 and 2. If the start slips, Term 1 begins on the next free Monday.

## Step 1. Placement test

1. Node and TypeScript, then system design
2. Databases and SQL (including a MongoDB schema design), then networking
3. Linux, then security
4. DevOps, then LLMs and agents
5. ML, leadership, and interview preparation (a CV check and one timed coding problem)

- One question at a time, from easy to hard. A track stops after two misses in a row. No teaching or hints during the test.
- Each track is saved when it ends, in grading/results/placement/, and loaded into the database in Step 3.
- A good answer proves level 1 at most. To skip a topic, you pass its lab without hints.
- Cloud gets its test when it comes back.

## Step 2. Course plan, for your approval

You get your level per track, what you can skip, the Term 1 topics, and the order above corrected with your results.

**Term 1 dates.** Topics wait for the placement test.

| Subject                               | Quizzes                                                | Graded labs                        | Assignments due      | Midterm              | Final                 |
| ------------------------------------- | ------------------------------------------------------ | ---------------------------------- | -------------------- | -------------------- | --------------------- |
| Node, TypeScript, small system design | Saturdays: 9, 16, 23, 30 Jan, 6, 20, 27 Feb, 6, 13 Mar | Same Saturdays                     | Tue 2 Feb, Tue 9 Mar | Mon 8 and Sat 13 Feb | Mon 15 and Sat 20 Mar |
| Database design and SQL               | Wed 20 Jan, 3 Feb, 3 Mar                               | Wed 27 Jan, 24 Feb                 | Wed 17 Feb           | Wed 10 Feb           | Wed 17 Mar            |
| Interview preparation                 | Timed coding: Thu 14 Jan, 4 Feb, 25 Feb                | Mock interviews: Thu 28 Jan, 4 Mar | CV piece: Thu 11 Mar | Thu 11 Feb           | Thu 18 Mar            |

I'll ask whether you want to rest or study on two holidays: Saturday 6 February (Chinese New Year) and Wednesday 10 March (Eid'l Fitr, a tentative date until it's proclaimed). The break is 22 to 28 March, in Holy Week.

## Step 3. Build

**Installs, each only after you say yes, all free:**

- Node 26 through nvm, for the app and the Node labs
- MongoDB 8.0 with its shell and backup tools through Homebrew, for your progress data
- PostgreSQL 19 in a Docker container on port 5433, limited to 1 GB of memory, for the SQL labs. It's a throwaway that resets in seconds
- Two background jobs at the end: reminders and a daily backup

The Ubuntu VM waits until Linux starts in Term 4.

```
study                 picks Node 26 and runs campus/study.ts
CLAUDE.md             teaching rules, session flow, agreed changes. Under 100 lines
.claude/              settings, 18 skills, two subagents: exam writer and grader
campus/               the app, in its own git repository
  study.ts            command line entry
  src/rules/          review intervals, grades, penalties, schedule, attendance. No database access
  src/db/             the only folder that uses MongoDB: queries, migrations, backup, move
  src/services/       actions such as mark busy, submit, answer a card. Shared by command line and web
  src/web/            server, request checks, pages
  test/
```

| Collections                         | What they hold                                                                                                           |
| ----------------------------------- | ------------------------------------------------------------------------------------------------------------------------ |
| topics, terms                       | Level, evidence, assisted flag and redo date per topic. Subjects and weights per term                                    |
| events, busy, changes               | Every class, exam and deadline with a stable calendar ID. Busy periods. A before and after copy of each change, for undo |
| cards, sessions                     | Review cards and history. Attendance and what you did                                                                    |
| assessments, attempts, keys, grades | Questions, your saved answers, sealed keys with their hash, points and the reason for each lost point                    |
| inbox, meta                         | Items waiting for me. Data version, settings, last good backup                                                           |

**Rules that protect your data and grades**

- **Schedule:** one function works out every change, for both the preview and the save. If anything changed since the preview, the save stops and shows a new one.
- **Grades:** calculated in whole hundredths, so 74.9 can never round up to 75.
- **Backups:** hash every collection before the dump, after it, and after a test restore. All three must match. The second copy goes to iCloud Drive unless you name another place.
- **Deletes:** the database code refuses to drop anything except scratch databases, unless there's a backup from the past hour.
- **Graders:** two separate subagents get one file with the question, rubric and your answer, and can only read. A third joins if they differ by more than 10 points. Scores never go into CLAUDE.md or commit messages, because subagents can see those.

**Build order**

1. Two git repositories, CLAUDE.md, handbook.md, settings and the session hook
2. MongoDB on port 27027, first migration, placement results loaded, DEPLOY.md corrected
3. Rules with their tests, then the command line, backup, restore and move with theirs
4. curriculum.json in the new order with cloud and GPU topics marked as parked, the Term 1 timetable and calendar.ics
5. Gradebook, skills and subagents
6. Web app: Today, Calendar, Cards, Quizzes, Labs and Grades
7. Reminders, then the PostgreSQL lab container

**Not in version 1**

- The Lessons and Progress pages. They come after you've used the app for two weeks, so from 18 January.
- Putting the app online. DEPLOY.md Parts 2 and 3 are parked with cloud, and cloud mode refuses to start until its login exists. I build that login before your security track, so you can still review it as a graded lab on your Mac.

## Step 4. First class

Monday 4 January at 20:30: a short orientation on the rules, then `/study` with the first Node topic.

## How we check it

| Check                        | It passes when                                                                                                                                                           |
| ---------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Tests: `npm test` in campus/ | Intervals, grades, late penalties, schedule conflicts, moved classes, backup, restore and move all pass. Each file has its own scratch database, so they run in parallel |
| Work setup                   | `docker ps` still shows your work containers unchanged, and `node --version` still says 22.13.1                                                                          |
| Session start                | `./study status` prints under 15 lines. With the study database stopped, it prints one line and the session still opens                                                  |
| Busy day (with you)          | Marking Thursday 21 January previews a move to Friday 22 January. After undo, the schedule is identical to before                                                        |
| Practice quiz (with you)     | Answers survive closing the tab, the timer locks the quiz, and no key reaches the browser before you submit                                                              |
| Backup (with you)            | The restored copy matches. When I change one document in it on purpose, the check fails                                                                                  |
| Calendar (with you)          | Events reach your iPhone from an iCloud calendar named Study. A moved class updates and doesn't duplicate                                                                |
| Reminder (with you)          | A due item shows a notification. Nothing shows when nothing is due, or on Sundays                                                                                        |
| Grade rules                  | 74.9 fails and 75 passes. 74 on the hands-on final fails. Two days late costs 20 points. A retake stops at 80                                                            |
| SQL lab                      | The PostgreSQL container starts, resets to clean, and stays under 1 GB                                                                                                   |
| Local only                   | Requests from another host or website are refused                                                                                                                        |
| Commands                     | All 18 appear in the `/` menu, `/desktop` still works, and a new session loads no caveman rules                                                                          |

## Facts checked on 24 December 2026

- Node: [version 26 release notes](https://nodejs.org/en/blog/release/v26.0.0) and [running TypeScript directly](https://nodejs.org/docs/latest-v26.x/api/typescript.md)
- MongoDB: [Homebrew packages, including 8.0](https://github.com/mongodb/homebrew-brew). PostgreSQL 19 has an [ARM64 Docker image](https://hub.docker.com/_/postgres)
- Security labs: [PortSwigger Web Security Academy](https://portswigger.net/web-security) is still free
- Holidays: [Proclamation No. 1427](https://lawphil.net/executive/proc/proc2026/proc_1427_2026.html). The Eid'l Fitr date is only [listed as tentative](https://www.timeanddate.com/holidays/philippines/2027)
- Command names: [Claude Code commands](https://code.claude.com/docs/en/commands). I couldn't confirm them in your installed version, so I check again once the skills exist
