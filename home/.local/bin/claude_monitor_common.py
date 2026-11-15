"""Shared by tmux-monitor and claude-monitor-tab.

Hook state goes stale when a turn ends without a Stop hook (user interrupt, rejected
permission prompt). reconcile() checks the pane's screen and only ever DOWNGRADES:
  waiting -> working/idle  if no approval UI is on screen
  working -> idle          if no spinner line is on screen and no subagents are open
It never upgrades idle -> working/waiting; the hooks own that.
"""
import re, subprocess

APPROVAL = re.compile(r'Do you want|Esc to cancel|\b1\. Yes\b')
# active-turn spinner line, e.g. "✻ Incubating… (3m 27s · ↓ 3.2k tokens)"; finished turns say "Sautéed for 12s"
SPINNER = re.compile(r'^\s*\S\s+\S+…\s+\(')
GRACE_SEC = 5  # don't second-guess events newer than this (spinner may not be drawn yet)


def screen_tail(pane_id, n=15):
    out = subprocess.run(['tmux', 'capture-pane', '-p', '-t', pane_id], capture_output=True, text=True).stdout
    return [l for l in out.splitlines() if l.strip()][-n:]


def reconcile(st, pane_id, now):
    """-> corrected state string for a hook state dict `st`."""
    state = st.get('state', 'idle')
    if state not in ('waiting', 'working'):
        return state
    if now - st.get('last_ts', 0) < GRACE_SEC:
        return state
    tail = screen_tail(pane_id)
    if state == 'waiting':
        if any(APPROVAL.search(l) for l in tail):
            return 'waiting'
        state = 'working'  # approval gone (answered or rejected): fall through to the working check
    if st.get('agents'):
        return 'working'
    if any(SPINNER.match(l) for l in tail):
        return 'working'
    return 'idle'
