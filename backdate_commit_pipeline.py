#!/usr/bin/env python3
"""Interactive backdated git commit pipeline for Database-Management-Systems-SQL-Design.

Creates 2-5 (configurable) commits per day for Day-01 .. Day-30 (2025-04-01 .. 2025-04-30),
stamped with daytime timestamps in +05:30, then optionally pushes to origin main.
"""
import os
import json
import random
import subprocess
from datetime import datetime, date, timedelta
from pathlib import Path

ROOT = Path(__file__).resolve().parent
START = date(2025, 4, 1)
TZ = "+05:30"
ROOT_FILES = ["README.md", "repo_metadata.json", "backdate_commit_pipeline.py"]


def git(*args, env=None, timeout=15, check=True):
    """Run a git command inside the repo with a timeout."""
    return subprocess.run(["git", *args], cwd=ROOT, env=env, capture_output=True,
                          text=True, timeout=timeout, check=check)


def ask_int(prompt, default):
    raw = input(f"{prompt} [default {default}]: ").strip()
    try:
        return max(1, int(raw)) if raw else default
    except ValueError:
        print(f"  Invalid number, using {default}.", flush=True)
        return default


def setup_repo():
    lock = ROOT / ".git" / "index.lock"
    if lock.exists():
        lock.unlink()
        print("Removed stale .git/index.lock", flush=True)
    if not (ROOT / ".git").exists():
        git("init")
        git("branch", "-M", "main")
        print("Initialised new git repository on branch main", flush=True)
    for key, label in (("user.name", "Git user.name"), ("user.email", "Git user.email")):
        cur = git("config", key, check=False).stdout.strip()
        if not cur:
            git("config", key, input(f"{label} is not set. Enter value: ").strip() or "student")


def set_remote(url):
    if not url:
        return
    existing = git("remote", check=False).stdout.split()
    git("remote", "set-url" if "origin" in existing else "add", "origin", url)


def make_times(day_date, n):
    """Return n sorted daytime timestamps (09:00-20:59) for the given date."""
    minutes = sorted(random.sample(range(9 * 60, 21 * 60), n))
    return [f"{day_date.isoformat()}T{m // 60:02d}:{m % 60:02d}:{random.randint(0, 59):02d}{TZ}"
            for m in minutes]


def split_chunks(items, n):
    """Spread items over n chunks (some may be empty when items < n)."""
    chunks = [[] for _ in range(n)]
    for i, item in enumerate(items):
        chunks[i * n // max(len(items), 1)].append(item)
    return chunks


def commit(paths, message, stamp):
    for p in paths:
        git("add", "--", str(p))
    if git("diff", "--cached", "--quiet", check=False).returncode == 0:
        return False  # nothing staged
    env = dict(os.environ, GIT_AUTHOR_DATE=stamp, GIT_COMMITTER_DATE=stamp)
    git("commit", "-m", message, env=env)
    return True


def main():
    print("=== Backdated commit pipeline: Database-Management-Systems-SQL-Design ===", flush=True)
    setup_repo()
    url = input("Empty GitHub repository URL (blank to skip remote): ").strip()
    set_remote(url)
    lo = ask_int("Minimum commits per day", 2)
    hi = max(lo, ask_int("Maximum commits per day", 5))

    summary = []
    for i in range(30):
        day_no = i + 1
        d = START + timedelta(days=i)
        folder = ROOT / f"Day-{day_no:02d}"
        meta = json.loads((folder / "metadata.json").read_text(encoding="utf-8"))
        messages = meta["commit_messages"]
        files = sorted(p.relative_to(ROOT) for p in folder.iterdir() if p.is_file())
        if day_no == 1:
            files = [Path(f) for f in ROOT_FILES if (ROOT / f).exists()] + files
        n = random.randint(lo, hi)
        times = make_times(d, n)
        made = 0
        for k, chunk in enumerate(split_chunks(files, n)):
            msg = messages[k % len(messages)]
            if not chunk:  # no new files left: add a clean revision note to the day README
                readme = folder / "README.md"
                with readme.open("a", encoding="utf-8") as fh:
                    fh.write(f"\n> Revision note {k + 1}: reviewed definitions and examples for Day-{day_no:02d}.\n")
                chunk = [readme.relative_to(ROOT)]
            if commit(chunk, msg, times[k]):
                made += 1
        summary.append((f"Day-{day_no:02d}", d.isoformat(), made))
        print(f"[{day_no:02d}/30] {d.isoformat()} -> {made} commit(s)", flush=True)

    print("\n+----------+------------+---------+", flush=True)
    print("| Day      | Date       | Commits |", flush=True)
    print("+----------+------------+---------+", flush=True)
    for name, dt, cnt in summary:
        print(f"| {name:<8} | {dt} | {cnt:>7} |", flush=True)
    print("+----------+------------+---------+", flush=True)
    print(f"Total commits: {sum(c for _, _, c in summary)}", flush=True)

    if input("Push all commits to origin main now? [y/N]: ").strip().lower() == "y":
        res = git("push", "-u", "origin", "main", timeout=120, check=False)
        print(res.stdout or res.stderr, flush=True)
    else:
        print("Skipped push. Run: git push -u origin main", flush=True)


if __name__ == "__main__":
    main()
