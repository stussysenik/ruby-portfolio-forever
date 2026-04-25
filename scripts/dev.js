#!/usr/bin/env bun
import { spawn } from "child_process";

const commands = [
  { name: "web", cmd: "bin/rails", args: ["server"], env: { ...process.env, RUBY_DEBUG_OPEN: "true" } },
  { name: "js", cmd: "bun", args: ["run", "build", "--", "--watch"] },
  { name: "css", cmd: "bun", args: ["run", "build:css", "--", "--watch"] },
];

const colors = {
  web: "\x1b[36m",   // cyan
  js: "\x1b[33m",    // yellow
  css: "\x1b[35m",   // magenta
  reset: "\x1b[0m",
};

const children = [];

function prefix(name, data) {
  const color = colors[name] || "";
  return data
    .toString()
    .split("\n")
    .filter((line) => line.length > 0)
    .map((line) => `${color}[${name}]${colors.reset} ${line}`)
    .join("\n");
}

for (const { name, cmd, args, env } of commands) {
  const child = spawn(cmd, args, {
    stdio: ["ignore", "pipe", "pipe"],
    env: env || process.env,
    detached: true,
  });

  child.stdout.on("data", (data) => console.log(prefix(name, data)));
  child.stderr.on("data", (data) => console.error(prefix(name, data)));

  children.push({ name, child });
}

function shutdown(signal) {
  for (const { child } of children) {
    if (!child.killed) {
      try {
        process.kill(-child.pid, signal);
      } catch {
        try {
          child.kill(signal);
        } catch {}
      }
    }
  }
}

process.on("SIGINT", () => shutdown("SIGINT"));
process.on("SIGTERM", () => shutdown("SIGINT"));

for (const { name, child } of children) {
  child.on("exit", (code, sig) => {
    const reason = sig ? `signal ${sig}` : `code ${code}`;
    console.log(`${colors[name]}[${name}]${colors.reset} exited with ${reason}`);
  });
}
