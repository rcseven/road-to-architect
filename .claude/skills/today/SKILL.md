---
name: today
description: What is on today - class, deadlines and due cards - and then an offer to start
allowed-tools: Bash(./study today) Bash(./study due) Bash(./study next)
---

1. Run `./study today`, `./study due` and `./study next`.
2. Show the class of today, what is due in the next days, and how many cards wait. Ten lines at most, without IDs.
3. Offer the one thing that fits now, and wait for the answer:
	- something in the inbox: /inbox
	- a class that has started or starts within the hour: /study
	- a quiz, lab or exam: open it with /campus
	- only cards: /recall
	- nothing, a free Friday or a Sunday: say that it's free. Rest is part of the plan, so don't invent work.
