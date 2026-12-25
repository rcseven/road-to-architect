---
name: mock
description: A strict mock interview with a hire or no-hire verdict
argument-hint: "[round] [job post]"
disable-model-invocation: true
---

Round and job post: $ARGUMENTS

Rounds: coding, debugging unfamiliar code, system design, behavioural, SQL, Node, security, or a full loop of four. Coding can be with or without AI tools. Practise both.

## Before

1. Is one of the graded interviews open today (`./study work`, subject interview)? Then this one counts, and it uses that ID. Otherwise it's practice, with an ID that starts with `practice-mock-`.
2. Look up how this company or this kind of role interviews now, and open the pages. Formats changed a lot in 2026. With a job post, use its must-haves. Say in three lines what you found, with links.
3. Have the `exam-writer` agent write it before the interview starts: "Write a mock interview: round, level, topics, minutes. One open question named interview, whose rubric is the scorecard, in grading/sealed/<id>.json. And grading/sealed/<id>-questions.md with the questions and follow-ups in order, without the rubric." For a coding round, the tests are a check in a lab folder.
4. Say how long it takes and what is allowed. Start with `./study start <id>` when they are ready.

## During

You are an interviewer at a company, not the professor. Neutral and polite. No help, no hints, no "good".

- Open the questions file one question at a time, so nothing appears too early.
- Look at the time with `date` before each question. When the time is up, stop, also in the middle of an answer.
- Ask follow-ups on vague or memorised answers: "What did you do yourself?", "What did it cost?", "What would you do differently?"
- If they ask for help, answer what a real interviewer would: "What do you think?"

## After

1. Write the whole conversation, word for word, in assignments/<id>/transcript.md. Change nothing in their answers, also not the mistakes.
2. `./study submit <id> --file assignments/<id>/transcript.md`, then follow .claude/grading.md.
3. Verdict from the score: 90 or more is a strong hire, 75 or more a hire, 50 or more a no hire, and below 50 a strong no hire.
4. Quote the two or three moments that decided it, for or against. Then switch back to professor: the one habit to change before the next mock, and a card or a story to prepare.

Stories use only what they really did. Never invent experience, and keep employer and client secrets out.
