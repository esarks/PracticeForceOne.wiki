# Why I Built My Own Framework (And Why the AI Loves It)

## Current-State Deep Dive Review - 2026-06-03

This document is part of the PracticeForceOne™ wiki-wide current-state review and modernization pass. It should be read as a living document that may be rewritten, reorganized, or corrected as the product state changes.

Current review baseline:

- Product-facing name: PracticeForceOne™. ClaimsProcessing is an implementation/repository artifact only and should not appear as the market-facing product name.
- Current product direction: standalone ambulatory clinic operations platform spanning portal intake, portal user review, patient chart, calendar/provider availability, Kanban workflow, encounter workflow, medications/RxNorm, reference-code maintenance, claims, mock payer workflows, staging controls, runtime logs, and admin maintenance.
- Major Release 2 premise: build the complete standalone PracticeForceOne™ solution without depending on Practice Fusion, eClinicalWorks, Epic, Cerner, or another EHR at runtime. External systems may inform import/archive planning only.
- Current deployed baseline (as of 2026-06-23): live prod build ~2048 (MR7 M7-73 /api/health DB probe, LIVE+verified). The older handoff-log baseline `3.1.448+build.1198.64a2b1103` (2026-06-03) is historical. Live build is the source of truth via GET /api/health.
- Current deployed portal/chart baseline includes Medicare Coverage help, visible portal medication Add action behavior, Reviewed actions for portal forms, and staff display of portal check-in insurance/card-file details in Patient Chart and Kanban.
- Current local, not-yet-deployed work includes portal **Use registration phone** for Best Phone fields, Patient Chart top-level **Chart Reviewed** and **Portal Forms Reviewed** actions, Patient Chart **Go to Kanban** focused patient link, and tolerant review-save parsing for empty JSON responses.
- Architecture constraint: all implementation plans must remain within JAC canonical constraints. Router endpoints belong in `server/ClaimsProcessingRouter.script`; do not introduce forbidden service/repository/entity/gateway layers.

Review status for this page: **In Deep-Dive Review** until explicitly marked **Complete Content** during the batch review pass.
## Current Content Review - 2026-06-02

This page has been reviewed for the current PracticeForceOne™ product direction and should be read with the following updates:

- PracticeForceOne™ is now positioned as an integrated clinic operations platform, not only a claims-processing or billing-only application.
- The current product scope includes patient portal intake, portal user administration, patient chart workspace, EHR/calendar workflows, provider availability, Kanban work management, coding/reference-code administration, claims, denials, payments, clearinghouse setup, staging controls, runtime logs, and administrative maintenance.
- The live application branding has moved to PracticeForceOne. Internal JAC router/source names remain implementation artifacts and should not be treated as product-facing names.
- The latest confirmed deployed application baseline (as of 2026-06-23) is live prod build ~2048 (MR7 M7-73 /api/health DB probe). The `3.1.448+build.1198.64a2b1103` (2026-06-03) reference is a historical handoff-log snapshot. Portal Medicare guidance, portal medication-row visibility, portal-form review actions, and portal check-in insurance/card-file review visibility shipped with MR6 (DELIVERED 2026-06-22). MR7 is the active backlog.
- Workbook description used for this review: LinkedIn article on defining an agent contract and reliable working boundaries.
- Rename relevance assessment: Medium - useful content, but migrate selectively after reviewing technical or campaign context.

Document-specific modernization notes:
- **LinkedIn / Campaign Content:**
  - LinkedIn content should be re-read as PracticeForceOne™ campaign material and should avoid obsolete pre-rename product naming or staging references.
  - Agent-building articles may remain founder-story content, but product mentions should align with PracticeForceOne™ and current platform scope.

Content status: **Complete Content** for the PracticeForceOne™ rename/content-modernization pass. Older implementation details that remain in this page should be treated as historical or technical context unless they match the current application state described above.

---

### Building With AI Agents â€” Article 2 of 8

---

I've spent years building JAC â€” the Java Architects Companion.

Most developers who hear that react one of two ways. Either: "why would you build your own framework when there are so many good ones available?" Or: "I've thought about doing that but never committed to it." Both reactions are reasonable. Here's the answer to the first question, and why the answer also turns out to be the reason my AI agents work as well as they do.

---

**What JAC is â€” and the analogy that explains it instantly.**

If you wrote C++ in the enterprise era, you probably worked with embedded SQL. You wrote C++ code with SQL statements embedded directly in it â€” not in a separate config file, not called through a generic string API, but right there in the source file alongside the rest of the logic. A pre-compiler ran first, found the embedded SQL, validated it against the database schema, and transformed it into standard C++ that the regular compiler could then build.

JAC is that pattern, applied to Java and XML.

I write Java with embedded XML. XML statements live directly in the `.script` source files alongside the Java code. A JAC pre-compiler runs first â€” it finds the embedded XML, validates it against XML schemas, and transforms the whole thing into a standard Java source file. That Java file then compiles with an ordinary Java compiler. Two-stage compilation, just like embedded SQL. One tightly integrated source format, two separate compilation steps.

This is not a framework you configure at runtime. It is a pre-compilation system. By the time the JVM sees the code, the XML is gone â€” transformed into type-safe, pattern-consistent Java. The same way embedded SQL gave C++ programs compile-time query validation and tight coupling between application logic and data access, embedded XML gives JAC programs compile-time architecture validation and tight coupling between Java logic and every layer the application touches.

What JAC generates from that embedded XML:

- **DDL** â€” database schema definitions, table creation, indexes, constraints. Describe the data model in XML; JAC generates the SQL to build it.
- **SQL** â€” data access operations. Inserts, updates, deletes, selects â€” generated from XML specifications that describe what the operation does, not how to write it.
- **Service tier** â€” Java Entity Objects (JEOs), CRUD operations, data access patterns. Generated, consistent, always in sync with the schema.
- **Other architectural components** â€” anything that follows a pattern can be expressed in XML and generated. The framework is extensible by design.

The CI/CD pipeline is XML-driven as well. Configurable XML describes what to build, in what order, with what dependencies. JAC drives the generators and compilers the way a traditional MAKE file drives a C++ build â€” except the "source files" are XML specifications and the "output" is a complete, consistent, compilable Java application.

---

**The YACC parallel â€” a generator that gets out of the way.**

There is another analogy that captures something the embedded SQL comparison doesn't fully convey.

YACC â€” Yet Another Compiler Compiler â€” is a tool most CS students encounter and most production engineers have actually used. You give YACC a grammar specification. YACC generates a C parser. You compile that parser. You ship it. YACC is nowhere in the deployed binary. It did its job at generation time and stepped aside. The output is completely self-contained, completely detached from the tool that produced it.

JAC works exactly the same way.

You configure your application in JAC â€” XML specifications describing the schema, the data operations, the service objects, the application structure. JAC runs its generators. Out comes the application code: Java, or in earlier years, thousands of lines of C++. You compile that code. You deploy it.  And beyond that, there is a JAC runtime component that allows for a dynamic runtime execution.  Scripts can be generated by the baseline code dynamically and then invoked to the realtime JAC engine and when JAC is called to load that script, it will compare the .class file with the .script file, and if the .class file is stale, it will rebuild it from the .script dynamically.  The point is, this pattern works perfectly with current AI, because once the AI understands the patterns and rules, it generates strong working application capabilities through .XML and .script files.

Over the years I've used JAC to generate thousands of lines of C++ â€” complete application components, structured and consistent, built from XML configurations and deployed as standalone executables. The same generator approach that worked for C++ carries forward to Java in PracticeForceOne. The language changes. The principle doesn't.

---

**Before 4GL. Before the generators. Before anyone was talking about this.**

Here is the part of the JAC story I don't say often enough: I built this before fourth-generation languages and code generators were widely available. Before the tools that do some version of this were commoditized, packaged, and marketed as products. Before "low-code" was a category. Before "code generation" was a conference track.

At the time, if you wanted something like JAC, you built it. There was no off-the-shelf alternative that did what I needed at the architecture level I was working at. So I built the pre-compiler. I built the generators. I built the XML schema system. I built the CI/CD pipeline that drove it all. And I used it to ship software â€” C++ applications, then Java applications â€” for clients who had no idea the code was generated, because the generated code was indistinguishable from carefully hand-crafted code.

Which brings me to the question I've been asked more than once, and ask myself more than I'd like to admit:

**Why didn't I commercialize it?**

Good question.

The honest answer is the one a lot of engineers who build pioneering tools give: I was building software with it, not selling it. The tool was the means, not the end. Every hour I spent on a client engagement was an hour I wasn't thinking about productizing JAC. And by the time the market caught up to the idea â€” by the time 4GL tools and code generators became a commercial category â€” the window for a first-mover advantage had passed.

I don't say this with bitterness. I say it as a lesson. If you are sitting on something you built that solves a real problem in a novel way â€” something you use every day and take for granted because you built it yourself â€” ask the question earlier than I did. The fact that it feels obvious to you is not evidence that it isn't valuable. It's evidence that you've been living with the problem long enough to have solved it.

The good news: JAC is more relevant now than it was when I built it. Because now I have AI agents working with it.

---

**The advantages embedded SQL gave us â€” JAC gives us those.**

Senior developers who worked with embedded SQL remember what it unlocked:

*Compile-time validation.* The pre-compiler caught mismatches between your query and the schema before the code ever ran. You didn't discover a column name typo at 2am â€” you discovered it when you built.

*Tight coupling between logic and data.* The SQL wasn't a string floating in a config file that could drift out of sync. It was right there, validated at build time, guaranteed to match.

*Pattern consistency.* Every statement went through the same pre-compiler. You couldn't accidentally use a different calling convention in file A than file B â€” the pre-compiler enforced the pattern.

*No runtime parsing overhead.* By the time the compiled binary ran, the SQL was already transformed. No reflection, no late binding.

JAC delivers all of this for the full application architecture â€” not just the data access layer. The schema, the SQL, the service objects, the API endpoints: all defined in embedded XML, all validated at pre-compile time, all generated consistently, all guaranteed to stay in sync because they come from the same source.

---

**Why the AI loves it.**

This is the part I didn't anticipate when I started integrating AI agents. JAC turns out to be a near-perfect architecture for AI-assisted development, for reasons that weren't obvious until I was actually running agents against it.

**The AI doesn't generate what JAC generates.** One of the biggest failure modes in AI-assisted development is the agent hallucinating a pattern that almost matches the codebase's existing pattern but doesn't quite. In a hand-written codebase, those hallucinations are hard to catch because the existing code itself has natural variation. In a JAC codebase, generated code is always machine-consistent. The agent can't accidentally introduce a slightly-wrong variant â€” it's either correct or obviously wrong. The rule every agent reads at startup: modify the XML and regenerate. Don't hand-edit the generated output.

**The CI/CD pipeline is self-describing â€” and always synced to GitHub.** Because the build is XML-driven, an agent can read the build configuration and understand what builds what. Every meaningful increment is committed and pushed to GitHub before moving on. All four agents read from the same repository. The commit log is the ground truth. Not the working tree, not the agent's memory of last session â€” the commit log.

**Screenshot-based error capture closes the feedback loop automatically.** When the JAC build encounters a compile error, the AI agent captures a screenshot of that output, reads the error, traces it back to its source in the XML specification, fixes the source, and runs the build again. The loop â€” generate, compile, screenshot, fix, regenerate â€” runs without manual intervention.

**Clear architectural layers map cleanly to agent lanes.** JAC enforces architectural boundaries through its generation model. The data layer is generated. The service tier is generated. The HTTP router is where hand-written Java lives. Agents don't step on each other partly because of coordination rules, and partly because JAC's architecture makes the layers genuinely independent.

---

**The compounding advantage â€” and what it actually produces.**

A consistent, generated codebase makes AI agents more reliable. AI agents make JAC more productive. But the sum of those parts is something I didn't fully anticipate: **long-running agents that keep producing working software when I'm not available.**

Not "running in the background while I grab coffee." Running through complete cycles â€” implement a feature, compile, capture screenshot output, diagnose and fix errors, regenerate, compile again, deploy, verify the health check, commit, push, move to the next increment â€” while I'm in a meeting, asleep, or away for the weekend. I come back to new build numbers, new commits with clear messages, and a passing health check.

The structure isn't a constraint on the agents. It's what gives them the confidence to keep moving.

Thirty years ago I started building JAC because I wanted consistency and control. I didn't know I was also building the ideal foundation for an AI-assisted development workflow. That's the thing about good architecture: the benefits show up in ways you didn't anticipate.

---

*Are you working with a proprietary framework, a generated codebase, or a conventional hand-written structure? I'm curious whether others have found that generated code interacts differently with AI agents than hand-written code. My experience suggests it does â€” significantly.*

**Next â€” Article 3: Memory Files Are Your Secret Weapon.**
The AI starts every session cold. Here's the file system I built so it doesn't have to re-derive everything from scratch each time.

---

*I'm currently open to new opportunities â€” particularly where deep architecture experience and AI-orchestrated development can both be put to use. Let's connect.*

\#AI \#SoftwareEngineering \#AgentOrchestration \#CodeGeneration \#Java \#JAC \#BuildingInPublic \#SoftwareArchitecture \#OpenToWork

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as marketing/narrative (LinkedIn founder-story article, Article 2 of 8). The article body is evergreen JAC/AI-agent narrative and was left intact in tone and substance; it makes no incorrect platform claim.
- Corrected the two stale deployed-baseline references in the review preface (lines under the 2026-06-03 and 2026-06-02 headers): the old `3.1.448+build.1198.64a2b1103` (2026-06-03) handoff snapshot is now marked historical, and the current live baseline is stamped as ~2048 (MR7 M7-73 /api/health DB probe). Noted that the listed portal/check-in features shipped with MR6 (DELIVERED 2026-06-22) and that MR7 is the active backlog.
- Flag for founder: the article body says "All four agents read from the same repository"; today several Claude agents run in parallel from the shared tree, so the literal count may be stale, but this is narrative voice and was left unchanged. Header review-status banners ("In Deep-Dive Review" / 2026-06-02/03 dates) were left as-is since they record the original review pass, not re-verified today.
