<p align="center">
	<img src="assets/banner.svg" alt="Road to Architect: a road that climbs from fullstack engineer to architect, past Node, databases, networking, Linux, security, DevOps and AI agents" width="100%">
</p>

<p align="center">
	<a href="#why-this-repo-exists">Why</a> ·
	<a href="#how-it-works">How it works</a> ·
	<a href="#the-curriculum">Curriculum</a> ·
	<a href="#the-roadmap">Roadmap</a> ·
	<a href="#term-1">Term 1</a> ·
	<a href="#how-i-prove-it">Proof</a> ·
	<a href="#whats-in-this-repo">Files</a>
</p>

I'm a fullstack engineer, and I want to become a systems architect with security as my lead role. This repo is the school I built to get there: a curriculum, a timetable, exams with real grades, and Claude Code as my professor and examiner.

| 12 tracks | 228 topics | 12 terms | 8 to 9 hours a week |
| :---: | :---: | :---: | :---: |
| from Node to leadership | plus 48 parked for later | January 2027 to October 2029 | next to a full-time job |

## Why this repo exists

AI can already write the config and the code. **I want to be the person who can judge it, debug it, secure it and own the decision.**

I already build with tools like Node, MongoDB and Docker. Now I want to know how they work inside, and how to choose the right design for each project. So this course is built around four things:

- **First principles.** For every topic: why it exists, how it works underneath, when not to use it, and how it fails.
- **Trade-offs.** Every design needs an alternative, and a reason why I rejected it.
- **Debugging.** I repair broken systems from their symptoms, like in a real incident.
- **Catching AI mistakes.** I review AI-written code and designs that have flaws planted in them.

By the end, I want to design a system, defend it in front of a principal engineer, attack it, run it, and explain its cost to a boss who isn't technical.

## How it works

```mermaid
flowchart LR
    L["Lesson<br/>one idea at a time"] --> W["Workshop<br/>I type everything"]
    W --> Q["Saturday quiz"]
    Q --> G["Graded lab"]
    G --> M["My level goes up"]
    M --> N["The next topics open"]
    N --> L
    L --> C["Review cards<br/>after 1, 3, 7, 16, 35, 90 days"]

    classDef learn fill:#2563eb,stroke:#1e40af,color:#ffffff
    classDef test fill:#c2410c,stroke:#9a3412,color:#ffffff
    classDef win fill:#15803d,stroke:#166534,color:#ffffff
    class L,W,C learn
    class Q,G test
    class M,N win
```

**The professor doesn't do my work.** When I'm stuck, I get a question, then a concept to look up, then a partial example. A full answer comes only after I've tried, and then I have to do that topic again alone.

**A normal week**

| Day | What I do |
| --- | --- |
| Monday to Friday | 15 minutes of review cards |
| Monday and Tuesday | Main subject: lesson, then workshop |
| Wednesday | Side subject |
| Thursday | Interview preparation |
| Friday | Free, or catching up |
| Saturday | Quiz, then a graded lab |
| Sunday | Rest. No class, no deadline, no reminder |

A term has 12 weeks. Weeks 6 and 11 are for exams, and week 12 is a break.

## The curriculum

Each track ends with something I have to build, fix or defend. They are listed in the order I start them, and the last three don't follow that order: two run through the whole course, and one is parked.

| Track | Topics | When | How I prove it |
| --- | :---: | --- | --- |
| **Node.js and TypeScript** | 30 | Terms 1 to 3 | Find every cause of a slow, leaking API with a profiler, fix it, and show the load test numbers |
| **Databases and SQL** | 32 | Terms 1 to 3 | Design a database from a vague brief, load 10 million rows, change it without downtime, restore it from a backup |
| **System design** | 24 | Terms 1 to 5 | Design one product for 100, 100 thousand and 10 million users, with a decision record for every change |
| **Networking** | 24 | Terms 3 and 4 | Write a small load balancer in Node, then capture one HTTPS request and explain every step |
| **Linux and server security** | 26 | Terms 4 and 5 | Harden a fresh Ubuntu server, justify each change, then recover it after it breaks |
| **Security** (my lead role) | 22 | Terms 5 to 7 | Threat-model my own project, attack it locally, fix it, and write the report |
| **LLMs, agents and local AI** | 20 | Terms 5 to 9 | Build an agent from scratch without a framework, and prove with evals that it works |
| **DevOps** | 13 | Terms 7 and 8 | Commit to production with tests, rollback, alerts and a runbook |
| **ML and computer vision** | 7 | From Term 9 | The basics on my Mac, up to a tiny GPT. Computer vision is parked |
| **Interview preparation** | 19 | Every term | Pass a full four-round mock loop in one week, with a "hire" in every round |
| **Technical leadership** | 11 | Alongside | Defend a 12-month IT and engineering plan for a fictional company of 50 people |
| **Cloud** | parked | Fits best after Term 5 | Deploy with Terraform, destroy it, rebuild it, and be ready for the AWS associate exam |

The "When" column shows the main stretch. Advanced topics come back in Terms 9 to 12.

**Why some topics are parked.** The course is free and runs on my Mac first. Cloud labs, GPU work and paid API credits wait until I have the budget. A few advanced topics are parked because a security lead needs them less.

### Every topic

Open a track to see its modules, from fundamentals to advanced. [curriculum.json](curriculum.json) is the source, with hours and target levels.

<details>
<summary><b>Node.js and TypeScript in depth</b> (30 topics, 2 parked)</summary>

- **How Node runs code**: Call stack and heap; The event loop; Promises, microtasks and timers; Errors in async code; Closures; What can change while your code waits; Prototypes and this; ESM and CommonJS; npm, lockfiles and checking a package
- **TypeScript**: Types and strict mode; Narrowing, unions and unknown; Generics; Checking data where it enters
- **Inside Node**: libuv, the thread pool and what never uses it; One HTTP request, from socket to response; Buffers and encodings; Streams and backpressure; Worker threads, cluster and child processes
- **Node services in production**: Project structure and configuration; Error handling for a whole service; Tests at the right level; Structured logs and request IDs; Timeouts, cancellation and retries; Node security: input, secrets, dependencies; Review and improve my own course app
- **Selected advanced Node**: CPU profiling and event loop lag; Garbage collection and memory leaks; Graceful shutdown; AsyncLocalStorage; When not to use Node
- **More advanced TypeScript** *(parked: cut for the Security lead role)*: Conditional, mapped and template types; Monorepos

</details>

<details>
<summary><b>Databases and SQL</b> (32 topics, 4 parked)</summary>

- **SQL from zero**: Tables, rows, columns and keys; SELECT and choosing columns; WHERE, ORDER BY and LIMIT; NULL and its surprises; Inner joins; LEFT JOIN and missing rows; GROUP BY, HAVING and aggregates; Subqueries, EXISTS and set operations
- **Relational design**: Constraints that protect the data; Data types, money and time zones; One-to-many and many-to-many; Normalization: 1NF, 2NF, 3NF, BCNF; From requirements to an entity diagram
- **Indexes and slow queries**: How a B-tree index works; Composite, partial and covering indexes; Reading EXPLAIN ANALYZE; Window functions; CTEs and recursion; N+1 queries, and ORM or SQL
- **Transactions and safe changes**: Transactions and ACID; Isolation levels and lost updates; Locks and deadlocks; Changing a busy table without downtime; Connection pools; When to denormalize, and JSONB; Redesign my course app in PostgreSQL
- **Databases in production, MongoDB and PostgreSQL**: Backups and timed restore tests; Least-privilege users and row security; Incident practice: locks, disk, slow queries; MVCC and vacuum; Replication and point-in-time recovery; Multi-tenant design
- **More database topics** *(parked: cut for the Security lead role)*: B-tree and LSM storage; Partitioning and sharding; Analytics databases; Vector search

</details>

<details>
<summary><b>System design</b> (24 topics, 2 parked)</summary>

- **Small systems**: Coupling and cohesion; SOLID, and when to ignore it; A modular monolith, and who owns which data; API design; Safe retries and idempotency; Slow work in the background; Login with sessions and tokens; Choosing a database; Load estimates in your head
- **Medium systems**: Caching, and what goes stale; Queues, and what happens after a crash; Keeping two systems in agreement; Replication and reading old data; SLOs: how good is good enough; Capacity and cost estimates; Testing strategy for a system; Scaling out, state and load balancing; Choosing a technology, with a decision record; Live updates: polling, events or WebSocket; The hazard-alert system, medium size
- **Selected large-system topics**: Partitioning and hot keys; Consistency and consensus; Disaster recovery and multi-region; Microservices, and what they cost
- **More large-system topics** *(parked: cut for the Security lead role)*: Sagas and event-driven design; Moving a live system to a new design

</details>

<details>
<summary><b>Networking</b> (24 topics, 1 parked)</summary>

- **What happens when I open a page**: The whole path, from URL to page; IP addresses, subnets and routing at home; Ports, sockets and listening addresses; TCP: connections, order and loss; DNS; TLS: what it protects, and what it does not; NAT, private networks and port forwarding; HTTP headers, cookies and status codes; CORS and the same-origin rule
- **Traffic between systems**: Certificates and trust chains; HTTP/1.1, HTTP/2 and HTTP/3; REST, GraphQL, gRPC and WebSocket; Reverse proxies, 502 and 504; Load balancing at layer 4 and layer 7; CDN and HTTP caching; VPN and private access; Reading a packet capture; Build a small load balancer in Node
- **Advanced networking**: Mutual TLS; Zero trust; Rate limiting and DDoS; Routing and BGP basics; Packet analysis of an attack; RTSP and WebRTC
- **Cloud networks** *(parked: needs a cloud account)*: Cloud network design

</details>

<details>
<summary><b>Linux and server security</b> (26 topics)</summary>

- **Linux basics**: Filesystem and paths; Users, groups and permissions; Pipes and text tools; Processes and signals; SSH and keys; Packages and updates; systemd services; Logs and journalctl; Bash scripts that fail safely
- **Running a server**: Disks, LVM and full filesystems; ip, ss, dig and tcpdump; Firewalls; Timers and cron; Performance triage in the first five minutes; Namespaces and cgroups: how Docker really works; A safe SSH server; Repairing a server that does not start
- **Hardening and incidents**: CIS hardening; AppArmor and SELinux; auditd; Capabilities; strace; eBPF; Kernel settings that matter; Server backup and restore; Incident response on a server

</details>

<details>
<summary><b>Security</b> (22 topics, 1 parked)</summary>

- **Thinking like an attacker**: Threat modelling; OWASP Top 10; Authentication and authorization; Hashing, encryption and signatures; Storing passwords; Review the login of my course app
- **Attacking and defending web apps**: Session attacks and defences; OAuth and OIDC; JWT, and how it goes wrong; Injection labs; XSS, CSRF and SSRF labs; Broken access control labs; Secrets; Container security; Dependencies and known holes; Attack my own project and write the report
- **Security architecture**: Detection and alerts; Security incident response; Security architecture; Data Privacy Act and CCTV; Policies, risk and audits; Security review of the whole project
- **Cloud security** *(parked: needs a cloud account)*: Cloud security basics

</details>

<details>
<summary><b>LLMs, agents and local AI</b> (20 topics, 8 parked)</summary>

- **How a language model works**: Tokens, and a tiny tokenizer; Embeddings; Attention, parameters and the KV cache; Temperature, top-p, and why models make things up; Training, fine-tuning and inference; Prompts and structured output; Tool calling; Local models: formats and quantization; Which model fits on which machine; Cost per request
- **Building agents**: An agent loop in 100 lines; Evals; Context engineering and memory; Finding knowledge: RAG, search or a long context; MCP: write a server; Skills, hooks and subagents; Guardrails and human approval; Attack my own agent; Tracing an agent; The hazard-alert assistant, on a local model
- **The Claude API and larger agents** *(parked: needs paid API credits)*: The Claude API: caching, batching, limits; Claude and a local model on the same evals; Several agents together, and when one is better; Agents that run for hours; AI policy and model choice for a company
- **Serving and tuning on NVIDIA** *(parked: needs an NVIDIA GPU)*: Serving many users with vLLM; Fine-tuning with LoRA; Buy, rent or API: servers for 50 people

</details>

<details>
<summary><b>DevOps</b> (13 topics, 2 parked)</summary>

- **From commit to container**: Git in depth; Docker in depth; Several containers together; CI pipelines; Deploying, and rolling back
- **Running it for real**: Kubernetes basics; My project on Kubernetes; Infrastructure as code, on my own machine; Metrics; Central logs; Traces; Alerts and runbooks; Supply chain security
- **Advanced DevOps** *(parked: cut for the Security lead role)*: GitOps; SRE practice and error budgets

</details>

<details>
<summary><b>ML and computer vision</b> (7 topics, 11 parked)</summary>

- **ML basics on the Mac**: Regression, and learning from an error; Classification; Training, validation and test data; Overfitting; Precision, recall and the cost of a mistake; Backpropagation from scratch; A tiny GPT
- **Computer vision** *(parked: needs an NVIDIA GPU)*: PyTorch; CNNs and transfer learning; Labelling, and OpenCV; Detection: IoU, NMS and mAP; Training YOLO, and its licence; CUDA and VRAM
- **Vision in production** *(parked: needs an NVIDIA GPU)*: Vision transformers and segmentation; Tracking and error analysis; Quantization, ONNX and TensorRT; Many video streams at once; Drift and MLOps

</details>

<details>
<summary><b>Interview preparation</b> (19 topics)</summary>

- **Interview basics**: CV, LinkedIn and GitHub; Coding patterns: arrays and hash maps; Coding patterns: two pointers and sliding window; Coding patterns: stacks, queues and intervals; Stories in STAR format; How to structure a system design answer; A portfolio piece from my own project
- **Interview practice**: Coding patterns: trees and graphs; Live coding in TypeScript, Node, React and SQL; Reading and debugging unfamiliar code; Take-home projects; Medium system design rounds; Rounds with AI tools, and without; How a company really interviews
- **Senior interviews**: Senior and architect system design; Security and DevOps scenarios; Leadership questions; Salary, relocation and offers; A full four-round mock loop

</details>

<details>
<summary><b>Technical leadership</b> (11 topics)</summary>

- **Explaining decisions**: A one-page decision memo; Estimating and prioritising; Useful code and design reviews
- **Choosing and planning**: Build or buy, and the total cost; Vendors and licences; A risk register; IT policies, access and continuity
- **Leading a department**: Strategy, roadmap and budget; Hiring and team structure; Incident command; A 12-month plan for a company of 50

</details>

<details>
<summary><b>Cloud</b> (17 parked)</summary>

- **Cloud basics on AWS** *(parked: needs a cloud account)*: Shared responsibility, regions and billing; IAM; Compute; Storage; Networks
- **Building on AWS** *(parked: needs a cloud account)*: Put my course app online; Managed databases; Autoscaling and load balancers; Serverless; Containers in the cloud; Terraform; AWS Solutions Architect Associate
- **Cloud at company size** *(parked: needs a cloud account)*: Multi-account setup; Disaster recovery in the cloud; Cost control; Cloud security services; The same small system on Azure and Google Cloud

</details>

### One project through the whole course

I build one system and let it grow with me: a **live video hazard-alert system**. It uses only public or generated video.

| Stage | What it becomes |
| --- | --- |
| 1. Small | One Linux VM, one simulated camera stream, one Node API, one database, one dashboard |
| 2. Medium | Several streams, a queue, workers, a load balancer, CI/CD and monitoring |
| 3. Large | Cloud deployment, Kubernetes, failover, a threat model, load tests and a cost report |
| 4. Smart | My own trained detector replaces the simple one from stage 1 |
| 5. Agentic | An assistant that reads alerts, looks up safety rules and drafts reports. A human approves everything it sends |

The cloud part of stage 3 and all of stage 4 wait for the parked tracks.

## The roadmap

| Terms | Main subject | Side subject | Ends about |
| :---: | --- | --- | --- |
| **1** | Node, TypeScript and small systems | SQL from zero | March 2027 |
| **2 to 3** | Node in depth, then databases and SQL | SQL basics, then bigger system design | September 2027 |
| **3 to 4** | Networking | Bigger system design | December 2027 |
| **4 to 5** | Linux | Bigger system design | February 2028 |
| **5 to 7** | Security | LLM basics on local models | August 2028 |
| **7 to 8** | DevOps | LLM basics on local models | November 2028 |
| **9** | AI agents on local models | ML basics | January 2029 |
| **9 to 12** | Advanced Linux, networking and security | ML basics, then selected advanced topics | October 2029 |

Interview preparation runs next to all of them. The dates are estimates, and the plan changes with my real pace.

## Term 1

**4 January to 28 March 2027.** The first three weeks are about timing: what happens while something is still running, or after a crash.

| Week | Node and system design | SQL |
| :---: | --- | --- |
| 1 | How code runs: call stack, heap, event loop | Tables, keys and the first SELECT |
| 2 | Promises, timers and errors in async code | WHERE, ORDER BY and NULL |
| 3 | Closures, and what can happen while code waits | Inner joins |
| 4 | Prototypes, modules, npm and lockfiles | Graded lab: queries with joins |
| 5 | TypeScript: types, narrowing, strict mode | LEFT JOIN and GROUP BY |
| **6** | **Midterm** | **Midterm** |
| 7 | Generics, and checking data where it enters | Constraints |
| 8 | Coupling, SOLID, and who owns which data | Graded lab: stop a double booking |
| 9 | API design, safe retries, background work | Normalization |
| 10 | Login, and choosing a database | From requirements to an entity diagram |
| **11** | **Final** | **Final** |
| 12 | Break | Break |

Thursdays are for interview preparation, with mock interviews in weeks 4, 9 and 11. [course-plan.md](course-plan.md) has the full plan, with every quiz, lab and deadline.

## How I prove it

**A level says what I can do in one topic.** It goes up only with evidence.

| Level | Meaning | Evidence |
| :---: | --- | --- |
| 0 | Not started | None |
| 1 | I can explain it | I taught it back in my own words |
| 2 | I can do it with help | Lab passed with hints |
| 3 | I can do it alone | Lab passed without hints |
| 4 | I can fix it when it breaks | Break-fix exercise passed |
| 5 | I can design with it and defend it | Design review passed |

**A grade says whether I pass the subject.** I need all three:

- 75 of 100 or more in total. Nothing is rounded up, so 74.99 fails
- 75 or more on the hands-on half of the final
- Every graded lab handed in

**The grading is built so that nobody can be nice to me, including me:**

- The answer key is written and fingerprinted before I see the test. If it changes later, the test can't be scored.
- In quizzes, labs and exams, a script checks at least 60% of the points.
- Two separate graders score each open answer. They see only the question, the rubric and my answer.
- If they are more than 10 points of 100 apart, a third one joins and the middle score counts.
- Exams are timed, without notes, internet or AI tools, unless the exam says otherwise.
- I can appeal, but only with evidence, and the score can go down too.

[handbook.md](handbook.md) has every rule.

## The tools behind it

```mermaid
flowchart TB
    Me(("Me"))
    Me -->|"classes and labs"| CC["Claude Code<br/>professor and examiner"]
    Me -->|"quizzes, cards, calendar"| Web["Web app<br/>no AI inside"]
    Web -->|"open answers and appeals"| CC
    CC --> CLI["./study<br/>command line"]
    CLI --> Rules["Shared rules<br/>dates, scores, levels"]
    Web --> Rules
    Rules --> DB[("MongoDB<br/>on my Mac")]

    classDef person fill:#7c3aed,stroke:#5b21b6,color:#ffffff
    classDef ai fill:#c2410c,stroke:#9a3412,color:#ffffff
    classDef app fill:#2563eb,stroke:#1e40af,color:#ffffff
    classDef data fill:#15803d,stroke:#166534,color:#ffffff
    class Me person
    class CC ai
    class Web,CLI,Rules app
    class DB data
```

The AI teaches, but it never does the arithmetic. Every date, score and level comes from tested code.

| In Claude Code | What it does |
| --- | --- |
| `/today`, `/study`, `/recall` | See what is on, run the class, do the review cards that are due |
| `/breakfix` | An incident to solve. I get only the symptoms |
| `/audit-ai` | Find the planted flaws in AI-written code, config or design |
| `/arch` | Design a system from a vague requirement, then defend it |
| `/brief` | Write a one-page decision memo for a boss who isn't technical |
| `/exam`, `/submit`, `/appeal` | Take a test, hand in work, challenge a grade |
| `/mock` | A strict mock interview with a hire or no-hire verdict |
| `/progress`, `/replan` | See the report card, adjust the plan |

| In the terminal | What it does |
| --- | --- |
| `./study db start` | Start the study database |
| `./study web --open` | Open the web app |
| `./study status` | Where I am, in under 15 lines |
| `./study help` | Every command |

**If you cloned this:** `./study` needs Node 26 and the app in `campus/`, which has its own repository and isn't included here. The curriculum, the rules and the Claude Code skills are all readable without it.

## What's in this repo

| File or folder | What it is |
| --- | --- |
| [COURSE_PROMPT.md](COURSE_PROMPT.md) | The original idea in full. Everything else was built from it |
| [course-plan.md](course-plan.md) | The approved plan: timetable, Term 1 week by week, later terms |
| [curriculum.json](curriculum.json) | Every track, module and topic, with hours and target level |
| [handbook.md](handbook.md) | The rules for grades, deadlines, exams and attendance |
| [CLAUDE.md](CLAUDE.md) | The short rules that my professor follows in every session |
| [.claude/](.claude/) | The skills, the exam writer and the graders |
| [redflags.md](redflags.md) | Code that looks fine in a review and hurts in production |
| [glossary.md](glossary.md) | Every new term, in my own words |
| [resources.md](resources.md) | Links that were really opened and checked |
| [backlog.md](backlog.md) | Topics for later |
| [labs/](labs/) | Lab environments that run on my Mac |
| [grading/results/](grading/results/) | Graded work, with the reason for every lost point |
| [study-export.json](study-export.json) | A readable copy of my progress |
| [DEPLOY.md](DEPLOY.md) | How to run the app here, and move it to the cloud later |

Lessons, assignments, design documents and notes get their own folders as I reach them. Lessons aren't written in advance, because each one builds on my latest results.

## Ground rules

- **Attacks only on my own lab** or on sites made for it. Never on anyone else's systems.
- **Linux labs run in a throwaway VM,** never on the Mac itself.
- **No secrets and no work code** in this folder, ever.
- **Sleep and family come before the course.** If it gets too much, the plan gets lighter.
