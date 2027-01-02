# Changelog

What changed for the people using StintControl, newest first. This list starts with the first public version.

## 0.4.0 - 2027-01-02

StintControl has a new app. It keeps what 0.3 could do, and planning, dashboard and team room use the same calculation as before.

**Before you update:** the new app needs the .NET 10 Desktop Runtime for x64 and the WebView2 Runtime, which Windows 11 already has. Your plans, pit times and races of 0.3 are copied at the first start. The data of 0.3 stays as it is.

- **Live timing** shows every car with gaps, sectors, pace and a track map. Columns can be moved, resized and hidden, and the text size can be changed. The map fits to the right of the table or below it.
- **Nearby rivals** shows the cars around you in your class with their stint laps.
- **Against the original plan** compares finish, stops and every stint with the plan you started with.
- **Forecast from the last clean laps:** choose 3, 5 or 10 laps, and let newer laps count more when the track changes.
- **Fuel saving** compares the plan with economical laps, a saved stop and an earlier or later stop.
- **Team room:** a plan of a teammate waits while you have changes of your own, and a table shows what it would change. Teammates can follow the live timing if the driver allows it, and get the exact fuel, VE and time at the pit exit. Everybody with 0.3 can still join.
- Engineers without Windows plan and follow the race in the browser.
- **Save a report:** select the version at the top right when something goes wrong. It holds the logs of this PC. Nothing is sent by itself.

Live data has been tested with simulated races only. Compare it with LMU before you rely on it.

## 0.3.45 - 2027-01-01

- Recognize LMU's short Hypercar class name "Hyper": no fallback to the selected fuel-only LMP2 class, virtual energy remains available, and the guarded pit service timing lookup can start.
- Show the reason the pit service timing lookup is waiting (session, garage, local control, unknown class, telemetry clock or stability countdown). Equivalent class aliases share the same one-attempt guard. No relaxation of loading or performance safeguards.

## 0.3.44 - 2027-01-01

- Recover missed race laps from LMU after 15 seconds of stable green running, only when a history gap exists. One request per race per connection, six-second deadline, eight MB response limit, no automatic retry. Loading, stale readings, pit lane and session changes cannot start or accept a request.
- Recovered laps are marked as missed, do not contribute to fuel or pace samples, and are included in the saved history immediately. All previous performance protections remain.

## 0.3.43 - 2027-01-01

- Automatic pit service timing lookup is enabled once per local car per connection after 15 seconds of stable practice or qualifying. It shares the manual request guard, six-second deadline and cancellation; no automatic retry, including after an error. Manual retry remains available.
- LMU responses missing required fields now identify the exact field instead of a generic dictionary error. Fuel-only classes no longer require virtual-energy fields. Invalid responses are not saved, and the car-list request is skipped if the first response fails validation.
- Missed-lap REST backfill remains paused; all session-loading performance protections remain.

## 0.3.42 - 2027-01-01

- Manual pit service timing lookup in Live data, available after 15 seconds of stable local practice or qualifying. One click starts one bounded request, without retries or changes to the selected plan.
- The loading/performance protections of 0.3.41 remain in place. Automatic LMU HTTP lookups and missed lap backfill remain disabled while the manual lookup is tested.

## 0.3.41 - 2027-01-01

- Critical session-loading performance fix: live UI updates are bounded and use background dispatcher priority. Hidden timing tables, track maps, race usage and history no longer rebuild for every live update.
- The companion app runs below normal process priority, polls loading/empty sessions less often and cancels without rendering when closed. Current-schema database reads no longer reserve a writer lock.
- Automatic LMU HTTP lookups for pit service times and missed lap backfill are temporarily disabled as a precaution. Live shared-memory timing, pit detection and saved refill data remain available.

## 0.3.40 - 2027-01-01

- Race Monitor shows S1 and S2 immediately when reported by LMU, with a dot identifying current-lap splits. S3 remains the last completed sector.
- Gap to class leader and Interval show available official race gaps from lap zero, lap deficits, and a marked timing-line fallback when both cars crossed the same lap. Practice and qualifying compare best laps in class.
- Current lap prediction starts after S1 with a usable reference and refines after S2. It uses recent clean sector samples or the SDK best-lap reference, and remains blank when unavailable or invalid.

## 0.3.39 - 2027-01-01

- Create a team room directly in StintControl: enter your name, a new room name and a password in Team room and select Create team room. You join the new room at once. The owner key appears below with a copy button. Save it, because it is not stored on your PC. Creating a room on the team dashboard page still works.

## 0.3.38 - 2027-01-01

- Race Monitor and Track map now use the seven LMU class reference colors and compact class codes supplied by Fabian: HY, P2, P2E, P3, GTE, GT3 and IC. ELMS LMP2 is distinguished from regular LMP2 in timing without changing its fuel-only strategy category.
- A sortable position-change column shows class places gained (green up arrow), lost (red down arrow), unchanged (gray zero) or unknown. The reference is the observed grid, or the first available race reading if the grid was not seen.
- Timing performance colors remain separate from class colors. Match the raw class identifiers with actual LMU scoring in the next live test.

## 0.3.37 - 2027-01-01

- LIVE estimates the distance, time, fuel and virtual energy to the first timing line after a confirmed pit service. The first partial outlap counts once; pit loss is not charged twice. Ambiguous exits wait for a valid crossing or offer the manual pit-exit correction. Remote room-only forecasts wait for the next crossing.
- New local Race Monitor with full-field scoring, class position and gaps, last and best laps, sectors, top speed, estimated current lap, and a selectable 3–10 clean-lap pace (default 5). The own team row stands out. Green and red compare to class median; purple marks the fastest valid known lap or sector only.
- Pitboard shows the same-class cars ahead and behind at each completed team lap, with the change since the preceding comparable lap. Different neighbours, uncertain gaps or interruption reset the comparison.
- Track map shows lap-distance positions, an in-memory trace made from observed circuit coordinates where covered, and equivalent time-loss arcs for a planned service stop and SG30. Unknown values stay blank; no imported circuit artwork or opponent data uploaded.
- Full-field scoring offsets and class palette still require a real LMU race to confirm. The room/web Race Monitor is not yet included.

## 0.3.36 - 2027-01-01

- Estimate the net pit loss after a complete, usable outlap. The original pit lane and stationary times remain visible. Enable measured pit loss in LIVE settings to use consistent measurements from the current race; otherwise keep the planned value.

## 0.3.35 - 2026-12-29

- Clearer overview above the Strategy table: laps, stops, pit loss, refuelling, tyres and race time are now tiles. Drivers, fair share and range stand below on labelled lines. Rule warnings only appear when there are any, with the text of the first one.
- Enter "Time left" in Pit exit and MANUAL as 4h33m20s or 4:33:20. Plain seconds still work.
- The reference for "Drive-through loss (s)" and its button now stand directly below the field. The button only appears when the reference differs from your value.
- History is now a real table, so values stand under their headings. Lap times are shown as minutes and seconds. The new column "Details" shows added fuel and VE, changed tyres and notes.

## 0.3.34 - 2026-12-29

- New card TRAFFIC on the Race Dashboard in LIVE. It shows when you are stuck behind other cars and how much time you lose per lap against your free laps.
- When you are stuck, LIVE checks whether a stop up to 5 laps from now gets you to the finish faster. It counts the time lost in traffic, the pit stop, and where you come back on track.
- "Move the stop" changes the live forecast with all later stints. "Restore the planned stop" takes it back. Your saved plan stays unchanged.
- Not yet checked in a real race. Compare the first calls with what you see in LMU.

## 0.3.33 - 2026-12-29

- "Transit (s)" is now called "Drive-through loss (s)". It is still the time lost by driving through the pit lane without stopping.
- New references for this value, from Lovely Track Data of 2026-12-29. They cover 39 of the 41 layouts instead of nine, for example 24 seconds for LMP2 at Road Atlanta.
- Strategy and New race say where a reference comes from. Most come from online races. The others are older estimates, and the app then names what online races show for other classes in the same pit lane.
- Your saved values stay. Select "Use reference value" in Strategy to take over a new value.

## 0.3.32 - 2026-12-28

- The table in Strategy has the new column Tyres left. It shows how many of the available tyres remain after each stop. A number below zero is red and means that tyres are missing.
- The column "Swap s" is now called "Driver swap s". It shows the extra seconds for a driver change that you entered in Strategy.

## 0.3.31 - 2026-12-28

- Stints counts the tyres. The line above the blocks shows how many of the available tyres the plan uses, and every block shows how many are left after its stop.
- If the plan needs more tyres than you entered in Available tyres, the line turns red and names the stop at which they run out. The blocks without enough tyres are marked too.
- A change in Stint table is calculated at once. You no longer have to select Calculate strategy.

## 0.3.30 - 2026-12-28

- New race also asks for the qualifying driver and has the option "Apply the LMU fair share rule".
- The ticks next to the driver names in Stints are gone. Everyone in Drivers takes part. To leave somebody out, remove the driver in Drivers or mark the hours in Availability with No. A driver without a tick in an earlier plan takes part again.
- With double or triple stints, a driver who only has time for one stint now gets one when you select "Choose drivers automatically". The others keep their number of stints in a row where possible. A driver gets no single stint if that would break the fair share rule.
- Stints names the drivers who have no stint yet.
- The last stint shows from which amount of fuel or VE a driver change fits into the last stop. Below that amount the change would take longer than refuelling.

## 0.3.29 - 2026-12-28

- The fields for minimum and maximum driving time in Drivers are gone, because LMU does not set such limits. Your saved plans still open.
- LIVE no longer asks for a stop near the finish only to keep the full reserve. Without another stop, at least half of the reserve must be left at the finish. The dashboard shows how much that is.
- LIVE decides again whether the driver changes before the last stint. If the last stop gets shorter or longer than planned, the next driver on the dashboard and in the team room follows. Drivers you chose in Stints stay.

## 0.3.28 - 2026-12-28

- Stints now holds everything about drivers and stints, and the page Stint generator is gone. Qualifying driver and Stints in a row are at the top. Laps per driver and Compare rotations are next to the stint table.
- Tick a driver at the top of Stints to take part in the race. The second driver table is gone.
- Choose drivers automatically replaces Generate proposal. The drivers take turns, and if that breaks a limit or somebody's hours, the app looks for another order.
- A new qualifying driver who also starts the race replaces the driver you chose for stint 1 before.
- Availability starts with slots of 60 minutes.
- Available tyres now takes the total number as in LMU, with the set on the car at the start. This applies to Strategy, New race and Race usage. The overview counts the start set too.
- Plans you saved earlier show their number plus the 4 tyres of the start set. If you already entered the total from LMU, correct the number once.

## 0.3.27 - 2026-12-28

- Available spare tyres now sits right below Tank size in Strategy, and New race asks for it too. The overview shows how many of them the plan uses.
- Choose drivers automatically lists every stint from the first one, with the driver the app chose.
- Setting the tyres for all stops also lists the first stint.
- The Strategy overview always shows the qualifying driver, or tells you that none is chosen.

## 0.3.26 - 2026-12-28

- New race creates a race in three steps: track, class, length, date and start time, then the car, then the drivers. The dialog names the field that is still missing.
- Car values come from your earlier plans for the same track, layout and class. Other values are marked as estimates.
- The new plan is calculated, saved in Plans and shown in Stints. The plan you had open stays in Plans as "Before new race".
- The dialog opens by itself when you start StintControl for the first time.

## 0.3.25 - 2026-12-28

- Save plan locally now adds your plan to Plans, named after track, race length, date and class, for example "Road Atlanta-4h-2026-12-28-LMP2". Before, it only kept the plan for the next start and Plans stayed empty.
- Saving again updates the plan you have open. A different plan with the same name is never replaced, the new one gets a number.
- The line beside the button shows the name of the saved plan. If a plan cannot be saved, it says "Not saved" and why.

## 0.3.24 - 2026-12-28

- StintControl has its own domain. The homepage is https://stintcontrol.com and the team room is https://team.stintcontrol.com.
- The app uses the new team room address. Your rooms stay the same, and versions from 0.3.22 on keep working together with this one.
- On the phone, join your room once more at the new address.
- The team room page links to the homepage and to Discord.

## 0.3.23 - 2026-12-28

- The user guide in the app now explains how to download, install and update StintControl.
- Nothing else changed. It works in the same team rooms as 0.3.22.

## 0.3.22 - 2026-12-27

- StintIQ is now StintControl, because another product already uses the old name. The app and the team website have a new logo and a new app icon.
- The app file is now called StintControl.exe and starts with empty data in `%LOCALAPPDATA%\StintControl`. The old folder `%LOCALAPPDATA%\StintIQ` stays untouched.
- The team server moved to https://stintcontrol-team.stintcontrol.workers.dev. Create a new room there. StintIQ versions and their plan files do not work with it, so everyone in the team needs this version.
- Stints now shows the plan as blocks. Drag a stint to another position or drag a driver onto a stint. The plan is calculated again at once. The table for exact values stays below.
- New Race start in Strategy. Every stint then has a clock time in the app and on the team dashboard. Teammates see the times in their own time zone.
- New page Availability. Mark for every driver when they can drive, maybe can or cannot, in slots of 15, 30 or 60 minutes. Proposals plan around it, and stints outside the hours of a driver are marked.
- The team dashboard starts with Your next stint, with a countdown, the length and your later stints. During the race it follows the live forecast. It is made for the phone.
- A shared plan with a race start keeps the team room open until 4 hours after that race, at most 7 days ahead. Other rooms still close 4 hours after their last data.
- Race start and availability are part of shared plans and plan files. Everyone in the team needs this version to see and keep them.
