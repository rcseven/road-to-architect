# Red flags

Code that looks fine in a review and hurts in production. This list belongs to you.

It starts with 13 names. When we reach the topic, you write why it hurts and how to fix it, in your own words, and I correct it. /audit-ai adds new ones when you miss something.

## 1. A promise nobody awaits

Comes up around: week 2

- **Why it hurts:**
- **The fix:**
- **Where I saw it:**

## 2. `await` inside a loop

Comes up around: week 2

- **Why it hurts:**
- **The fix:**
- **Where I saw it:**

## 3. `Promise.all` without a limit

Comes up around: week 2

- **Why it hurts:**
- **The fix:**
- **Where I saw it:**

## 4. Sync file or crypto calls in a request

Comes up around: week 1

- **Why it hurts:**
- **The fix:**
- **Where I saw it:**

## 5. A call without a timeout

Comes up around: week 9

- **Why it hurts:**
- **The fix:**
- **Where I saw it:**

## 6. An error that is caught and then ignored

Comes up around: week 2

- **Why it hurts:**
- **The fix:**
- **Where I saw it:**

## 7. Caches and listeners that only grow

Comes up around: week 3

- **Why it hurts:**
- **The fix:**
- **Where I saw it:**

## 8. A regular expression that gets slow on some input

Comes up around: Term 2

- **Why it hurts:**
- **The fix:**
- **Where I saw it:**

## 9. `any`, and `as` that hides a mistake

Comes up around: week 5

- **Why it hurts:**
- **The fix:**
- **Where I saw it:**

## 10. Trusting request data because it has a type

Comes up around: week 7

- **Why it hurts:**
- **The fix:**
- **Where I saw it:**

## 11. SQL built from strings

Comes up around: Term 2

- **Why it hurts:**
- **The fix:**
- **Where I saw it:**

## 12. Secrets in logs

Comes up around: Term 2

- **Why it hurts:**
- **The fix:**
- **Where I saw it:**

## 13. A package added without checking it

Comes up around: week 4

- **Why it hurts:**
- **The fix:**
- **Where I saw it:**
