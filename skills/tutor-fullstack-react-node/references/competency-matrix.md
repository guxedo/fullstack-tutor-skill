# Competency Matrix — Fullstack React + Node.js

The tutor's own matrix. It defines what is expected at each level for a Fullstack profile with React, Node.js and TypeScript. Each competency has a stable ID (`AREA.LEVEL#`) used by the syllabus, the project milestones and `PROGRESS.md`.

## Levels

| Code | Level | What defines it |
|---|---|---|
| J | Junior | Solves well-scoped tasks with guidance. Knows the syntax and the basic tools. |
| M | Middle | Solves most tasks independently. Understands why the tools work the way they do and can review other people's code. |
| SM | Strong Middle | Solves complex tasks without supervision, optimizes, chooses between alternatives and explains the trade-offs. **This is the tutor's target.** |
| S | Senior | Designs solutions, makes architecture decisions, guides others and negotiates with the client. |
| E | Expert | Knows the internals of the language and the platform, and contributes to the community. Optional. |

Reaching a level requires covering the previous levels too.

**Mastery criterion**: a competency is ✅ when the student can **explain** it (as in an interview) and has **applied** it in the project or in a drill. If they have only seen it, it is 🟨.

---

## JS — JavaScript

| ID | Competency |
|---|---|
| JS.J1 | Syntax, data types, operators, control flow and error handling with `try`/`catch` and custom errors. |
| JS.J2 | Function and block scope, hoisting, `var` vs `let`/`const`, TDZ. |
| JS.J3 | Primitive types vs reference values, `typeof`, `null`/`undefined`/`NaN`. |
| JS.J4 | Array methods (iteration and mutation), spread and destructuring. |
| JS.J5 | The asynchronous nature of JS: callbacks, promises, `async`/`await` basics. |
| JS.J6 | Modern syntax (ES2015 onwards): template literals, arrow functions, optional chaining, `??`, newer object and array methods. |
| JS.M1 | Implicit coercion vs explicit conversion, `==` vs `===`, truthy and falsy, and the usual pitfalls. |
| JS.M2 | Iterables: `for...of` vs `for...in`, Map, Set, WeakMap and WeakSet. |
| JS.M3 | The full async model: promise states, chaining, combinators (`all`, `allSettled`, `race`, `any`), creating custom promises, microtasks vs macrotasks, generators. |
| JS.M4 | Prototypes and classes: prototype chain, constructor functions, `new`, inheritance, `static`, private fields. |
| JS.SM1 | Closures and lexical scope: data privacy, factories, memoization and their memory impact. |
| JS.SM2 | `this` in every context (global, method, constructor, callback), `bind`/`call`/`apply`, lexical `this` in arrow functions. |
| JS.SM3 | ES Modules: named vs default, dynamic imports, module scope, differences from CommonJS. |
| JS.SM4 | Binary data: `ArrayBuffer`, typed arrays, `DataView`. |
| JS.S1 | Memory: stack vs heap, garbage collection, common causes of memory leaks, profiling with DevTools, recursion and the call stack. |
| JS.S2 | Metaprogramming: Symbols, the iteration protocol, Proxy and Reflect. |
| JS.E1 | Internals: how a JS engine parses and runs code, AST, the ECMAScript specification and TC39 proposals. |

**How it is verified**: "predict the output" exercises (event loop, `this`, coercion, closures in loops) and small implementations (`Promise.all`, `debounce`, `deepClone`, `memoize`).

## TS — TypeScript

| ID | Competency |
|---|---|
| TS.J1 | What TS adds over JS, installing and compiling, basic `tsconfig`. |
| TS.J2 | Basic types, arrays, tuples, enums, objects, `interface` vs `type`. |
| TS.J3 | Typed functions: optional, default and rest parameters, return types. |
| TS.J4 | Classes and interfaces in TS: access modifiers, abstract classes, `implements`. |
| TS.J5 | Basic generics in functions, interfaces and classes, with constraints. |
| TS.M1 | Narrowing: type guards (`typeof`, `in`, `instanceof`, `is` predicates), discriminated unions and exhaustiveness. |
| TS.M2 | Assertions: `as`, `as const`, `satisfies`, the non-null operator and its risks. |
| TS.M3 | Unions, intersections and literal types. |
| TS.M4 | The `keyof` and `typeof` type operators; when to use `any`, `unknown`, `never` and `void`. |
| TS.M5 | Decorators (the experimental ones used by frameworks, and the TS 5 standard ones). |
| TS.SM1 | Built-in utility types: `Partial`, `Required`, `Readonly`, `Record`, `Pick`, `Omit`, `ReturnType`, `Parameters`, etc. |
| TS.SM2 | Advanced function types: overloads, call signatures and construct signatures. |
| TS.SM3 | Conditional types and `infer`, and how they distribute over unions. |
| TS.SM4 | Mapped types, key remapping and template literal types. |
| TS.S1 | Designing custom utility types, complex conditional types (filtering with `never`), indexed access types. |
| TS.S2 | `tsconfig` in depth (`strict` flags, module resolution, `paths`, `target`/`lib`, project references), `.d.ts` declaration files, modules and namespaces. |

**How it is verified**: by writing types (for example `DeepPartial<T>`, or a type that extracts the function-typed keys) and by explaining compiler errors.

## RE — React

| ID | Competency |
|---|---|
| RE.J1 | Components, JSX, props, event handling. |
| RE.J2 | `useState` and `useEffect`; what `useMemo` and `useCallback` solve. |
| RE.J3 | What triggers a re-render and what a component's lifecycle looks like. |
| RE.J4 | Virtual DOM, reconciliation and keys. |
| RE.J5 | Basic component tests. |
| RE.M1 | Advanced hooks (`useRef`, `useReducer`, `useLayoutEffect`, `useMemo`, `useCallback`) and custom hooks. |
| RE.M2 | Composition patterns: HOC, render props, function as a child, children. |
| RE.M3 | Shared state: Context API, the Flux pattern and when a state manager is worth it (Redux Toolkit, Zustand). |
| RE.M4 | Fragment, Portal and Error Boundaries. |
| RE.M5 | Good practices: one effect per responsibility, avoiding prop drilling, KISS, DRY and YAGNI. |
| RE.M6 | Testing with React Testing Library; snapshots, when to use them and when not to. |
| RE.M7 | Styling strategies: global CSS, CSS modules, CSS-in-JS, Tailwind and utilities such as `classnames`. |
| RE.SM1 | Performance: profiling with React DevTools, flame graph, memoization used well and its anti-patterns. |
| RE.SM2 | Leak prevention: effect cleanup, cancelling stale requests, chained state updates. |
| RE.SM3 | Data fetching with libraries: TanStack Query, SWR, RTK Query, Apollo Client. |
| RE.SM4 | Large data: tables, virtualization, lazy loading, infinite scroll. |
| RE.SM5 | In-house component libraries and Storybook. |
| RE.S1 | Server rendering: SSR, SSG and ISR, hydration, Server Components, Next.js and Remix. |
| RE.S2 | Class components and their lifecycle methods (legacy code). |
| RE.S3 | Project structure and configuration: Vite, Next.js, bundlers, quality automation (ESLint, Prettier, TS). |

**How it is verified**: with a debugging scenario (for example, a `useEffect` with a race condition, or a list that re-renders in full) and with a code review of components.

## UI — HTML, CSS and accessibility

| ID | Competency |
|---|---|
| UI.J1 | Basic semantic HTML, box model, `display`, Flexbox, `position`, cascade and selector specificity. |
| UI.J2 | Responsive design and UI libraries (MUI, Ant Design, Chakra, shadcn/ui). |
| UI.M1 | Grid, media queries, mobile first, pseudo-classes and pseudo-elements, animations, preprocessors (Sass). |
| UI.M2 | Differences between CSS modules, CSS-in-JS and Tailwind, and the problems with CSS-in-JS. |
| UI.SM1 | Practical accessibility (keyboard, focus, `tabindex`, contrast, ARIA) and how to test it (axe, Lighthouse); CSS performance. |
| UI.S1 | WCAG guidelines (A, AA, AAA); data visualization with SVG and Canvas. |

## NO — Node.js (runtime)

| ID | Competency |
|---|---|
| NO.J1 | What Node is, its single-threaded model, writing and running code. |
| NO.J2 | Node's event loop and its phases, timers, `process.nextTick` vs `setImmediate`. |
| NO.J3 | HTTP and REST API design. |
| NO.M1 | Core modules: EventEmitter, Buffer, Stream, fs, path, process. |
| NO.M2 | Solving tasks independently with the most widely used libraries in the ecosystem. |
| NO.SM1 | Streams and Buffers in depth: backpressure, pipeline, transform streams. |
| NO.SM2 | Concurrency: cluster, worker_threads, PM2. |
| NO.SM3 | REST vs GraphQL: when to use each. |
| NO.S1 | Context and observability: AsyncLocalStorage, async_hooks, metrics and traces. |
| NO.S2 | Command of the standard library and of the ecosystem's usual patterns; guiding others. |

## LB — Backend frameworks and libraries

| ID | Competency |
|---|---|
| LB.J1 | Express: routing, middleware, error handling. |
| LB.J2 | HTTP clients (`fetch`, Axios), configuration via environment variables, validation (class-validator, Joi, Zod), structured logging (pino). |
| LB.J3 | Tests with Jest and test data generation. |
| LB.M1 | NestJS: modules, dependency injection, controllers, providers, pipes, guards, interceptors. |
| LB.M2 | ORMs and ODMs: Prisma, TypeORM, Sequelize, Mongoose. |
| LB.M3 | Application-level caching (cache-manager), HTTP tests with Supertest, mocking external HTTP with Nock. |
| LB.SM1 | Real time with WebSockets; RxJS basics. |
| LB.SM2 | API documentation with OpenAPI/Swagger; Redis client. |
| LB.S1 | gRPC and CQRS. |

## DB — Databases

| ID | Competency |
|---|---|
| DB.J1 | What a database is for; SQL vs NoSQL. |
| DB.J2 | Connecting Node to a database; connection pooling. |
| DB.J3 | CRUD and JOINs (inner, left, right). |
| DB.M1 | Modeling records in SQL and in NoSQL. |
| DB.M2 | Caching systems. |
| DB.M3 | Theory: transactions, ACID, isolation levels; reviewing other people's designs. |
| DB.M4 | Message queues and background jobs. |
| DB.SM1 | Data modeling and schema design with scale in mind. |
| DB.SM2 | Query optimization: how indexes work internally and how to read execution plans. |
| DB.SM3 | Caching layers with Redis or Memcached, and invalidation. |
| DB.S1 | Normalization in depth and NoSQL design patterns. |
| DB.S2 | Cloud: object storage (lifecycle, transfers), managed databases (RDS, Azure SQL), replication. |

## AR — Architecture and security

| ID | Competency |
|---|---|
| AR.J1 | Principles of at least one paradigm; OOP. |
| AR.J2 | Application lifecycle: startup, graceful shutdown, logging, configuration. |
| AR.J3 | What microservices are. |
| AR.M1 | Functional, object-oriented and procedural paradigms, and when each one fits. |
| AR.M2 | Security: authentication and authorization strategies, CORS, OWASP Top 10. |
| AR.M3 | OOP in depth and design patterns. |
| AR.M4 | Operations: scaling, monitoring and alerting. |
| AR.SM1 | Serverless architecture. |
| AR.SM2 | Microservices in depth vs modular monolith. |
| AR.SM3 | Choosing a paradigm and an architecture for a project, and justifying it to the team and the client. |
| AR.S1 | Solutions-architect mindset: solving project problems with the business in mind. |

## OP — DevOps

| ID | Competency |
|---|---|
| OP.J1 | What DevOps is; CI/CD principles. |
| OP.J2 | Basic Bash scripting. |
| OP.M1 | PM2 and cluster; Jenkins or GitHub Actions; Docker. |
| OP.SM1 | Implementing CI/CD pipelines following the team's guidelines. |
| OP.SM2 | Designing the project's own CI/CD and scaling it. |
| OP.S1 | Infrastructure as code (Terraform); Nginx as a reverse proxy. |
| OP.S2 | Deploying to Vercel, AWS, Netlify or GitHub Pages; CDN. |

## IN — General engineering

| ID | Competency |
|---|---|
| IN.J1 | Basic Git and debugging. |
| IN.J2 | The code review process and static analysis. |
| IN.M1 | Advanced Git: lifecycle, branching strategies, merge vs rebase, forks, stash. |
| IN.M2 | Package managers (npm, yarn, pnpm, npx), dev dependencies, lockfiles, semver. |
| IN.M3 | Project configuration: bundlers (webpack, Vite, tsc), `package.json` and scripts. |
| IN.M4 | Testing: the pyramid, unit, integration and e2e, mocks, snapshots. |
| IN.SM1 | Refactoring: splitting large components, single responsibility, planning and managing a refactor. |
| IN.S1 | Build and deploy: tree-shaking, code splitting; advanced e2e. |
| IN.S2 | Frontend architecture: data layer and view layer, file structure, entities and state. |

## SO — Soft skills and English

| ID | Competency |
|---|---|
| SO.J1 | Proactiveness: asks questions to understand, accepts feedback, pays attention to detail. |
| SO.J2 | Works in a team, communicates clearly, is reliable and manages their time. |
| SO.M1 | Works without direct supervision, owns their solutions and takes part as a reviewer. |
| SO.M2 | Talks directly with the client: gathers and refines requirements, demos their work. |
| SO.SM1 | Technical leadership: makes decisions, delegates and thinks critically. |
| SO.S1 | Strategic vision, mentoring, negotiation, presenting and justifying technical solutions to the client. |
| SO.EN | English: intermediate for Junior; **upper-intermediate (about B2)** from Strong Middle, enough for technical interviews and client meetings. |

**How it is verified**: with behavioral questions using the STAR method, and by explaining out loud what was built at the end of each milestone.
