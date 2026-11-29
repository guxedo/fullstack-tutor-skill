# Fullstack React + Node.js Tutor

An [Agent Skill](https://agentskills.io) that turns your coding agent into a tutor for **Full Stack React.js + Node.js** roles (Strong Middle to Senior). It follows a block-based syllabus, has you build a real project from scratch (JobTrail, a job application tracker), runs drills and mock interviews in English, and tracks your progress in a `PROGRESS.md` file inside your project.

It uses the open `SKILL.md` format, so the same skill works in Claude Code, Claude Desktop / claude.ai, OpenAI Codex, Cursor, Gemini CLI, Google Antigravity, Devin, Windsurf and GitHub Copilot.

## What's inside

| File | What it is |
|---|---|
| [`SKILL.md`](skills/tutor-fullstack-react-node/SKILL.md) | The tutor itself: session flow, modes, teaching rules, project milestones, mock interview, `PROGRESS.md` template. |
| [**Competency matrix**](skills/tutor-fullstack-react-node/references/competency-matrix.md) | What is expected per area (JS, TS, React, UI, Node, backend frameworks, databases, architecture, DevOps, engineering, soft skills) and per level (Junior → Expert). The target is Strong Middle. |
| [**Syllabus**](skills/tutor-fullstack-react-node/references/syllabus.md) | The study plan: reference courses, study order, and the JavaScript (JS-01…JS-27) and TypeScript (TS-01…TS-20) blocks with direct links to each Udemy lecture. |
| [`install.sh`](install.sh) / [`install.ps1`](install.ps1) | Installers for Linux/macOS and Windows. |

> The "Where to watch" links in the syllabus point to Udemy lectures and only open for someone enrolled in those courses. The gaps no course covers link to the TypeScript Handbook, MDN and javascript.info.

## Install

### Linux / macOS

```bash
git clone https://github.com/guxedo/fullstack-tutor-skill.git
cd fullstack-tutor-skill
./install.sh            # installs into every agent detected on your machine
```

Or in one line, without keeping a clone:

```bash
curl -fsSL https://raw.githubusercontent.com/guxedo/fullstack-tutor-skill/main/install.sh | bash -s -- --agent claude-code,codex
```

### Windows (PowerShell)

```powershell
git clone https://github.com/guxedo/fullstack-tutor-skill.git
cd fullstack-tutor-skill
.\install.ps1                         # detected agents
.\install.ps1 -Agent claude-code,cursor
```

If scripts are blocked, run `Set-ExecutionPolicy -Scope Process Bypass` first.

### Claude Desktop and claude.ai

These apps take skills as a ZIP upload instead of a folder:

```bash
./install.sh --zip      # creates dist/tutor-fullstack-react-node.zip
```

Then go to **Customize > Skills > Upload skill** and pick the ZIP. "Code execution and file creation" must be enabled in **Settings > Capabilities**. Skills you enable there also sync to Claude Code when you sign in with the same account.

### Options

| Option (bash / PowerShell) | What it does |
|---|---|
| `--agent LIST` / `-Agent LIST` | Comma-separated agents, or `all`. Default: the agents detected on the machine. |
| `--project DIR` / `-Project DIR` | Installs into a project's folders instead of your user folders, so the skill is committed with that repo. |
| `--link` / `-Link` | Symlinks (junction on Windows) instead of copying, so `git pull` in this repo updates every agent. |
| `--zip` / `-Zip` | Builds the ZIP for Claude Desktop / claude.ai. |
| `--uninstall` / `-Uninstall` | Removes the skill from the selected agents. |
| `--list` / `-List` | Shows each agent, its folder and whether it was detected. |

### Where each agent looks

| Agent | `--agent` | User folder (default) | Project folder (`--project`) |
|---|---|---|---|
| Claude Code | `claude-code` | `~/.claude/skills/` | `.claude/skills/` |
| OpenAI Codex | `codex` | `~/.agents/skills/` | `.agents/skills/` |
| Cursor | `cursor` | `~/.cursor/skills/` | `.cursor/skills/` |
| Gemini CLI | `gemini-cli` | `~/.gemini/skills/` | `.gemini/skills/` |
| Google Antigravity | `antigravity` | `~/.gemini/config/skills/` | `.agents/skills/` |
| Devin (CLI and Devin Local in Devin Desktop) | `devin` | `~/.config/devin/skills/` (Windows: `%APPDATA%\devin\skills\`) | `.devin/skills/` |
| Windsurf / Cascade | `windsurf` | `~/.codeium/windsurf/skills/` | `.windsurf/skills/` |
| GitHub Copilot | `copilot` | `~/.copilot/skills/` | `.github/skills/` |
| Claude Desktop / claude.ai | — | ZIP upload (`--zip`) | — |

Several agents also read other agents' folders (for example, Cursor and Devin read `~/.agents/skills/` and `~/.claude/skills/`). If you install for many agents at once, an agent may list the skill twice; install only for the agents you use to avoid that.

**Devin (cloud):** Devin picks up skills from `.agents/skills/` in any repository connected to your organization. To use the tutor there, install it into your practice project and commit it:

```bash
./install.sh --agent codex --project ~/code/jobtrail   # writes ~/code/jobtrail/.agents/skills/
```

**Alternative:** the open skills CLI can install straight from this repo: `npx skills add guxedo/fullstack-tutor-skill`.

## Use

1. Create an empty folder for your practice project and open your agent there.
2. Ask for the tutor, for example: *"Start the fullstack tutor"*, or type `/tutor-fullstack-react-node` where slash commands are supported (in Codex, `$tutor-fullstack-react-node`).
3. The first session asks for your background and English level, runs a 10-minute diagnostic, sets up the repo and creates `PROGRESS.md`. Every later session picks up from there.

Modes: **Block** (default: next syllabus block), **Project**, **Theory**, **Drill**, **Mock** (interview in English) and **Review** (spaced repetition of missed questions).

## Update

```bash
git pull && ./install.sh    # or install once with --link and just git pull
```

## Structure

```
.
├── README.md
├── install.sh
├── install.ps1
└── skills/
    └── tutor-fullstack-react-node/
        ├── SKILL.md
        └── references/
            ├── competency-matrix.md
            └── syllabus.md
```
