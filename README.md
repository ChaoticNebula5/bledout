# bledout

Find out why your laptop bled out overnight.

Your laptop was at 60% when you shut the lid, and dead in the morning. bledout reads the logs that Linux already keeps and draws the last three weeks: when the laptop was awake, asleep or off, when it died, and what the battery was doing. It's a single command, written in [Blood](https://github.com/anomalyco/blood).

![Three weeks as one row of bars per day. One day is chosen, and below it a list says that the laptop kept waking up 46 times with the lid shut until the battery ran out](images/timeline.png)

There's nothing to set up and nothing runs in the background. It works the first time you run it, for days that have already passed.

## Install

You need Linux with systemd. To build it, install [Blood](https://github.com/anomalyco/blood#readme), [just](https://just.systems/) and Clang 16 or newer.

```sh
git clone https://github.com/ChaoticNebula5/bledout.git
cd bledout
just install
bledout
```

This puts bledout in `~/.local/bin`. If your shell can't find it, add that folder to your `PATH`. To only try it, run `just build` and `./bledout --demo`, which shows made-up history.

If bledout says that you aren't allowed to read the system log, run the command it prints, then log out and back in.

## Use

| Key | |
| --- | --- |
| `↑` `↓` or `k` `j` | Pick a day |
| `b` | Switch between the timeline and the battery |
| `t` | Next theme: blood, midnight, forest, orchid |
| `q`, `Esc`, `Enter` | Quit. The timeline stays in your terminal |

```sh
bledout --plain   # no colors, and a list of what went wrong, to paste somewhere
bledout --demo    # made-up history, for screenshots
```

Each row is a day. A tall bar means awake, a half bar asleep, dots mean off, and ✖ is where it died. The wider your terminal, the more detail you get, from an hour per character down to ten minutes. Stripes mean that it kept waking up, like a laptop in a bag that won't stay asleep.

In the battery view, the height of a bar is how full the battery was. The line on top says how much it loses an hour, asleep and awake.

![The same days with bars that rise while charging and fall while in use](images/battery.png)

## How it knows

| What | From |
| --- | --- |
| Starts, shutdowns, sleeps and the lid | The systemd journal |
| "Died" | The journal of that session ends without a shutdown |
| "The battery ran out" | There was a low battery warning in the last 15 minutes awake, or the last known level was 5% or less |
| Battery levels | [UPower](https://upower.freedesktop.org/), which most desktops use |

bledout only reads. It never connects to the internet, and the only file it writes is `~/.config/bledout/theme`, when you pick another theme.

## What it can't know

- **Why every death happened.** After a crash, a freeze or a long press on the power button, the log just stops. bledout then says so, along with how much battery was left.
- **The exact moment.** A death is shown at the last log entry, so it may have come a little later. Asleep, that can be hours.
- **What another system did.** If you also run Windows, that time shows as off. When the battery drained meanwhile, bledout says that it may have been on.
- **Battery levels from more than about a week ago,** because UPower forgets them. With two batteries in one laptop it doesn't show any.

It has only been used on one laptop so far, with Fedora. If yours shows something odd, please open an issue with the output of `bledout --plain`.

## Develop

```sh
just check   # typecheck, lint and test
just run
```

The tests use made-up logs, so they don't need systemd or a battery. `NO_COLOR` is respected, and terminals with fewer colors get the nearest ones.

## License

[MIT](LICENSE)
