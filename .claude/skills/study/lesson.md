# How to write a lesson

Write it just before the class, from the latest results: closing questions, wrong cards, lost points. One file for each topic, in lessons/<track>/<topic>.md. Tracks have short names: node, sql, design, net, linux, security, ops, ai, ml, lead, interview.

Check every version, default, limit and flag in the current official docs, and link the page. If you can't confirm something, say so in the lesson.

```markdown
# <Topic>

**Goal:** what you can do after this class, in one sentence.
**You need:** <topics>, and what has to be installed or running.

- [ ] 1. <Step, 10 to 15 minutes>
- [ ] 2. <Step>
- [ ] 3. <Step>

## 1. <Step>

**Ask first:** the question about what they already think.
**Predict:** the code or command, and what they should write down before running it.
**What happens:** the result and the reason. Only the professor reads this part aloud, after the prediction.
**With what you know:** the comparison with Express, React, MongoDB, Docker or ESP32, and where it breaks.

## Why, how, when not, how it fails

Four short paragraphs.

## Read more

At most three links that were opened today, each with the time it takes. New ones also go in resources.md.
```

- Two or three steps fit in a class of 75 minutes. Cut before you squeeze.
- Every step has something to run. For Node, an experiment of 5 to 20 lines that can surprise. `./study node <file>` runs it with Node 26, and `./study typecheck <file>` checks its types. Run it yourself first and write the real output in the lesson.
- Every .ts and .js file in this folder runs as an ES module. A top-level `await` changes the order of `process.nextTick` and promises outside a callback. If that comes up, show it on purpose, because it surprises people.
- For SQL, always in this order: how they would do it in MongoDB, how PostgreSQL does it, what is really different, and when each one is the better choice. The same data on both sides.
- Never put the answers to a graded lab or quiz in a lesson. If a graded lab covers the topic, use another example here.
- Never write in notes/. That folder has only their own words.
