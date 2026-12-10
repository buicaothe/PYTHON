# Run a job on a schedule with cron

Cron starts a command at the times you write down. The machine can be logged out. The list of times is a crontab. Each user has their own crontab, and the machine has a system crontab for jobs that belong to the whole computer.

This note uses a user crontab. You edit it from the shell on Linux or macOS, or from Git Bash if cron is installed there. The course virtual machine is a straightforward place to try the commands.

## The five fields

A line has five time fields, then the command. A star means "every".

```text
minute  hour  day-of-month  month  day-of-week  command
```

| Field | Allowed values | Example |
| --- | --- | --- |
| minute | 0–59 | `15` is a quarter past |
| hour | 0–23 | `6` is 06:00 |
| day of month | 1–31 | `1` is the first day |
| month | 1–12 | `11` is November |
| day of week | 0–7 | `1` is Monday. `0` and `7` are both Sunday |

Names work in some crons: `mon`, `jan`. Numbers are the form to rely on.

When the day of the month and the day of the week are both restricted, cron runs the job when either field matches. `0 9 1 * 1` runs at 09:00 on the first of the month and at 09:00 on every Monday.

A slash steps through the range. `*/15` in the minute field is minute 0, 15, 30, and 45. A comma lists values: `1,15` is those two days. A hyphen is a range: `1-5` is Monday through Friday.

Short names replace the five fields:

| Name | Same as | When |
| --- | --- | --- |
| `@hourly` | `0 * * * *` | minute 0 of every hour |
| `@daily` | `0 0 * * *` | 00:00 every day |
| `@weekly` | `0 0 * * 0` | 00:00 on Sunday |
| `@monthly` | `0 0 1 * *` | 00:00 on the first |
| `@reboot` |  | once, when the machine starts |

The clock is the machine's clock. A virtual machine set to UTC runs a `6` in the hour field at 06:00 UTC, which is 08:00 in Finland during summer time and 07:00 during winter time.

## Examples

Each line is one job. The text after the `#` is a comment for this note. A real crontab can keep the comment on its own line.

```cron
# Every day at 06:15.
15 6 * * * /home/student/week-09/log-heartbeat.sh

# Every hour, at minute 0.
0 * * * * /home/student/week-09/log-heartbeat.sh

# Every 15 minutes.
*/15 * * * * /home/student/week-09/log-heartbeat.sh

# Weekday mornings at 07:30.
30 7 * * 1-5 /home/student/week-09/log-heartbeat.sh

# The first day of each month, at 09:00.
0 9 1 * * /home/student/week-09/log-heartbeat.sh
```

Write the command with a full path. Cron starts with a short `PATH`, so a bare name such as `python` or `log-heartbeat.sh` can fail even when the same name works in your terminal. The same rule applies to files the command reads and writes.

## A small job

Save this as `~/week-09/log-heartbeat.sh`. It appends one line each time it runs.

```bash
#!/bin/bash
echo "$(date --iso-8601=seconds) heartbeat" >> "$HOME/week-09/heartbeat.log"
```

Make it executable, and run it once by hand so you can see the log line before cron is involved.

```bash
mkdir -p ~/week-09
chmod +x ~/week-09/log-heartbeat.sh
~/week-09/log-heartbeat.sh
cat ~/week-09/heartbeat.log
```

Open your crontab. The first time, the tool asks which editor to use. `nano` is enough.

```bash
crontab -e
```

Put in one line. This runs the script every minute, which is convenient for a first test. Change it to a real schedule after the log line appears.

```cron
* * * * * /home/student/week-09/log-heartbeat.sh
```

Replace `/home/student` with the path `echo $HOME` prints.

`crontab -l` prints the saved lines. After a minute, `heartbeat.log` has a new line. A star in the minute field really does mean every minute, so take the test line out when you have seen it work.

Send the script's own messages to a file. Cron's default is to mail them to the user, and a machine with no mail setup keeps that output where you will not see it.

```cron
* * * * * /home/student/week-09/log-heartbeat.sh >> /home/student/week-09/heartbeat_sh.log 2>&1
```

`>>` appends the normal output. `2>&1` sends errors to the same file.

A job that finds the computer off is skipped. Cron does not go back and run it later. The next matching time is the next run.

## Commands you will use

```bash
crontab -e    # edit your jobs
crontab -l    # print your jobs
crontab -r    # remove all of your jobs
```

`crontab -r` clears the whole list. Print the list first when you only meant to delete one line.

On a machine that uses systemd, the system cron log is in the journal:

```bash
journalctl -u cron --since "1 hour ago"
```

Some machines name the unit `crond`. The script's own log file is the record that stays easy to read.

## Other ways to schedule work

Cron is one scheduler. The others below start a command on a clock as well. They differ in where the clock lives and what happens after the machine was off.

### systemd timers

On current Linux, systemd can start a service on a calendar. You write two small files: a `.service` that holds the command, and a `.timer` that holds the clock. `journalctl` keeps the output.

```ini
# ~/.config/systemd/user/heartbeat.service
[Service]
ExecStart=%h/week-09/log-heartbeat.sh
```

```ini
# ~/.config/systemd/user/heartbeat.timer
[Timer]
OnCalendar=*-*-* 06:15:00
Persistent=true

[Install]
WantedBy=timers.target
```

```bash
systemctl --user daemon-reload
systemctl --user enable --now heartbeat.timer
systemctl --user list-timers
```

`Persistent=true` runs a missed job after the machine comes back. A user timer runs for your account. A system timer, installed under `/etc/systemd/system/`, runs without a login.

### anacron

Anacron is for a computer that sleeps or powers off, such as a laptop. The schedule is in days, and the job runs after boot when the day's run was missed. It does not fire at a chosen minute. The daily and weekly scripts in `/etc/cron.daily` and `/etc/cron.weekly` are often handed to anacron.

### at

`at` runs a command once. There is no repeat.

```bash
at 18:30
```

Type the command, press Enter, then `Ctrl+D`. `atq` lists the waiting jobs. `atrm` removes one.

### Windows Task Scheduler

Windows has its own scheduler. The interface is Task Scheduler. The shell command is `schtasks`.

```bat
schtasks /create /sc daily /st 06:15 /tn heartbeat /tr C:\Users\YourName\week-09\log-heartbeat.bat
```

A `.bat` file is the Windows counterpart of the shell script. The task can wake the computer, and it can be set to run as soon as possible after a missed start.

### A schedule in CI

GitHub Actions, GitLab CI, and similar systems can start a workflow on a cron line. The clock is in the service, usually UTC, and the job runs on a runner in that service.

```yaml
on:
  schedule:
    - cron: '15 6 * * *'
```

The laptop can be closed. The workflow file in the repository is the schedule, so a change to it is reviewed like any other change. The runner has to be available, and a busy free tier can start the job later than the minute you wrote.

### A pipeline orchestrator

Airflow, Prefect, and Dagster schedule a pipeline: several steps, in order, with retries and a history of each run. The schedule is often a cron expression inside the tool. The tool itself is a service you install or pay for. A one-line script that appends a log line does not need one. A weekly load with a download, a clean, and a publish step can.

## Pros and cons

| Tool | Strengths | Costs |
| --- | --- | --- |
| cron | Already installed on Linux and macOS. One text line per job. Runs while you are logged out. | Skips a run when the computer is off. Easy to forget full paths. Output disappears unless you redirect it. Two day fields together mean "either day". |
| systemd timer | Logs in the journal. `Persistent=true` catches a missed run. The command and the clock are separate files. | Two files and a few `systemctl` commands. Common on Linux servers, absent on macOS and Windows. |
| anacron | Runs a missed daily job after the computer wakes. | Day-sized periods. The start time is "after boot", so the minute is not fixed. |
| at | One command, one time, then it is gone. | There is no repeat. A typo in the time waits until you notice. |
| Windows Task Scheduler | Built into Windows. Can catch up after a missed start. | A different syntax from cron. A task tied to one Windows account stays on that computer. |
| CI schedule | The schedule is in the repository. The laptop can be off. The run is logged next to the code. | The clock is usually UTC. The runner may start late. Secrets and permissions belong to the CI service. |
| Orchestrator | Retries, step order, and a page that shows each run. Several people can own one pipeline. | Another service to run. More to learn than a single crontab line. |

Cron is the right first tool when the computer stays on and the job is one command. A laptop that sleeps wants anacron or a systemd timer with `Persistent=true`. A job that should run when nobody's computer is on belongs in CI or on a server. A pipeline with several dependent steps belongs in an orchestrator, which can still use a cron expression for the clock.
