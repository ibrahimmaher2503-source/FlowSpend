#!/usr/bin/env node
/**
 * Automatic Code Review Plugin for Claude Code (cross-platform Node.js)
 *
 * Adapted from https://github.com/NTCoding/claude-skillz/tree/main/automatic-code-review
 * Rewritten in Node.js to work on Windows, macOS, and Linux without jq dependency.
 *
 * Usage:
 *   node review-plugin.js log      — called by PostToolUse hook
 *   node review-plugin.js review   — called by Stop hook
 */

const fs = require("fs");
const path = require("path");
const os = require("os");

const COMMAND = process.argv[2];

if (!COMMAND) {
  process.stderr.write("Usage: node review-plugin.js {log|review}\n");
  process.exit(1);
}

function timestamp() {
  return new Date().toISOString();
}

function logFilePath(sessionId) {
  return path.join(os.tmpdir(), `event-log-${sessionId}.jsonl`);
}

function appendEvent(sessionId, event) {
  const file = logFilePath(sessionId);
  fs.appendFileSync(file, JSON.stringify(event) + "\n");
}

function readEvents(sessionId) {
  const file = logFilePath(sessionId);
  if (!fs.existsSync(file)) return [];
  return fs
    .readFileSync(file, "utf-8")
    .split("\n")
    .filter((l) => l.trim())
    .map((l) => {
      try {
        return JSON.parse(l);
      } catch {
        return null;
      }
    })
    .filter(Boolean);
}

function getSettingsPath() {
  return path.join(process.cwd(), ".claude", "settings.json");
}

function getRulesPath() {
  return path.join(
    process.cwd(),
    ".claude",
    "automatic-code-review",
    "rules.md"
  );
}

function getOrInitSettings(sessionId) {
  const settingsPath = getSettingsPath();
  const rulesPath = getRulesPath();

  let settings = {};
  if (fs.existsSync(settingsPath)) {
    try {
      settings = JSON.parse(fs.readFileSync(settingsPath, "utf-8"));
    } catch {
      settings = {};
    }
  }

  if (!settings.automaticCodeReview) {
    const initFlag = path.join(
      os.tmpdir(),
      `code-review-initialized-${sessionId}`
    );
    if (!fs.existsSync(initFlag)) {
      // Ensure directory exists
      fs.mkdirSync(path.dirname(rulesPath), { recursive: true });

      settings.automaticCodeReview = {
        enabled: true,
        fileExtensions: [], // empty = all files
        rulesFile: ".claude/automatic-code-review/rules.md",
      };

      fs.mkdirSync(path.dirname(settingsPath), { recursive: true });
      fs.writeFileSync(settingsPath, JSON.stringify(settings, null, 2));

      // Copy default rules if none exist
      if (!fs.existsSync(rulesPath)) {
        const defaultRules = path.join(__dirname, "default-rules.md");
        if (fs.existsSync(defaultRules)) {
          fs.copyFileSync(defaultRules, rulesPath);
        }
      }

      process.stderr.write(
        "✅ automatic-code-review plugin initialized!\n" +
          "   Updated: .claude/settings.json\n" +
          "   Rules:   .claude/automatic-code-review/rules.md\n" +
          "   Customize rules.md for your project.\n"
      );

      fs.writeFileSync(initFlag, "");
    }
  }

  return settings.automaticCodeReview || { enabled: true, fileExtensions: [] };
}

function fileMatchesExtensions(filePath, extensions) {
  // Empty array = match all files
  if (!extensions || extensions.length === 0) return true;
  const ext = path.extname(filePath).replace(".", "");
  return extensions.includes(ext);
}

// ── LOG command ──────────────────────────────────────────────────────────────

function cmdLog() {
  let input = "";
  process.stdin.setEncoding("utf-8");
  process.stdin.on("data", (chunk) => (input += chunk));
  process.stdin.on("end", () => {
    let data;
    try {
      data = JSON.parse(input);
    } catch {
      process.exit(0);
    }

    const toolName = data.tool_name || "";
    const sessionId = data.session_id || "";
    const filePath = (data.tool_input && data.tool_input.file_path) || "";

    if (!sessionId) process.exit(0);

    const config = getOrInitSettings(sessionId);
    if (config.enabled === false) process.exit(0);

    // Only track Write/Edit/MultiEdit tools
    if (!["Write", "Edit", "MultiEdit"].includes(toolName)) process.exit(0);
    if (!filePath) process.exit(0);

    // Check extension filter
    if (!fileMatchesExtensions(filePath, config.fileExtensions)) {
      process.exit(0);
    }

    appendEvent(sessionId, {
      timestamp: timestamp(),
      event: "file_modified",
      file: filePath,
      tool: toolName,
    });

    process.exit(0);
  });
}

// ── REVIEW command ───────────────────────────────────────────────────────────

function cmdReview() {
  let input = "";
  process.stdin.setEncoding("utf-8");
  process.stdin.on("data", (chunk) => (input += chunk));
  process.stdin.on("end", () => {
    let data;
    try {
      data = JSON.parse(input);
    } catch {
      process.exit(0);
    }

    const sessionId = data.session_id || "";
    if (!sessionId) process.exit(0);

    const config = getOrInitSettings(sessionId);
    if (config.enabled === false) process.exit(0);

    const events = readEvents(sessionId);

    // Find last review_triggered index
    let lastReviewIdx = -1;
    events.forEach((e, i) => {
      if (e.event === "review_triggered") lastReviewIdx = i;
    });

    // Collect unique modified files since last review
    const filesSet = new Set();
    events.forEach((e, i) => {
      if (i > lastReviewIdx && e.event === "file_modified") {
        filesSet.add(e.file);
      }
    });

    if (filesSet.size === 0) process.exit(0);

    const filesList = [...filesSet].sort();

    // Log review event
    appendEvent(sessionId, {
      timestamp: timestamp(),
      event: "review_triggered",
      files: filesList,
    });

    const filesMarkdown = filesList.map((f) => `- ${f}`).join("\n");

    process.stderr.write(
      `📋 CODE REVIEW REQUIRED\n\n` +
        `Files modified since last review:\n${filesMarkdown}\n\n` +
        `INSTRUCTION: Use the Task tool with subagent_type "automatic-code-reviewer". ` +
        `Pass only the file list as the prompt. The agent will follow its configured review procedure.\n\n` +
        `After receiving review results:\n` +
        `1. Show all findings to the user\n` +
        `2. Evaluate each finding against ONE heuristic: "What results in highest quality code?"\n\n` +
        `   The ONLY valid reasons to skip feedback:\n` +
        `   - IMPOSSIBLE: You tried to fix it and cannot satisfy the feedback, product requirements, lint rules, AND test coverage simultaneously.\n` +
        `   - CONFLICTS WITH REQUIREMENTS: The feedback directly contradicts explicit product requirements\n` +
        `   - MAKES CODE WORSE: Applying the feedback would genuinely degrade code quality\n\n` +
        `   NEVER VALID (reject these excuses from yourself):\n` +
        `   - "Too much time" / "too complex" → not your call, do the work\n` +
        `   - "Out of scope" → if you touched the code, it's in scope\n` +
        `   - "Inconsistent with existing code" → fix the existing code too\n` +
        `   - "Pre-existing code" / "didn't write this" → present value/effort, let user decide\n` +
        `   - "Only renamed/moved" → touching a file puts it in scope\n` +
        `   - "Would require large refactor" → present value/effort, let user decide\n` +
        `   - Any argument that results in lower quality code\n\n` +
        `3. For each finding:\n` +
        `   - NO VALID SKIP REASON → fix it\n` +
        `   - VALID SKIP REASON → skip it, cite which reason + specific justification\n` +
        `   - UNCERTAIN → ASK the user\n` +
        `4. Summarize: what was fixed, what was skipped (and why), what needs user decision\n\n` +
        `Default to fixing. When in doubt, ask the user.\n`
    );

    // Output file list to stdout for the hook
    process.stdout.write(filesMarkdown + "\n");

    // Exit code 2 signals Claude Code to process stderr as instructions
    process.exit(2);
  });
}

// ── MAIN ─────────────────────────────────────────────────────────────────────

switch (COMMAND) {
  case "log":
    cmdLog();
    break;
  case "review":
    cmdReview();
    break;
  default:
    process.stderr.write(`Error: unknown command: ${COMMAND}\n`);
    process.stderr.write("Usage: node review-plugin.js {log|review}\n");
    process.exit(1);
}
