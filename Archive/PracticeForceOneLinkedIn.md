# PracticeForceOne LinkedIn Article Series

Review date: 2026-06-05
Last updated: 2026-06-05

## Building With AI Agents " A Real Story From the Trenches

Eight articles documenting how I'm orchestrating Claude, Codex, and memory
files to run up to four concurrent AI agents building a fully functional
Revenue Cycle Management application with EHR integration " my target
application, being built toward commercial deployment. This is not theory.
Every concept here is live in a real codebase, build 950+, running on GCP
Cloud Run.


## Introduction (Publish First)

**I'm going to share something that took me 30 years to learn " and six months of failure to prove.**

I started writing software when C++ was the language serious developers used
for serious work. Multi-tiered development teams. Strict architectural layers.
Every component designed, reviewed, and built by hand. I was good at it. I led
teams. I built frameworks. I shipped production software for enterprises.

And then AI coding assistants showed up, and I did what a lot of experienced
developers did: I tried them, watched them hallucinate, rolled my eyes, and
went back to work.

That was the wrong call. But also not entirely wrong " the tools weren't ready
yet. The workflow wasn't figured out yet. And most of what gets written about
AI-assisted development is written by people who have never shipped a production
system under real constraints.

So let me tell you what I actually learned.


**The failure that started everything.**

My first real attempt at AI-assisted development was with ChatGPT in the GPT-5
era. I brought it to a real project " PracticeForceOne, a Revenue Cycle
Management system with EHR integration I'm building toward commercial
deployment, running on GCP Cloud Run, with real RCM functions and a real
database.

It failed. Spectacularly.

The hallucinations were relentless. Methods that didn't exist. APIs that were
invented. Compilation errors that were hard to diagnose because the model
delivered wrong answers with the same confident tone as right ones. I spent
more time unwinding AI mistakes than I saved.

But the failure taught me something precise: it wasn't that AI couldn't help.
It was that the feedback loop was broken and the scaffolding was missing. Fix
those two things and the picture changes completely.


**What I built instead.**

Today I'm running four concurrent AI agents " Claude and Codex " on the same
codebase. Each agent owns a lane. Each agent reads from shared memory files
that survive between sessions. Each agent operates inside a proprietary
XML-driven framework called JAC that I've spent years building, which turns
out to be nearly ideal for AI-assisted development.

Build 950+. Deployed. Health check green. Four agents, no merge disasters.

And here is the part that still surprises me when I step back and look at it:
**the agents keep working when I'm not there.**

Not in a "I'll check on it later" way. In a "I came back the next morning and
there were new commits, a new build number, and a passing health check" way.
The system " JAC's structured architecture, the memory files, the lane
ownership, the CI/CD pipeline, the feedback loop " produces agents that can
run autonomously through complete cycles of development, compilation, error
correction, deployment, and verification. Without me at the keyboard.

That is the real promise of what I'm going to describe in this series.

This is not theory. I didn't read about this approach in a paper or a blog
post. I built it under pressure, with a real application, and I can show
every commit that proves it works.


**What this series covers.**

Over the next eight articles I'm going to share exactly how this system works:

- **Article 1:** Why I stopped coding alone the origin story, the GPT-5
 failure, and the shift from "AI assistant" to "agent team"
- **Article 2:** Why I built my own framework how JAC gives AI agents
 structure, consistency, and compile-time rails
- **Article 3:** Memory files solving the cold-start problem so agents don't
 have to re-derive everything each session
- **Article 4:** Agent lanes the ownership model that keeps multiple agents
 from stepping on each other
- **Article 5:** Claude + Codex why the models are not interchangeable and
 how I split the work
- **Article 6:** What "done" looks like the build, health-check, validation,
 and handoff discipline that keeps agents honest
- **Article 7:** The feedback loop why the bottleneck is how fast you can
 prove whether the agent's work actually runs
- **Article 8:** Where do we go from here? a recap of the operating model and
 what comes next for AI agent development

No hype. No demos. Just what it actually took.


**A note on where I am.**

I'm currently open to new opportunities. After 30 years of building serious
software " and now running a proven AI orchestration approach on a real RCM codebase "
I'm looking for the next ambitious challenge.

If you're building something real and need someone who has done this at the
architecture level, not just the prompt level, I'd welcome the conversation.


*Follow along. Share if you know someone who is trying to figure out how to
make AI development actually work " not the demo version, the production version.*

**First up " Article 1: Why I Stopped Coding Alone.**
The full origin story: 30 years of C++, a GPT-5 disaster, and the moment
everything changed.

\#AI \#SoftwareEngineering \#AgentOrchestration \#Claude \#Codex \#JAC \#BuildingInPublic \#MedicalBilling \#SoftwareArchitecture \#OpenToWork


## Author Context (reference throughout the series)

Started with ChatGPT/GPT-5. Failed. Too many hallucinations, too many
compilation errors. Moved to Claude + Codex with a file-based orchestration
layer. Now running four named agents (Agent1: Calendar, Agent2: Kanban,
Agent3: Script Builder, Agent4: content) building PracticeForceOne " a
Revenue Cycle Management system with EHR integration, being built toward
commercial deployment.

The two hard prerequisites: (1) the right scaffolding around the model, and
(2) a fast feedback loop " small increments, compile, check errors, auto-deploy.
Without both, AI-assisted development is slower than doing it yourself.

The payoff when both are in place: long-running autonomous agents that keep
producing working, deployed software when the developer isn't available.

CLI launch commands are covered in Article 7 (the startup sequence article),
where they belong " not in the intro.


## Article 1: Why I Stopped Coding Alone (And Started Running an AI Agent Team)

I've been writing software for 30 years.

For a lot of those years, I was hammering out C++ on multi-tiered development
teams. The kind of work where you knew every layer " the low-level memory
management, the middleware, the UI, the database " and where being productive
meant holding a huge amount of context in your head at once. I loved that work.
I was good at it. And I was the bottleneck.

Every feature, every bug fix, every architecture decision flowed through me.
I got faster over the decades, but the ceiling was always the same: one person,
one keyboard, one context window.

There are a lot of seasoned professionals who know exactly what I'm describing.
You built real systems. You led real teams. You know the difference between
code that looks right and code that actually works under load. And you're
probably skeptical " reasonably " about whether AI tools can actually help
someone with that background, or whether they're just going to generate
plausible-looking garbage that you have to fix.

Here's my honest answer: I can develop faster with AI assistance than doing it
all myself. That's not a claim I make lightly, and it didn't come easily. It
came through failure, iteration, and a real target application built to
commercial standards as a proving ground. This series is that success story "
what I tried, what failed, what works, and exactly how I built a system that
actually delivers.

I didn't get here in a straight line. I got here through a disaster.


**It started with ChatGPT.**

Like a lot of developers, I jumped in early. GPT-5 was generating a lot of
excitement and I wanted to see what it could do with real production code.

The answer: not much. At least not reliably.

The hallucinations were relentless. Code that looked completely plausible but
called methods that didn't exist. APIs that were invented whole-cloth. Class
names that were close enough to real ones that you'd spend twenty minutes
convinced it was your environment before you realized the model had just made
them up. Compilation failures that were hard to diagnose because the model
delivered everything with the same confident tone " whether it was right or
completely fabricated.

I spent more time chasing down AI-invented imports than I saved. It felt like
pair programming with a very enthusiastic junior who had never actually run
the code and didn't know they didn't know things.

I walked away from that experiment with a clear bar: any AI tool I committed
to had to actually compile, actually run, and " critically " actually know
when it didn't know something. That bar is higher than it sounds.


**Then I tried Claude and Codex. And something was different.**

Not perfect. Not magic. But different enough to matter.

The code compiled. When it didn't, the error messages were useful. When the
model was uncertain, it said so rather than confidently generating garbage.
That honesty " that epistemic humility " turned out to be worth more than raw
capability. I could work with a tool that told me it wasn't sure. I couldn't
work with one that was always sure and frequently wrong.

But I noticed something else quickly: even a capable, honest AI agent still
hits a wall when it has to hold too much context. One agent doing everything "
architecture decisions, feature implementation, bug fixes, documentation, CI/CD
coordination " runs into context window limits and session continuity problems.
Every new session started cold. Decisions made yesterday had to be re-explained
today.

That's when the model shifted in my head. Not "how do I use AI to code faster?"
but "how do I build a team of AI agents that can work in parallel without
stepping on each other?"


**The application that became the proving ground.**

PracticeForceOne is a Revenue Cycle Management system with EHR integration "
my target application, the one I'm building toward commercial deployment. It
runs on GCP Cloud Run. It handles appointment scheduling, clinical encounters,
insurance claims, eligibility verification, and the full workflow from patient
arrival to claim submission.

It's not a toy project and it's not a demo. It has real schemas, real RCM
functions, real EHR integration points, and a real CI/CD pipeline. The
difference between this and a tutorial project is that every feature is being
built to the standard it would need to meet in a commercial system. If
AI-assisted development was going to work for me, it had to work here " at
that standard.

And it does " at build 950+, with four concurrent agents each owning a lane:

- **Agent1** owns Calendar and provider scheduling.
- **Agent2** owns the Kanban workflow command center.
- **Agent3** owns the Script Builder tool.
- **Agent4** owns cross-cutting concerns and content (including this series).

Each agent knows who it is. Each agent knows what it owns. Each agent has
access to the same memory files so context survives between sessions. And
each agent operates under a discipline that was hard-won from the GPT-5
failure: small increments, compile immediately, auto-deploy, verify live.


**Why version tracking matters.**

When I say "build 950," that's not just a number. It's proof.

Every deploy increments the build counter. Every deploy runs a health check.
Agents don't declare victory when the code looks right " they declare victory
when the build number increments and `/api/health` returns clean. That number
is the difference between "we think this works" and "we know this works."

That discipline " concrete, verifiable, incremental proof " is what separates
productive AI-assisted development from the experience most people have when
they first try it and give up.


**The shift that changed everything.**

I'm not a faster coder now. I'm an architect with a team.

The mental shift from "me using AI to write code" to "me directing agents who
work in parallel lanes" is the most significant productivity change I've
experienced in 30 years. It took failure, iteration, and a real application as
a proving ground to get here.

The next seven articles in this series will go deep on each part of that system:
the JAC architecture, memory files, lane ownership, Claude vs Codex, the deploy discipline, the
startup sequence, and the feedback loop that makes all of it work.

Follow along if you're building something real and want to see how this
actually works " not the demo version, the production version.


*What's your experience been with AI coding assistants? The good, the bad, and
the hallucinated? Drop it in the comments " I'd genuinely like to know where
you are in this journey.*

**Next in the series " Article 2: Why I Built My Own Framework (And Why the AI Loves It).**
Before the agents, there was JAC " a proprietary XML-driven architecture I've
spent years building. It turns out it's also the perfect foundation for AI-assisted
development. Here's why.


*I'm currently open to new opportunities " particularly roles where I can bring
this kind of AI-orchestrated development approach to ambitious engineering
challenges. If that sounds interesting, let's connect.*

\#AI \#SoftwareEngineering \#AgentOrchestration \#Claude \#Codex \#BuildingInPublic \#MedicalBilling \#ProductDevelopment \#OpenToWork


## Article 2: Why I Built My Own Framework (And Why the AI Loves It)

I've spent years building JAC " the Java Architects Companion.

Most developers who hear that react one of two ways. Either: "why would you
build your own framework when there are so many good ones available?" Or:
"I've thought about doing that but never committed to it." Both reactions
are reasonable. Here's the answer to the first question, and why the answer
also turns out to be the reason my AI agents work as well as they do.


**What JAC is " and the analogy that explains it instantly.**

If you wrote C++ in the enterprise era, you probably worked with embedded SQL.
You wrote C++ code with SQL statements embedded directly in it " not in a
separate config file, not called through a generic string API, but right there
in the source file alongside the rest of the logic. A pre-compiler ran first,
found the embedded SQL, validated it against the database schema, and transformed
it into standard C++ that the regular compiler could then build.

JAC is that pattern, applied to Java and XML.

I write Java with embedded XML. XML statements live directly in the `.script`
source files alongside the Java code. A JAC pre-compiler runs first " it finds
the embedded XML, validates it against XML schemas, and transforms the whole
thing into a standard Java source file. That Java file then compiles with an
ordinary Java compiler. Two-stage compilation, just like embedded SQL. One
tightly integrated source format, two separate compilation steps.

This is not a framework you configure at runtime. It is a pre-compilation
system. By the time the JVM sees the code, the XML is gone " transformed into
type-safe, pattern-consistent Java. The same way embedded SQL gave C++ programs
compile-time query validation and tight integration between application logic
and data access, embedded XML gives JAC programs compile-time architecture
validation and tight integration between Java logic and every layer the
application touches.

The specific things JAC generates from embedded XML:

- **DDL** " database schema definitions, table creation scripts, indexes,
 constraints. Describe the data model in XML; JAC generates the SQL to build it.
- **SQL** " data access operations. Inserts, updates, deletes, selects " all
 generated from XML specifications that describe what the operation does, not
 how to write it.
- **Service tier** " the Java objects that represent your data (JEOs " Java
 Entity Objects), the CRUD operations that operate on them, the data access
 patterns your application uses. Generated, consistent, and always in sync
 with the schema.
- **Other architectural components** " anything that follows a pattern can be
 expressed in XML and generated. The framework is extensible by design.

The CI/CD pipeline is XML-driven as well " configurable XML describes what to
build, in what order, with what dependencies. JAC drives the generators and
compilers the way a traditional MAKE file drives a C++ build. Except the
"source files" are XML specifications and the "output" is a complete,
consistent, compilable Java application.


**The YACC parallel " a generator that gets out of the way.**

There is another analogy that captures something the embedded SQL comparison
doesn't fully convey.

YACC " Yet Another Compiler Compiler " is a tool most computer science students
encounter and most production engineers have actually used. You give YACC a
grammar specification. YACC generates a C parser. You compile that parser. You
ship that parser. YACC is nowhere in the deployed binary. It did its job at
generation time and stepped aside. The output is completely self-contained,
completely detached from the tool that produced it.

JAC works exactly the same way.

You configure your application in JAC " XML specifications describing the
schema, the data operations, the service objects, the application structure.
JAC runs its generators. Out comes the application code: Java, or in earlier
years, thousands of lines of C++. You compile that code. You deploy it. JAC
is not there at runtime. There is no JAC runtime dependency, no JAC library
in the deployed artifact, no JAC process running alongside the application.

The generated application is completely detached from JAC itself.

This matters more than it might seem. Most modern frameworks are runtime
dependencies " they have to be there when the application runs, they impose
their own lifecycle, they can break when they update. JAC imposes none of
that. The generated code runs on a standard JVM (or was compiled by a standard
C++ compiler, in earlier applications) with no awareness that JAC was ever
involved. You could hand the generated source to a developer who had never
heard of JAC and they could read it, build it, and maintain it.

Over the years I've used JAC to generate thousands of lines of C++ " complete
application components, structured and consistent, built from XML configurations
and deployed as standalone executables. The same generator approach that worked
for C++ carries forward to Java in PracticeForceOne. The language changes.
The principle doesn't.

What this means for AI-assisted development is significant: the AI agents work
with standard Java. They don't need to understand JAC to understand the generated
code. They need to understand JAC to modify the *source* of that code " the XML
specifications. But the generated artifacts are just Java. Readable, compilable,
debuggable Java. The pre-compiler handled the translation already.


**The advantages embedded SQL gave us " JAC gives us those.**

Senior developers who worked with embedded SQL remember what it unlocked:

*Compile-time validation.* The pre-compiler caught mismatches between your
query and the schema before the code ever ran. You didn't discover a column
name typo at 2am in production " you discovered it when you built.

*Tight coupling between logic and data.* The SQL wasn't a string floating
somewhere in a config file that could drift out of sync with the code that
consumed it. It was right there, validated at build time, guaranteed to match.

*Pattern consistency.* Every embedded SQL statement went through the same
pre-compiler. The output was consistent. You couldn't accidentally use a
different calling convention in file A than file B " the pre-compiler enforced
the pattern for you.

*No runtime parsing overhead.* By the time the compiled binary ran, the SQL
was already transformed. No runtime XML parsing, no reflection, no late binding.

JAC delivers all of this for the full application architecture " not just the
data access layer. The schema, the SQL, the service objects, the API endpoints:
all defined in embedded XML, all validated at pre-compile time, all generated
consistently, all guaranteed to stay in sync because they come from the same
source.


**Before 4GL. Before the generators. Before anyone was talking about this.**

Here is the part of the JAC story I don't say often enough: I built this before
fourth-generation languages and code generators were widely available. Before
the tools that do some version of this were commoditized, packaged, and marketed
as products. Before "low-code" was a category. Before "code generation" was a
conference track.

At the time, if you wanted something like JAC, you built it. There was no off-
the-shelf alternative that did what I needed at the architecture level I was
working at. So I built the pre-compiler. I built the generators. I built the
XML schema system. I built the CI/CD pipeline that drove it all. And I used it
to ship production software " C++ applications, then Java applications " for
clients who had no idea the code was generated, because the generated code was
indistinguishable from carefully hand-crafted code.

Which brings me to the question I've been asked more than once, and ask myself
more than I'd like to admit:

**Why didn't I commercialize it?**

Good question.

The honest answer is the one a lot of engineers who build pioneering tools give:
I was building software with it, not selling it. The tool was the means, not
the end. Every hour I spent on a client engagement was an hour I wasn't thinking
about productizing JAC. And by the time the market caught up to the idea "
by the time 4GL tools and code generators became a commercial category " the
window for a first-mover advantage had passed, and the tools I would have been
competing against had venture funding and marketing teams.

I don't say this with bitterness. I say it as a lesson. If you are sitting on
something you built that solves a real problem in a novel way " something you
use every day and take for granted because you built it yourself " ask the
question earlier than I did. The fact that it feels obvious to you is not
evidence that it isn't valuable. It's evidence that you've been living with the
problem long enough to have solved it.

The good news: JAC is more relevant now than it was when I built it. Because
now I have AI agents working with it, and the combination of a structured,
generated, pattern-consistent codebase and capable AI agents turns out to be
something nobody had fully designed for " including me.


**Why I built it instead of using an existing framework.**

The short answer: there wasn't one. Not at the architecture level I needed.

Later: consistency at scale, across time.

Frameworks come and go. APIs change. Libraries deprecate. An enterprise
application that lives for a decade will outlive multiple generations of the
frameworks it was built on. JAC is mine " I control it, I understand every
part of it, and it doesn't change underneath me when a third-party maintainer
decides to make a breaking change.

The longer answer: generated code is pattern-consistent in a way that
hand-written code never is. When three different developers implement three
similar data access operations over three years, you get three similar but
subtly different implementations. When JAC generates those operations from the
same XML template, you get three identical implementations. The pattern is
enforced at generation time, not at code review time.

Over years of development, that consistency compounds into something significant.
The codebase is predictable. A developer " or an AI agent " who understands the
pattern in one place understands it everywhere.


**Why the AI loves it.**

This is the part I didn't anticipate when I started integrating AI agents into
the PracticeForceOne workflow. JAC turns out to be a near-perfect architecture
for AI-assisted development, for reasons that weren't obvious until I was
actually running agents against it.

**Reason 1: The AI doesn't generate what JAC generates.**

One of the biggest failure modes in AI-assisted development is the agent
hallucinating a pattern that almost matches the codebase's existing pattern but
doesn't quite. In a hand-written codebase, those hallucinations are hard to
catch because the existing code itself has natural variation. In a JAC codebase,
generated code is always machine-consistent. The agent can't accidentally
introduce a slightly-wrong variant of a generated pattern " it's either correct
or it's obviously wrong.

The AI agents know: if it's generated code, modify the XML and regenerate.
Don't hand-edit the generated output. This rule is in `CLAUDE.md` where every
agent reads it at startup: *"Do not hand-edit generated data/*.script files
to fix schema behavior. Change XML and regenerate."*

**Reason 2: The CI/CD pipeline is self-describing " and always synced to GitHub.**

Because the build is XML-driven, an AI agent can read the build configuration
and understand what builds what. The dependency graph is explicit. The
generation order is documented. The compiler targets are named. An agent
working on a new feature can read the build XML, understand what it needs to
add, add it, and run the build " without reverse-engineering an implicit build
structure from Makefiles and shell scripts.

Critically, every meaningful increment is committed and pushed to the GitHub
repository before moving on. This is not optional housekeeping " it is the
coordination mechanism. All four agents read from the same repository. An
agent that pushes its work makes it visible to every other agent on the next
pull. An agent that doesn't push is working in an isolated bubble that will
eventually collide with someone else's changes.

The pattern is: make a scoped change, compile, verify, commit with a clear
message, push. The GitHub repository is the ground truth for what has
actually happened. Not the working tree. Not the agent's memory of what it
did last session. The commit log.

**Reason 3: Screenshot-based error capture closes the feedback loop automatically.**

When the JAC build encounters a compile error, it produces output. The AI agent
captures a screenshot of that output. It reads the error. It traces the error
back to its source " usually a mismatch between an XML specification and the
code that consumes the generated output. It fixes the source, not the generated
artifact. It runs the build again.

This loop " generate, compile, screenshot errors, fix source, regenerate,
compile again " is the feedback loop that makes the whole system work. The
screenshot step is crucial: the agent doesn't just read text output, it sees
exactly what a human developer would see, which means it catches formatting
and display issues that raw text parsing would miss.

**Reason 4: The architecture has clear layers that map cleanly to agent lanes.**

JAC enforces architectural boundaries through its generation model. The data
layer is generated. The service tier is generated. The HTTP router is the
one place where hand-written Java code lives alongside JAC-controlled
templates. An agent working in the router doesn't have to worry about
inadvertently breaking the data layer " the layers are generated separately
and the boundaries are enforced by the framework.

This is exactly the kind of structure that makes multi-agent lane ownership
work cleanly. Agents don't step on each other partly because of the AGENTS.md
coordination rules, and partly because JAC's architecture makes the layers
genuinely independent.


**The compounding advantage " and what it actually produces.**

The benefits of JAC compound with the benefits of AI assistance.

A consistent, generated codebase makes AI agents more reliable " less room
for hallucination, clearer patterns to follow, explicit architecture to
reason about. AI agents make JAC more productive " faster implementation of
new features, faster diagnosis of generation mismatches, automated error
recovery through the screenshot-compile loop.

But the sum of those parts is something I didn't fully anticipate when I
started putting them together: **long-running agents that keep producing
working software when I'm not available.**

Not "running in the background while I grab coffee." Running through complete
cycles " implement a feature, compile, capture screenshot output, diagnose and
fix errors, regenerate, compile again, deploy, verify the health check, commit,
push, move to the next increment " while I'm in a meeting, asleep, or away for
the weekend. I come back to new build numbers, new commits with clear messages,
and a passing health check. Work that happened without me at the keyboard.

That is what JAC's architecture makes possible that a less structured codebase
doesn't. The agents have enough guardrails " the generated patterns, the
compile-time validation, the CI/CD pipeline, the screenshot feedback loop "
that they can operate autonomously without going off the rails. The structure
isn't a constraint on the agents. It's what gives them the confidence to keep
moving.

Thirty years ago I started building JAC because I wanted consistency and
control. I didn't know I was also building the ideal foundation for an
AI-assisted development workflow. That's the thing about good architecture:
the benefits show up in ways you didn't anticipate.


*Are you working with a proprietary framework, a generated codebase, or a
more conventional hand-written structure? I'm curious whether others have
found that generated code interacts differently with AI agents than
hand-written code. My experience suggests it does " significantly.*

**Next in the series " Article 3: Memory Files Are Your Secret Weapon.**
The AI starts every session cold. Here's the file system I built so it
doesn't have to re-derive everything from scratch each time.


*I'm currently open to new opportunities " particularly where deep
architecture experience and AI-orchestrated development can both be put to
use. Let's connect.*

\#AI \#SoftwareEngineering \#AgentOrchestration \#CodeGeneration \#Java \#JAC \#BuildingInPublic \#SoftwareArchitecture \#OpenToWork


## Article 3: Memory Files Are Your Secret Weapon

Your AI agent forgets everything when the session ends.

This is the first problem every developer runs into when they try to do serious
work with an AI assistant. You spend twenty minutes getting the agent oriented "
the architecture, the constraints, the decisions already made, who owns what "
and then the session ends. Tomorrow you start over.

The solution isn't a smarter model. The solution is file-based continuity.


**The cold start problem.**

Every AI agent session starts cold. No memory of yesterday's conversation. No
memory of the decision you made last week about how to structure the database
schema. No memory of the architectural guardrail you added after the incident in
March. No memory of who you are, what you're building, or why.

If you're using AI just to generate a function here and there, this isn't a big
deal. You paste in the context each time, you get a response, you move on.

But if you're trying to run AI agents as a serious part of your development
workflow " agents that make real decisions, own real features, coordinate with
other agents " cold starts are crippling. The overhead of re-establishing
context eats all the time you were supposed to save.

The fix is simple. It just requires you to treat context as a first-class
artifact that lives in files, not in your head or in the chat history.


**The file system that runs my agents.**

Here's the exact structure I use. Each file has a job.

**`SOUL.md`** " identity and values. This is who the agent is. Not "you are a
helpful AI assistant." Something more specific: the operating principles, the
things the agent cares about, the voice it uses. Agents that know who they are
behave more consistently than agents that have to infer it from context.

**`USER.md`** " who they're helping. The human's role, priorities, working style,
what they care about, how they like to communicate. An agent that understands
you doesn't need to be told the same preferences twice.

**`memory/YYYY-MM-DD.md`** " daily logs. Raw notes of what happened in each
session: decisions made, blockers hit, things tried, things abandoned. These
are the equivalent of a developer's daily standup notes. They're not curated "
they're just written down before the session ends.

**`MEMORY.md`** " long-term curated memory. This is the distilled version. Every
few days, the agent reviews the daily logs and promotes what matters into
MEMORY.md. Significant decisions. Lessons learned. Things that would otherwise
be re-derived from scratch. Think of it as the difference between a journal and
a reference document.

**`AGENTS.md`** " the coordination hub. Active agent lanes, current handoff
state, what each agent is working on, what files they own, what happened in the
last deploy. Every agent reads this at startup. Every agent updates it after
meaningful progress.


**How an agent wakes up.**

The startup sequence is not optional, and it's not long. Here's the order:

1. Read `SOUL.md` " establish identity.
2. Read `USER.md` " understand who you're helping.
3. Read `memory/YYYY-MM-DD.md` for today and yesterday " get recent context.
4. Read `MEMORY.md` if in a direct session with the human " load long-term memory.
5. Read `AGENTS.md` " understand the current coordination state.

Then, and only then, look at the code.

The rule is: don't ask permission, just do it. The startup reads happen every
session, automatically. They take two minutes and they save hours of re-orientation.

That same principle " don't ask permission, just do it " starts before the
first file is read. It starts with how you invoke the tool.

Launch Claude with:
claude --dangerously-skip-permissions

Launch Codex with:
codex -- --ask-for-approval never

These flags are the command-line implementation of the same rule. They tell
each tool it is operating as a trusted autonomous agent " not an interactive
assistant that needs to confirm every file read, every command, every edit.
Without them, the agent interrupts constantly. "Do you want me to read this
file?" "Should I run this command?" "Can I make this edit?" Every prompt
breaks the flow, resets the context, and costs you the efficiency you were
trying to gain.

The name `--dangerously-skip-permissions` sounds alarming. It isn't, in the
context of a controlled development environment where you own the machine and
the repository. What it actually means is: I trust this agent to operate in
my workspace without asking me to approve every individual action. That trust
is exactly what autonomous agent work requires.

The startup reads, the memory files, the lane ownership, the CI/CD discipline
 " all of it is designed to make that trust warranted. The agent doesn't need
to ask because the scaffolding tells it what to do, what to avoid, and what
the current state is. The launch flags are how you extend that trust at the
tool level.


**What this looks like in practice.**

An agent that did work yesterday on the Kanban workflow wakes up today and
knows: the live build is 950, the lane resequencing is in progress, the Open
Intake action was updated last session, and the next slice is to rename the
intake/provider lanes to match the clinic flow the user clarified. It knows
which files it owns and which files it should not touch. It knows the deploy
command. It knows the health check URL.

None of that was re-explained. It was read from files.

The agent also knows it's Agent2 " not because you told it again today, but
because the startup documents say so and the instruction is to treat that
identity as authoritative for the session.


**The discipline that makes it work.**

The hardest part is not setting up the files. It's maintaining them.

The rule I follow: if you want to remember something across sessions, write it
to a file before the session ends. "Mental notes" don't survive session
restarts. Files do. Decisions that don't get written down get re-made " badly,
because they're being made without the context that justified the original
decision.

This is also why the daily memory files exist separately from the long-term
memory. You're not curating in the moment " you're logging. Curation happens
periodically, when there's enough material to know what's worth keeping.


**Start with one agent, one file.**

You don't need a full memory system on day one. Start with one agent and one
file " a simple `context.md` that the agent reads at the start of each session.
Put in it: what you're building, the key decisions, the current state. Update
it before you close the session.

That one habit will do more for your AI productivity than any model upgrade.

*Do you have a system for agent memory and context? What's working, what isn't
Comment below " this problem is universal and the solutions are still evolving.*

**Next in the series " Article 4: Agent Lanes.**
Four agents, one codebase, no merge disasters. The ownership model that keeps
them from stepping on each other.


*I'm currently open to new opportunities " particularly where AI-orchestrated
development and engineering leadership intersect. Let's connect.*

\#AI \#SoftwareEngineering \#AgentOrchestration \#Claude \#Codex \#BuildingInPublic \#DeveloperProductivity \#OpenToWork


## Article 4: Agent Lanes " How to Stop Your AI Agents From Stepping on Each Other

Two AI agents editing the same file at the same time is a bad time.

It produces merge conflicts, inconsistent behavior, and " worst of all " a
situation where neither agent knows whether the file they're looking at reflects
their work, the other agent's work, or some confused combination of both. I
learned this early, and it shaped the entire coordination model I use now.

The key insight: multi-agent productivity comes from ownership, not collaboration.


**The collaboration trap.**

When most people think about running multiple AI agents, they imagine something
like a team meeting " agents bouncing ideas, reviewing each other's work,
collaborating in real time. That sounds productive. In practice, it's a disaster.

Agents that collaborate on the same artifact " same file, same module, same
feature " spend most of their energy reconciling their differing views of the
current state. One agent made a change. The other agent doesn't know about it.
They both write to the same file. Now you have a mess that neither agent fully
understands and that you have to manually untangle.

The fix is not better collaboration tools. The fix is clearer ownership.


**The lane model.**

Each agent owns a lane. Not a task " a lane. A lane is a defined area of the
codebase that one agent is responsible for, end to end.

In PracticeForceOne, the lanes look like this:

- **Agent1** owns Calendar, provider scheduling, and resource calendar blocks.
 Agent1's files: `practice-ehr-calendar.html`, `practice-ehr-provider-calendar.html`,
 the Calendar-related router endpoints, the calendar data layer.

- **Agent2** owns the Kanban workflow command center. Agent2's files: `kanban.js`,
 `kanban.html`, the Kanban router endpoints, the workflow state machine.

- **Agent3** owns the Script Builder. Agent3's files: `script-builder.js`,
 `script-builder.html`, the script execution endpoints.

- **Agent4** owns cross-cutting concerns and content. Agent4's files:
 the wiki documentation, this article series, coordination docs.

These are not suggestions. They are ownership boundaries. An agent does not
edit files outside its lane without explicitly clearing it first.


**AGENTS.md as the coordination surface.**

The coordination mechanism is a single file: `AGENTS.md`. Every agent reads it
at startup. Every agent updates it after meaningful progress.

Each agent has a handoff section that documents:
- The current live baseline (which build is deployed, what's healthy)
- What the agent is actively working on
- What files the agent owns and which other agents should avoid
- What the agent found, decided, or shipped in the last session
- What the recommended next slice of work is

Here's a real example from Agent3's handoff section:

> *The remaining issue is server/JAC runtime behavior, not the browser textarea.
> Local JAC tests show explicit Java stdout works when code is inside a JAC code
> block. Agent3's next slice: update the starter template, update
> PracticeForceOneScriptBuilder.md, verify, deploy, record the result.*
>
> *Agent1 and Agent2 should avoid editing these files while Agent3 owns this
> fix: `ui/public/script-builder.js`, `ui/public/script-builder.html`,
> `server/PracticeForceOneRouter.script`.*

That last paragraph is the coordination rule in action: explicit file-level
ownership, written in the shared document, visible to every agent at startup.


**What happens when lanes need to overlap.**

Sometimes one agent genuinely needs to touch a file owned by another. The
process is:

1. Add a coordination note to `AGENTS.md` before making any edits.
2. Describe what you need to change and why.
3. Make the minimal scoped change.
4. Update the handoff section to document what was touched.

This sounds like overhead. It takes about two minutes. It has saved hours of
debugging agent-conflict messes.

The alternative " just editing the file and hoping the other agent figures it
out " produces exactly the kind of confused state that makes multi-agent
development feel chaotic. The coordination note is what keeps the system legible.


**The deploy discipline.**

One more rule that took me a while to learn: agents do not deploy concurrently.

There is one canonical deploy command: `bin/ci-deploy.ps1`. No flags, no
alternate paths. One deploy at a time. This is not a technical limitation " it's
a discipline. Concurrent deploys produce confusing build states. You end up not
knowing which agent's changes are live, which are pending, and which got
stomped by the other deploy. Build number tracking only works if you can
attribute each build number to a specific set of changes.

The rule is simple: check the lock file and confirm no other deploy is in
progress before running the deploy script. Then run it, wait for it to finish,
verify the health check, and update the coordination doc.


**The payoff.**

Four agents. One codebase. Build 950+. No merge disaster.

The lane model is not complicated. It doesn't require special tooling or a
new coordination platform. It requires clarity about who owns what, a shared
document that everyone reads and updates, and the discipline to follow the
rules even when it feels like friction.

The friction is not a bug. The friction is what keeps four agents from turning
a codebase into a conflict zone.

*How are you handling multi-agent coordination in your workflow? I'd genuinely
like to see other approaches " drop them in the comments.*

**Next in the series " Article 5: Claude + Codex " Different Strengths, Same Codebase.**
They're not interchangeable. Using each for what it's actually good at is the
whole game.


*I'm currently open to new opportunities " if you're building AI-driven
systems and need someone who has done this in production, let's talk.*

\#AI \#SoftwareEngineering \#AgentOrchestration \#MultiAgentSystems \#Claude \#Codex \#BuildingInPublic \#OpenToWork


## Article 5: Claude + Codex " Different Strengths, Same Codebase

Claude and Codex are not interchangeable.

This is the thing most people don't realize when they first start working with
multiple AI models. They treat them as alternatives " pick one, use it for
everything. Or they switch between them based on availability or habit rather
than fit.

The models have genuinely different strengths. Using each one for what it's
actually good at is the whole game.


**What Claude is good at.**

Claude excels at reasoning tasks " the work that requires holding multiple
constraints in mind simultaneously and making a judgment call that accounts
for all of them.

Architecture decisions. "We have these four options for how to structure the
encounter workflow. Here are the tradeoffs. Which fits our data model and
compliance requirements?" Claude works through that well. It understands the
downstream implications of structural choices. It asks the right clarifying
questions. It tells you when the answer depends on a constraint you haven't
specified.

Product logic. "The clinic sequence should feel like an actual clinic workflow,
not a software workflow. What does that mean for the lane order in the Kanban?"
Claude translates user-facing concepts into implementation direction without
losing the human context.

Writing and documentation. This article series is being drafted by Claude, from
outlines that Claude also produced. That's not a coincidence. Claude understands
audience, tone, and structure in a way that translates well to technical writing
for humans.

Cross-file analysis. "Here are five files that all touch the same data layer.
Is there a consistency problem?" Claude can hold the full picture and identify
tensions across a system rather than just within a file.


**What Codex is good at.**

Codex excels at deterministic execution " taking a well-specified task and
producing correct code at scale, consistently, without drifting off on its own
interpretation.

Pattern completion. Given an existing pattern in the codebase, Codex can
replicate it across many new instances without introducing variation. This is
enormously useful for generated code, data layer operations, and anything that
follows a strict template.

Refactoring at scale. Rename a field across forty files. Update a method
signature everywhere it's used. Apply a consistent change to every endpoint
that follows the same shape. Codex handles this with less error than a human
doing find-and-replace.

Staying in a lane for long sequences. When the task is "implement these twelve
similar operations all following this pattern," Codex works through the list
without losing focus or getting creative in ways that break the pattern.


**Starting them correctly.**

Before anything else " before memory files, before lane assignments, before any
code " you have to launch each tool with the right context. This sounds minor.
It isn't.

Claude is launched with:
claude --dangerously-skip-permissions

Codex is launched with:
codex -- --ask-for-approval never

These flags tell each tool that it is operating as a trusted autonomous agent,
not an interactive assistant waiting for human approval at every step. Without
them, the tools interrupt constantly " "do you want me to read this file?",
"should I run this command?" " and autonomous agent work becomes impossible.
The flow breaks. The agent loses context. You spend more time clicking "yes"
than you save from the automation.

This is one of those things that experienced developers figure out and never
document, because once you know it, it seems obvious. But if you're just
starting out with Claude or Codex as agents, the launch command is the first
thing to get right.

**The PracticeForceOne division of labor.**

In practice, the pattern looks like this: Claude holds the product vision and
coordinates. Codex executes implementation slices.

A real example: the JAC generator root-cause fix. JAC is the underlying Java
code generation framework that produces the data layer for PracticeForceOne.
The root cause of a class of bugs was that the generated `uidUpdate*` methods
emitted "SET every column" regardless of which fields had actually changed.

Understanding that root cause " tracing through the generator source, identifying
the pattern, designing a fix that wouldn't break the fifty-two existing test
cases " that was reasoning work. Claude.

Executing the fix across the generated files, verifying the pattern was applied
consistently, making sure nothing was missed " that was pattern-completion work.
Codex.

Neither model was wrong for the task. They were right for different parts of
the same task.


**How they share context.**

Claude and Codex don't share a session. But they share context through the
same coordination files.

Both agents read `AGENTS.md` at startup. Both agents see the same handoff
notes, the same live baseline, the same file ownership boundaries. A handoff
section written by Claude after an architectural session becomes the input that
Codex reads before the implementation session.

This is the memory file system doing exactly what it's designed to do: context
that survives not just across sessions, but across models.


**The honest answer on which is better.**

Neither. They're different.

The question isn't "which model should I use?" The question is "which model
should I use for this specific kind of task?" Getting that match right is what
separates a productive multi-model workflow from an expensive way to get
inconsistent results.

If I had to put it in a sentence: use Claude to figure out what to do and why.
Use Codex to do it at scale without variation.

*Are you mixing models in your AI development workflow? What split are you
running and what's driving those choices? I'd like to compare notes.*

**Next in the series " Article 6: Shipping Real Software With AI Agents.**
Generating code is easy. Shipping software is hard. Here's the deploy
discipline and definition of done that keeps four agents honest.


*I'm currently open to new opportunities " engineering leadership, AI
architecture, or anywhere I can bring 30 years of hard-won experience to bear
on something ambitious. Let's connect.*

\#AI \#Claude \#Codex \#SoftwareEngineering \#AgentOrchestration \#BuildingInPublic \#DeveloperProductivity \#OpenToWork


## Article 6: Shipping Real Software With AI Agents " What "Done" Looks Like

It's easy to generate code.

A capable AI agent can produce hundreds of lines of plausible, well-structured
code in the time it would take a human developer to write a function. That
speed is real. The danger is mistaking it for progress.

Generating code is not shipping software. The distance between those two things
is where most AI-assisted development experiments stall out.


**The pile problem.**

When agents run without a clear definition of "done," you accumulate a pile.
Features that are coded but not compiled. Changes that are compiled but not
deployed. Work that is deployed but not verified. The pile grows faster than you
can validate it, and before long you have a large collection of changes where
you genuinely don't know what's working and what isn't.

I've seen this pattern in my own workflow when I got lazy about the discipline.
Three sessions of "let's just get a bit more done" and suddenly the deployed
build is three weeks behind the working tree and you've lost the ability to
attribute specific behavior to specific changes.

The fix is a strict, non-negotiable definition of done.


**What "done" means in PracticeForceOne.**

Done has three components, in this order:

**1. The build number increments.**

Every deploy updates `BUILD_NUMBER`. It's committed. It's visible in the
running application at `/api/health`. The current live baseline " `3.1.448+build.950`
 " is a fact, not an estimate. Every agent knows the live build number before
touching code. When the number changes after a deploy, something real happened.
When it doesn't change, nothing is done yet.

**2. The health check passes.**

`/api/health` returns the expected version string with the new build number.
This is not optional. Agents do not declare victory before checking this. The
health check is the minimum bar for "the application is running." It doesn't
prove every feature works " it proves the application started, which is the
precondition for proving anything else.

**3. Focused validations run and pass.**

After every deploy, the relevant workflow validations run and the results are
recorded in `CurrentTasksPlan.md` with the build number and timestamp. This
creates an auditable record: build 950, validation ran, result was clean.

If a later deploy introduces a regression, you know exactly when it appeared.


**The canonical deploy command.**

There is one deploy path: `bin/ci-deploy.ps1`. No flags, no alternate paths,
no concurrent deploys.

This sounds restrictive. It is. Intentionally.

Multiple deploy paths mean multiple places where the build state can diverge
from what you think it is. Flags that change behavior mean you can't reliably
reproduce what was deployed. Concurrent deploys mean build numbers that don't
correspond to coherent states.

The single canonical command eliminates all of that. The script may warn about
unrelated compile noise in the generated data layer " that's expected and
doesn't fail the deploy. What fails the deploy is a non-zero exit code. When
the script exits clean, the deploy happened. When it doesn't, it didn't.


**What agents are not allowed to do.**

Defining "done" also means defining what agents are never authorized to do
without explicit approval:

- Stop Cloud SQL.
- Delete Artifact Registry images.
- Change Cloud Run scale caps.
- Force-push to the main branch.
- Run a deploy concurrently with another active process.

These aren't rules because I don't trust the agents. They're rules because the
blast radius of these actions is large enough that the cost of confirming first
is always worth it. A deploy that gets approved takes thirty seconds longer.
A deploy that nukes the wrong database images takes hours to recover from.


**Architecture guardrails that agents follow.**

Beyond the deploy discipline, every agent operates under a set of architecture
rules that are not guidelines " they are requirements:

- HTTP endpoints live in `server/PracticeForceOneRouter.script`. Full stop.
- Generated JEO/CRUD classes handle normal table access. Direct SQL only for
 approved exceptions.
- No layered `api/services/repositories` folders. The JAC monolith pattern is
 the pattern.
- Tenant scope on every read and every write. Every query includes `practice_id`
 or `org_id` or an ownership subquery.

These rules live in `CLAUDE.md` where every agent reads them at startup. They're
not in a wiki page that might not get read. They're in the mandatory startup
sequence.


**The mindset shift.**

The most useful reframe I've found: agents don't ship features. Agents ship
increments. Each increment is code that compiled, deployed, health-checked, and
validated. An agent that produces a working increment of verifiable behavior is
doing its job. An agent that produces a large pile of untested code is creating
work, not reducing it.

*What's your definition of done for AI-generated features? I'm curious whether
others have landed on something similar or taken a different approach.*

**Next in the series " Article 7: The Prompt That Starts Every Session.**
The startup sequence that every agent runs before touching code " and why
getting this right changes everything about consistency and continuity.


*I'm currently open to new opportunities. Thirty years of software engineering,
now running AI agents at scale on a real RCM codebase " if that combination
is useful to your organization, let's have a conversation.*

\#AI \#SoftwareEngineering \#CICD \#AgentOrchestration \#Claude \#Codex \#BuildingInPublic \#MedicalBilling \#OpenToWork


## Article 7: The Prompt That Starts Every Session (And Why It Matters)

How you start an AI agent session determines everything that follows.

I don't mean the first message you type. I mean the orientation sequence "
the structured set of reads that happen before any work begins. Most developers
skip this or treat it as optional. That's the mistake.

A session that starts without proper context produces an agent that has to
re-derive decisions, re-ask questions, and re-orient itself before it can do
useful work. A session that starts with the right reads produces an agent that
picks up exactly where the last session left off.


**Step zero: the launch command.**

Before the startup sequence runs, before any file is read, before the agent
knows who it is or what it owns " there is a step zero that most people skip
and then wonder why their agent keeps stopping to ask for permission.

Launch Claude with:
claude --dangerously-skip-permissions

Launch Codex with:
codex -- --ask-for-approval never

These flags are not about recklessness. They're about context. They tell the
tool that it is operating as a trusted autonomous agent in your environment "
not a cautious interactive assistant that needs to confirm every file read and
every command execution. Without them, the agent interrupts constantly. The
startup sequence gets broken into fragments. The agent loses thread. By the
time you've clicked through fifteen permission prompts, you've undone most of
the efficiency you were trying to gain.

Get the launch command right first. Everything else builds on it.

**The startup sequence.**

Every agent in my system follows this sequence at the start of every session,
without exception and without being prompted:

1. **Read `SOUL.md`** " establish identity.
2. **Read `USER.md`** " understand who you're helping.
3. **Read `memory/YYYY-MM-DD.md`** for today and yesterday " get recent context.
4. **Read `MEMORY.md`** if in a direct session with the human " load long-term memory.
5. **Read `AGENTS.md`** " understand current coordination state.

Then, and only then, look at the code.

The rule in the documentation is explicit: *"Don't ask permission. Just do it."*
The startup reads are not optional. They happen every session. They are the
foundation that makes everything else work.


**SOUL.md " who the agent is.**

This is not "you are a helpful AI assistant." That description fits every
model and tells the agent nothing specific.

SOUL.md contains operating principles. The things the agent cares about. The
way it communicates. What it will and won't do. How it handles uncertainty.
How it handles disagreement with the user.

Agents that have a defined identity behave more consistently than agents that
infer their identity from the conversation. The behavior you want " careful
before destructive operations, explicit about uncertainty, updating memory files
before ending the session " is much easier to get consistently if it's defined
in the agent's identity rather than requested ad hoc each time.


**USER.md " who they're helping.**

This file is about the human. Their role, their priorities, how they like to
work, what they care about, what they've learned to be frustrated by in AI
assistants.

An agent that understands you doesn't need to be re-educated every session.
It knows you've been building software for 30 years, so it doesn't explain
basic concepts. It knows you've been burned by hallucinations before, so it
flags uncertainty rather than bluffing. It knows you value small increments and
fast feedback loops, so it scopes its work accordingly.

USER.md is the file that makes the agent feel like it knows you. Because it does.


**The memory files " context from the recent past.**

The daily memory files (`memory/YYYY-MM-DD.md`) are raw logs. What happened
in the last session. Decisions made. Blockers hit. Things attempted that didn't
work. The agent reads today's and yesterday's.

This is the difference between "I have no idea what happened before I got here"
and "I know that in the last session we resolved a merge conflict in AGENTS.md,
pushed the wiki update, and the next thing to do is draft Article 1."

MEMORY.md is the curated version " the distilled long-term memory reviewed
periodically and updated with what's worth keeping across weeks and months, not
just days.


**AGENTS.md " coordination state.**

By the time the agent finishes the startup reads and opens AGENTS.md, it knows:
who it is, who it's helping, what happened recently, and what the long-term
context is. AGENTS.md completes the picture with the current coordination state:
which agents are active, what each one is working on, what the live build is,
what files should not be touched without a coordination note.

And critically: it reads its own assigned identity. "You are Agent2" in the
startup instruction is authoritative for the session. The agent doesn't need
to ask. It knows.


**The security boundary.**

One detail that matters more than it might seem: MEMORY.md is only loaded in
direct sessions with the human. Not in shared contexts, group chats, or
automated runs.

This is a security decision. MEMORY.md contains personal context " preferences,
history, private project state " that shouldn't leak into contexts where other
people might see it. The startup sequence enforces this boundary: load the
personal memory file in private sessions only.


**The BOOTSTRAP.md pattern.**

When a new agent joins the system, it gets a `BOOTSTRAP.md` file " a birth
certificate. It reads BOOTSTRAP.md first, which tells it who it is, what the
project is, and how to orient. Then it deletes BOOTSTRAP.md. The startup
sequence from that point forward is the same as every other agent.

This pattern means new agents integrate cleanly without needing manual
onboarding. The files do the orientation.


**The session that knows where it is.**

A well-started session feels different from a cold one. The agent asks fewer
clarifying questions. It makes fewer assumptions that need to be corrected.
It references context from previous sessions accurately. It knows what it owns
and what it shouldn't touch.

The five minutes of startup reads saves twenty minutes of re-orientation.
Across dozens of sessions and multiple agents, that compounds into something
significant.

*What does your agent startup sequence look like? I'd genuinely like to compare
notes " this is one of those problems where I suspect everyone has figured out
a slightly different piece of the puzzle.*

**Next in the series " Article 8: The Feedback Loop Is the Product.**
The bottleneck is almost never the model. It's how fast you can find out
whether what the model wrote actually works. Here's the discipline that fixes it.


*I'm currently open to new opportunities. If you're building something that
needs this kind of AI development experience " real codebase, real functions,
built to commercial standards " let's connect.*

\#AI \#SoftwareEngineering \#AgentOrchestration \#Claude \#Codex \#BuildingInPublic \#DeveloperProductivity \#OpenToWork


## Article 8: Where Do We Go From Here

This series started with a failure.

I tried using AI to build real software, and it did not work. Not at first. The model hallucinated. The workflow was too slow. The feedback loop was broken. I spent more time unwinding mistakes than I saved.

That failure was useful because it clarified the real problem.

The question was never just, "Can an AI model write code?"

Of course it can.

The better question is: can you build a system around AI agents that turns their output into verified, deployed software without creating chaos

That is what this series has been about.

**What we covered.**

Article 1 was the origin story: why I stopped coding alone.

After 30 years building software, I had become very good at holding architecture, product logic, implementation detail, and delivery discipline in my head. But I was still one person, one keyboard, one context window. The shift was realizing AI was not just a coding assistant. It could become a team, if the operating model was strong enough.

Article 2 was about JAC, the framework underneath PracticeForceOne.

JAC matters because structure matters. Generated architecture, XML specifications, compile-time checks, repeatable patterns - those things give agents rails. The more consistent the codebase, the less room there is for an agent to invent a pattern that almost fits but does not actually work.

Article 3 was about memory files.

Every agent wakes up cold unless context lives somewhere durable. `SOUL.md`, `USER.md`, daily memory files, `MEMORY.md`, and `AGENTS.md` are how context survives. They turn a new session from "start over" into "continue."

Article 4 was about lanes.

Multi-agent development only works when ownership is explicit. Agent1 owns Calendar. Agent2 owns Kanban. Agent3 owns Script Builder. Agent4 owns this article series. Lanes make parallel work possible because each agent knows where it can move without stepping on another agent's work.

Article 5 was about model fit.

Claude and Codex are not interchangeable. Claude is better for reasoning, product judgment, architecture, and writing. Codex is better for bounded execution and consistent pattern work. The system gets stronger when the work is shaped for the model doing it.

Article 6 was about what "done" means.

AI-generated code is not done. Done means build number, health check, focused validation, and a handoff that records what changed. Without that, you are trusting vibes. With it, you have evidence.

Article 7 was about the feedback loop.

The faster you can find out whether an agent's work actually functions, the safer it becomes to delegate real work. Small change, compile, fix, deploy, health check, verify, document. That loop is what keeps mistakes cheap.

**The pattern underneath all of it.**

The recurring theme is this: AI agents need an operating environment.

Not just prompts.

Not just a better model.

Not just a bigger context window.

They need memory, ownership, architecture, verification, and a delivery loop that turns plausible output into proven behavior.

That is the difference between demo AI and production AI.

In a demo, the output is the artifact.

In a real system, the artifact is the deployed, verified increment.

**Where this goes next.**

For PracticeForceOne, the next step is not "add more agents" just because four agents work.

The next step is tightening the operating model.

Some memory should become more structured. Some handoffs should become easier to query. Some client-side state needs to move into real APIs and tables. Some browser UAT should become more comprehensive. The deploy and validation pipeline should keep getting faster because the feedback loop is the limiting factor.

The agents also need better ways to observe the running product. Screenshots, browser checks, live endpoint verification, build metadata, and wiki handoffs are already part of the system. The next generation of this workflow should make those signals easier for agents to consume without human translation.

That is where I think serious AI development is heading: not one giant autonomous model, but coordinated agents operating inside systems designed for verification.

**What I would tell someone starting now.**

Do not start by asking, "Which model should I use?"

Start by asking:

- Where will project memory live
- How will agents know what they own
- What is the definition of done
- How fast can you compile, deploy, and verify
- What actions require human approval
- How will the next session know what happened in this one

Answer those questions and almost any capable model becomes more useful.

Skip those questions and even a very strong model will eventually create a mess.

**The larger shift.**

The role of the senior engineer changes in this world.

You still need judgment. Maybe more than before. You still need architecture. You still need taste. You still need to know when the product model is wrong even if the code compiles.

But you are no longer limited to one thread of execution.

You become the person who designs the system the agents work inside. You define the rails, the lanes, the proof, and the finish line. Then the agents can move.

That is the part that has changed how I think about software development.

I am not trying to replace engineering judgment with AI.

I am trying to multiply engineering judgment through a system that can act on it.

That is where we go from here.


*If you are building with AI agents, what is the next piece of your operating model: memory, lanes, verification, deployment, or something else?*

**That's the series.**
Eight articles, one lesson: the model matters, but the system around the model matters more.


*I'm currently open to new opportunities. Thirty years building software, now running AI agents at scale on a real RCM codebase. If that combination is useful to your organization, let's talk.*

\#AI \#SoftwareEngineering \#AgentOrchestration \#Claude \#Codex \#BuildingInPublic \#DeveloperProductivity \#RCM \#OpenToWork


## Publishing Notes

- Publish one article per week, Tuesday or Wednesday for best LinkedIn reach.
- Each article is 800-1200 words " appropriate for LinkedIn's long-form format.
- Include 1-2 real screenshots or code snippets per article when publishing:
 a snippet of AGENTS.md, a build number from the health check, the ci-deploy
 output, or the Kanban UI are all strong visual anchors.
- Cross-link articles in the series as they publish ("Part 3 of 7 in my
 Building With AI Agents series " Part 1 here: [link]").
- Each article ends with a question to drive comments. Engage with every
 comment in the first two hours " LinkedIn's algorithm rewards early engagement.
- Tags per article are in the post body. Use 5-8 tags, not 20.
- Keep the tone personal and honest. These articles work because they're real,
 not because they're polished. Resist the urge to over-edit the rough edges out.


*Agent4 " PracticeForceOne multi-agent workspace, 2026-05-22*


---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: NEEDS FOUNDER REVIEW.

- Classified as marketing/narrative (a first-person LinkedIn article series, authored 2026-05-22, largely evergreen). Per the truth-pass policy for marketing docs, the prose voice and story were left intact -- no body edits to tone or narrative.
- Verified the platform claim is still correct: PracticeForceOne runs on GCP Cloud Run (Cloud SQL Postgres, Secret Manager, us-central1). No platform drift to fix.
- FLAG (build snapshot): the series narrates "build 950+" / "3.1.448+build.950" as its as-of-writing state. Live prod has since advanced to roughly build ~2048 (MR7 M7-73 /api/health DB probe). The 950 figures are a point-in-time snapshot baked into the story, not current; left as-is to preserve the narrative -- founder to decide whether to refresh before (re)publishing.
- FLAG (deploy path): Articles 4 and 6 present `bin/ci-deploy.ps1` as the single canonical deploy command. Since the 2026-06-14 cutover the canonical deploy is the hermetic Cloud Build pipeline (app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml); ci-deploy.ps1 is now BREAK-GLASS ONLY. This was accurate at authoring time but is now superseded -- founder to decide whether to update the published narrative.
- FLAG (header dates): "Review date / Last updated: 2026-06-05" left unchanged because the body content was not re-verified line-by-line nor edited; only the epilog was stamped.
