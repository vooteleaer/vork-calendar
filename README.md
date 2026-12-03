# vØrk Calendar

Calendars on [vØrk storage](https://github.com/vooteleaer/vork-storage): the `type=event` records of its ADR-0024. Each library holding events is a calendar: your own (`me`), a family's (a club's library, shared with its members), work's.

> A demo app of [vØrk storage](https://github.com/vooteleaer/vork-storage), the storage that runs as an app on the vØrk network. To try it, start with [getting started](https://github.com/vooteleaer/vork-storage/blob/main/docs/getting-started.md). The app was first written for retifs, vØrk storage's predecessor, and moved here with its history.
>
> **Get it** from the [releases](https://github.com/vooteleaer/vork-calendar/releases): Debian and Ubuntu (`.deb`, Debian 13 / Ubuntu 24.04 and newer) and Haiku (`.hpkg`), beside vØrk and [vØrk storage](https://github.com/vooteleaer/vork-storage/releases).

- A month to pick a day from (days with something on are marked), the calendars to show, and the day's events with what's coming up in the next two weeks.
- Events: title, all day or from–until, where, a note, repeating (every day, week, month or year; RFC 5545 rules, months without the day skipped), and who: attendees are your contacts (`attendee:<contact id>`), and their cards in vØrk Contacts list the events they're at.
- Birthdays come from the contacts you can see, shown yearly with the age when the year is known, never copied into events.
- **Sharing** (ADR-0024): a calendar is a library, so it's shared the way libraries are. *Member*: an invitation to read and write it (a colleague joining the CAFA calendar). *Reader*: a link to all of it. *Free/busy*: a share without titles, places, notes or people (a partner finding a time). And one event alone: a share of just it, kept up to date, so a client sees the meeting move. Links carry `view=calendar`, so whatever opens them joins the library and shows it in a calendar. Shares aren't listed as calendars of their own.
- Updates as the libraries change, here or on another device.

ADR numbers are vØrk storage's ([`docs/storage/adr`](https://github.com/vooteleaer/vork-storage/tree/main/docs/adr) in the vork repository).

`core/` talks to `vorkd` (the vØrk storage daemon) through libvork, from the [vork-storage](https://github.com/vooteleaer/vork-storage) repository checked out next to this one (`../vork-storage`); `gtk/` is the Linux front end (GTK 4, libadwaita). `haiku/` is the Haiku front end with the Haiku API over the same core (`haiku/capi`, JSON in and out): build it on Haiku with `haiku/build.sh`, package it with `haiku/package.sh` (it needs the vØrk storage package). Build on Linux (or WSL): `cargo build -p vork-calendar-gtk`. For demos, `VORK_CALENDAR_DATE=YYYY-MM-DD` opens a day and `VORK_CALENDAR_SNAPSHOT=<file.png>` draws the window to a file every 2 s.

## License

[MIT](LICENSE)
