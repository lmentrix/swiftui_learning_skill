#!/usr/bin/env node
// Installs the swiftui-tutor skill into Claude Code's skills folder.
//   npx github:lmentrix/swiftui_learning_skill            -> ~/.claude/skills/swiftui-tutor
//   npx github:lmentrix/swiftui_learning_skill --project  -> ./.claude/skills/swiftui-tutor
//   ... --dir <path>                                       -> <path>/swiftui-tutor
//   ... --force                                            -> overwrite an existing install
//   ... --uninstall                                        -> remove it

"use strict";
const fs = require("fs");
const os = require("os");
const path = require("path");

const SKILL = "swiftui-tutor";
const source = path.join(__dirname, "..", "skills", SKILL);
const args = process.argv.slice(2);
const has = (flag) => args.includes(flag);

if (has("--help") || has("-h")) {
  console.log(`Install the ${SKILL} Claude skill.

Usage: npx github:lmentrix/swiftui_learning_skill [options]

Options:
  --project      install into ./.claude/skills (this project only)
  --dir <path>   install into <path>/${SKILL}
  --force        overwrite an existing install
  --uninstall    remove the installed skill
  -h, --help     show this help`);
  process.exit(0);
}

let base;
const dirIndex = args.indexOf("--dir");
if (dirIndex !== -1) {
  if (!args[dirIndex + 1]) {
    console.error("--dir needs a path");
    process.exit(1);
  }
  base = path.resolve(args[dirIndex + 1]);
} else if (has("--project")) {
  base = path.join(process.cwd(), ".claude", "skills");
} else {
  base = path.join(os.homedir(), ".claude", "skills");
}
const target = path.join(base, SKILL);

if (has("--uninstall")) {
  if (!fs.existsSync(target)) {
    console.log(`Nothing to remove at ${target}`);
    process.exit(0);
  }
  fs.rmSync(target, { recursive: true, force: true });
  console.log(`Removed ${target}`);
  process.exit(0);
}

if (!fs.existsSync(path.join(source, "SKILL.md"))) {
  console.error(`Skill files not found at ${source}`);
  process.exit(1);
}

if (fs.existsSync(target)) {
  if (!has("--force")) {
    console.error(`${target} already exists. Re-run with --force to overwrite it.`);
    process.exit(1);
  }
  fs.rmSync(target, { recursive: true, force: true });
}

fs.mkdirSync(base, { recursive: true });
fs.cpSync(source, target, { recursive: true });
console.log(`Installed ${SKILL} to ${target}`);
console.log("Start a new Claude Code session and ask: \"I want to learn SwiftUI\".");
