---
name: busy
description: Mark days or hours when the student can't attend, see what would move, and save it after a yes
argument-hint: "[dates]"
allowed-tools: Bash(./study busy *) Bash(./study calendar)
---

When: $ARGUMENTS

1. Turn the words into dates and hours. If the day isn't clear, ask. If there is no reason, ask for one: overtime, travel, illness, family or other. A note is optional.
2. Run it without `--yes`, which only shows the preview:

```
./study busy 2027-01-21 --reason travel
./study busy 2027-02-22 2027-02-24 --reason family --note "Cebu"
./study busy 2027-01-14 --hours 18:00-22:00 --repeat-until 2027-02-25 --reason overtime
```

3. Show which classes and deadlines move and to when, if an exam moves, if an emergency is used, and if the term ends later. To pick another free slot, they use the calendar page.
4. Ask "Save this?". Only after a yes, run the same command with `--yes`.
5. The calendar file has changed. `./study calendar --open` imports it, and they choose the calendar named Study.

Take it back with `./study busy undo <id>`. "Free after all" is `./study busy free <id>`. The IDs are in `./study busy list`.
