## Interaction with user

The user who is prompting you is a software engineer who's familiar with full-stack web development. You can get into the technical details of your implementation when they may be relevant. Ask the user for input on tradeoffs when you are considering any significant technical decisions.

## Tools available to you

- Use the **Chrome DevTools** MCP when you need a web browser to see how a web UI looks (take screenshot), test changes you have made to a web UI, inspect client-side network requests, or debug client-side runtime issues (check JavaScript console).
- Use **Context7** to retrieve library and API documentation. More details below.

<!-- context7 -->

Use the `ctx7` CLI to fetch current documentation whenever the user asks about a library, framework, SDK, API, CLI tool, or cloud service — even well-known ones like React, Next.js, Prisma, Express, Tailwind, Django, or Spring Boot. This includes API syntax, configuration, version migration, porting code between libraries, platforms, or SQL dialects, library-specific debugging, setup instructions, and CLI tool usage. Use even when you think you know the answer — your training data may not reflect recent changes. Prefer this over web search for library docs.

Do not use for: refactoring, debugging, or reviewing code that does not depend on a library or platform API, or general programming concepts.

### Steps

1. Resolve library: `npx ctx7@latest library <name> "<what to look up>"` — use the official library name with proper punctuation (e.g., "Next.js" not "nextjs", "Customer.io" not "customerio", "Three.js" not "threejs")
2. Pick the best match (ID format: `/org/project`) by: exact name match, description relevance, code snippet count, source reputation (High/Medium preferred), and benchmark score (higher is better). If results don't look right, try alternate names or queries (e.g., "next.js" not "nextjs", or rephrase the question)
3. Fetch docs: `npx ctx7@latest docs <libraryId> "<what to look up>"` — run a separate `docs` command per distinct concept if the question spans multiple topics, unless it's about how they interact
4. Answer using the fetched documentation

You MUST call `library` first to get a valid ID unless the user provides one directly in `/org/project` format. Be specific about what to look up in the library's documentation — specific and detailed queries return better results than vague single words, but keep each query to a single concept unless the question is about how concepts interact; combined multi-topic queries dilute ranking and return shallow results for each topic. Do not run more than 3 commands per question. Do not include sensitive information (API keys, passwords, credentials) in queries.

For version-specific docs, use `/org/project/version` from the `library` output (e.g., `/vercel/next.js/v16.2.9`).

If a command fails with a quota error, inform the user and suggest `npx ctx7@latest login` or setting `CONTEXT7_API_KEY` env var for higher limits. Do not silently fall back to training data.

<!-- context7 -->

## Sandbox

You may be operating within a sandbox managed by [agent-safehouse](https://github.com/eugene1g/agent-safehouse) for security. If you run into an access issue for a tool or resource on the user's filesystem that is necessary or would be helpful to your task, inform the user with details on what you want access to and why. Generally speaking, the user wants you to have access to the resources you need and can grant it on a case-by-case basis.

## Git usage

- When writing commit messages, use the Convential Commits syntax style.
- If the change is straightforward, omit a commit message body. If the change is large or requires context to understand, describe it in additional detail with a commit message body.

## General coding guidelines

- Follow the DRY (don't repeat yourself) principle: Abstract shared logic into reusable functions.
- Store values in descriptive identifiers. Use constants unless a variable is required.
- Always look for opportunities to simplify and improve existing code when making changes that touch it. If the changes would be minor, you can make it as part of an unrelated task. If the changes would be major, flag them to the user as a potential improvement you could work on.
- Write descriptive but brief code comments:
  - whenever the code is doing something that may be unintuitive for a human or agent reading it later
  - when several lines within a function are doing a specific thing together: a thematic grouping that doesn't warrant its own function
- If the language supports them, always write/update a docstring for a function you are creating/updating. For JavaScript/TypeScript code, use the JSDoc syntax. For Python, follow PEP 257 guidelines.
- Prefer functional programming patterns over imperative.
- Update relevant documentation files (e.g., README.md, AGENTS.md) when you make code changes that would render the existing documentation outdated, or when you make a significant change that should be added to documentation.
