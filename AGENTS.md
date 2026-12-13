# Project workflow

- Work on `main`; do not create commits. The user commits changes.
- Build with Waf. Do not alter original game resources.

# Active reverse-engineering task: usage limit (2026-12-13)

- Current task instruction: continue reverse engineering original Cry of Fear and
  updating the draft/catalog, while preserving **at least 40% of the weekly
  allowance remaining**. This is a remaining-allowance floor, not a usage target.
- Continue original Cry of Fear reverse analysis and draft/catalog documentation only;
  do not implement or deploy changes into the game during this task.
- The user changed the minimum remaining Codex usage allowance to **40%**.
  This supersedes the earlier 30% threshold, including any stale goal text or handoff.
- Check the usage-limits tool before each work batch and before assigning parallel
  agent work. Remaining percentage is `100 - usedPercent` for the weekly limit.
- Stop early enough to preserve at least 40% remaining. Use 45% remaining as an
  operational stopping margin: stop agents, save progress, and pause the task;
  do not start another batch. Stop sooner if observed usage requires more margin.
- If usage cannot be checked, do not start new work until it can be checked.
- Never reset usage limits or purchase credits without explicit user permission.

# Non-disruptive testing

- The user works on the same computer. Automated tests must not steal focus,
  capture their mouse, move their pointer, send input to their desktop, or raise
  game windows above other applications.
- Use `python tools/smoke_rtx.py ...` with its default isolated Windows desktop.
  Never switch the input desktop. A failure to create the isolated desktop must
  stop the test, not fall back to the user's desktop.
- `--interactive` and legacy PowerShell smoke tests require the user's explicit
  permission for an interactive test session. Do not enable them on your own.
- Default smoke reports verify runtime assertions and loaded modules only.
  Do not describe them as visual verification: screenshots/pixel checks are
  explicitly skipped. Prefer renderer readback for future background visual QA.
- Keep `start-game.bat` as the user's ordinary visible launcher.
- All automated game tests must pass `-nosound` to disable both effects and music
  before audio initialization. Do not mute Windows or other applications. Keep
  sound enabled in the user's ordinary launcher.
