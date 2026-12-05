# Battery and background optimization

[Handbook documentation](../README.md) · [Section index](index.md)

I recommend adjusting Android's battery settings only when a real workload needs to stay running. The settings reduce interruptions but cannot guarantee uptime.

## 1. Allow background operation

Open Android Settings → Apps → Termux → Battery (the names vary by Android version and vendor). Choose Unrestricted or Don't optimize if available. Allow required notifications so you can see ongoing sessions. Some manufacturers have additional background or auto-start controls.

For a matching Termux add-on that needs to run in the background, check that add-on's own battery permissions too. See [Termux:API](../tools/termux-api.md) for build-specific requirements.

## 2. Use a wake lock for a task

A wake lock keeps the CPU available while the screen sleeps; it does not prevent force-stop, low-memory kills or phantom-process limits. In Termux, confirm the wake-lock commands exist:

```bash
command -v termux-wake-lock
command -v termux-wake-unlock
```

For a task where you are the sole wake-lock owner:

```bash
termux-wake-lock
# Run your long-running task in this session.
# When the task is finished:
termux-wake-unlock
```

Do not unlock another running task's shared wake lock. Avoid leaving a lock enabled indefinitely. Use the Termux notification's release action where available if a session is interrupted.

## 3. Check whether background work survives

Run a harmless test in a Termux session:

```bash
for i in 1 2 3 4 5 6; do date >> "$HOME/background-test.log"; sleep 10; done
```

Turn the screen off while the test runs, then return and inspect `cat "$HOME/background-test.log"`. Six new timestamps are expected on an uninterrupted run; earlier test results may also appear. If timestamps stop early, check Android restrictions and [phantom-process guidance](../development/android/adb.md). Avoid disabling safety limits unless you understand the impact.

## 4. Balance reliability and heat

Use [background services and tmux](background-processes.md) for session management, monitor battery drain, and stop idle servers. For continuously available services, I recommend a dedicated host instead of depending on a phone's battery and Android scheduler.

Reference: [Termux app documentation](https://github.com/termux/termux-app/wiki).
