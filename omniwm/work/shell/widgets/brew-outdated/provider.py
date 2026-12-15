#!/opt/homebrew/bin/python3
"""Publish the outdated count and run Homebrew upgrades on explicit clicks."""

import json
import os
import select
import signal
import subprocess
import sys


def outdated():
    try:
        result = subprocess.run(
            ["/opt/homebrew/bin/brew", "outdated", "--json=v2"],
            env={**os.environ, "HOMEBREW_NO_AUTO_UPDATE": "1"},
            capture_output=True, check=True, timeout=30,
        )
        packages = json.loads(result.stdout)
        return sum(len(packages[key]) for key in ("formulae", "casks"))
    except (OSError, ValueError, TypeError, KeyError, subprocess.SubprocessError):
        return None


def publish(*frame):
    print(json.dumps(frame), flush=True)


def action(line):
    try:
        frame = json.loads(line)
    except ValueError:
        return None
    if (isinstance(frame, list) and len(frame) == 4 and frame[0] == "action"
            and isinstance(frame[1], str)):
        return frame[1], frame[2]
    return None


shutdown_requested = False


def request_shutdown(*_):
    global shutdown_requested
    shutdown_requested = True


def upgrade(connection):
    if shutdown_requested:
        raise SystemExit(0)
    try:
        child = subprocess.Popen(
            ["/opt/homebrew/bin/brew", "upgrade"],
            env={**os.environ, "HOMEBREW_NO_AUTO_UPDATE": "1"},
            stdin=subprocess.DEVNULL, stdout=sys.stderr, start_new_session=True,
        )
    except OSError:
        return False
    completed = False
    try:
        while True:
            if shutdown_requested:
                raise SystemExit(0)
            if child.poll() is not None:
                break
            if select.select([connection], [], [], 0.25)[0]:
                line = connection.readline()
                if not line:
                    raise SystemExit(0)
                request = action(line)
                if request:
                    publish("result", request[0], False, "Homebrew upgrade already running")
        completed = True
        return child.returncode == 0
    finally:
        if not completed:
            # Stop Brew and its subprocesses before OmniWM retires the provider.
            signal.signal(signal.SIGTERM, signal.SIG_IGN)
            try:
                os.killpg(child.pid, signal.SIGTERM)
                select.select([], [], [], 0.5)
                child.poll()
                os.killpg(child.pid, signal.SIGKILL)
            except ProcessLookupError:
                pass
            child.wait(timeout=1)


if __name__ == "__main__":
    signal.signal(signal.SIGTERM, request_shutdown)
    # Avoid buffered read-ahead hiding actions or EOF from select().
    connection = os.fdopen(sys.stdin.fileno(), "rb", buffering=0, closefd=False)
    publish("state", "outdated", outdated())
    while not shutdown_requested:
        if not select.select([connection], [], [], 1800)[0]:
            publish("state", "outdated", outdated())
            continue
        line = connection.readline()
        if not line:
            break
        request = action(line)
        if not request:
            continue
        request_id, name = request
        if name != "upgrade":
            publish("result", request_id, False, "Unknown Homebrew action")
            continue
        ok = upgrade(connection)
        publish("state", "outdated", outdated())
        publish("result", request_id, ok, None if ok else "Homebrew upgrade failed")
