# StintControl user guide

StintControl plans fuel, virtual energy, tyres and drivers for endurance races in Le Mans Ultimate (LMU). It can also follow your team's car during the race, whoever is driving. It runs on your own PC and needs no account or internet connection. Only the optional team room uses the internet.

Words in **bold** are names you will see in the app. The names and numbers in the pictures are made up.

## What it can and can't do yet

- Planning works for races with a time limit in all classes: LMGT3, Hypercar, LMP2, LMP3 and GTE. Live data also follows races with a lap limit.
- Live tracking follows the team car through driver changes and garage visits. Each teammate can do this on their own PC while they are in the session.
- While a teammate drives, LMU sends laps, stops and virtual energy, but no litres and no tyre wear. For LMP2, LMP3 and GTE, the fuel forecast then needs numbers from the driver.
- Live tracking has been tested with simulated races only. Pit stops and driver changes have not yet been checked in a real team race. Compare them with what LMU shows before you rely on them.
- The available tyres, the hours in Availability and the fair share are checked against the full plan only. Driver swap duration is an estimate; weather, safety car planning and repairs remain outside the plan.
- The app never controls the car or changes anything in LMU.

## Install and start

You need Windows 10 or 11, 64-bit, and the .NET 8 Desktop Runtime for x64 from Microsoft.

1. Download the ZIP file of the newest version from `https://github.com/fabscore/StintControl-Releases/releases`.
2. Extract the whole ZIP file into a folder of your choice.
3. Open `StintControl.exe`.

The app is not signed, so Windows may warn about an unknown publisher at the first start.

To update, close StintControl and replace the files with those of the new version. Your plans and races are kept.

## Plan a race

![The Strategy page with a calculated plan](images/strategy.png)

Everything you prepare is in **Race setup**. Everything you need while driving is in **Race Dashboard**.

### Create a race step by step

Select **New race** at the top of **Race setup**. At the first start it opens by itself.

1. Choose **Track**, **Layout** and **Car class**, then enter the **Race length**, the **Date** and the **Start time** of the green flag in your time zone. **Start now** enters the current time.
2. Check **Tank size (L)**, **Drive-through loss (s)** and **Refill times**. The app offers the values of your earlier plan for the same track, layout and class. Without one it shows estimates that you need to check. **Available tyres** is optional. Enter the total number as in LMU, with the set on the car at the start.
3. Enter every driver with lap time and fuel per lap, and for LMGT3 and Hypercar also **VE per lap (%)**. Lap times can be entered as `1:10.5` or `70.5`. Below the drivers you can choose the **Qualifying driver** and tick **Apply the LMU fair share rule**. Both can be changed later in **Stints**.

**Next** and **Create race** stay locked until all fields are filled in. The line above the buttons names the field to correct. **Create race** calculates the plan, saves it in **Plans** and opens **Stints**. The plan you had open stays in **Plans** as "Before new race". **Cancel** changes nothing.

Tyres, reserves and the driver swap time stay as they were in the earlier plan. Fixed stints start empty.

### Enter the values yourself

1. Open **Race setup** > **Drivers** and add one row per driver with their name, lap time and fuel per lap. Use a realistic race pace, not your best lap. For LMGT3 and Hypercar, also enter **VE per lap (%)**. Every stint needs a driver, so there is no plan without one.
2. Open **Strategy** and choose **TRACK**, **LAYOUT** and **CAR CLASS**. LMGT3 and Hypercar use fuel and virtual energy. The other classes use fuel only.
3. Enter **Race length (min)** and **Tank size (L)**. The plan covers the full race and starts with a full tank. If you know when the race begins, also enter **Race start**, for example `2027-01-23 20:00`. It is the green flag in your time zone. Then every stint has a clock time, and teammates see it in their own time zone.
4. Enter **Drive-through loss (s)**. This is the time lost by driving through the pit lane without stopping. For most combinations of track, layout and class there is a reference. The line below it says whether it comes from online races or is an older estimate. Older estimates are often several seconds too long. Select **Use reference value** to copy the value, and check it for your event. The button only appears when your value differs.
5. Tick the tyres to change at every stop: **FL**, **FR**, **RL**, **RR**. One tyre, or two on the same axle, takes 5 seconds. Any other combination takes 12.
6. Select **Calculate strategy**, or press Enter. The button is above every page of **Race setup**.

Decimals can use a point or a comma.

The **Strategy** tab shows one row per stint. **Starts** is the time of the stop before the stint, as a clock time or, without a race start, as race time. **Add L**, **Service s** and **Pit loss s** describe the stop before that stint. **Fuel left L** is what remains at the end of it. **Tyres left** counts the available tyres after that stop, if you entered **Available tyres**. A red number below zero means that tyres are missing. **Driver swap s** is the extra time for a driver change at that stop, as entered in **Driver swap (s)**. It is 0 if the driver stays. The lines at the top show the laps left, the number of stops, and the fuel use you would need to go one lap further.

To try it, use 120 minutes, a 100 L tank and one driver with 100-second laps and 3.2 L per lap in a fuel-only class. The plan is 71 laps with 2 stops.

**Fuel reserve (L)** and **VE reserve (pp)** in **Strategy** are minima at each stint end, including the finish. Zero preserves the original behavior. Enter **Driver swap (s)** for estimated extra service time when two named drivers differ; it is added after other service. Unknown drivers do not imply a swap.

### Leave fuel and tyres one after the other

Keep **Parallel fuel and tyres** unticked for LMGT3. In the one LMGT3 stop measured in full, refuelling, tyres and repairs ran one after the other. Other classes have not been measured.

## Choose refill times

**REFILL TIMES** decides how long each refuel takes.

- **Manual (Full refuel)** uses the time you enter in **Full refuel (s)** for an empty-to-full tank. A half tank takes half as long.
- **LMGT3 default** uses times read from LMU with a Ferrari 296. Other LMGT3 cars have not been checked.
- A car name appears once StintControl has read that car from LMU. Connect once while driving it on track, then choose it here and calculate again.

A reading from LMU never changes your plan by itself.

## Add drivers and stints

![The Stints page](images/stints.png)

You do not have to assign every stint. The app gives each stint a driver from the list, in turn. **Stints in a row** sets single, double or triple stints. Everyone in **Drivers** takes part. To leave somebody out, remove the driver there or enter "No" in **Availability**. If a driver has no stint, the line above the blocks says so.

**Stints** shows the plan as blocks with driver, time, laps and the stop before the stint. The plan is calculated again after every change:

- Drag a block to another position. The stint takes its driver, lap limit and tyres along.
- Drag a driver name onto a block to give this stint to that driver.
- Select a block and press Ctrl and the left or right arrow key to move it without the mouse.

After the first change every stint has a fixed driver, so nothing else moves. **Choose drivers automatically** hands the choice back to the app and keeps lap limits and tyres. The drivers take turns, marked "(automatic)" in the table, and can change when you change the plan. If taking turns does not fit the hours in **Availability**, the fair share rule or the tyres, or leaves a driver without a stint, the app looks for another order and keeps it. Select the button again after a larger change to the plan.

**Stint table** below the blocks holds the same choices for exact values:

1. Open **Stints** and add a row for each stint you want to control. Enter the number in **Stint #**.
2. Click the **Driver** cell and pick a driver.
3. Use **Max laps** to stop earlier than the fuel allows.
4. Click the **Tyres** cell and pick the tyres for the stop before that stint. "As in Strategy" uses the tyres ticked in **Strategy**.

The plan is calculated again when you leave a cell.

To set the tyres of every stop at once, choose a **Tyre strategy** above the table and select **Set for all stops**. Drivers and lap limits stay as they are.

**Available tyres** in **Strategy** (the total as in LMU, with the start set) enables a check of the planned race. **Stints** shows how many tyres are used and how many are left after every stop. If the plan needs more than you have, the line above the blocks turns red and names the stop at which the tyres run out. **Rules** lists the same warning. It does not enforce event rules.

You can take lap times from a finished session. Open **LMU results**, select **Open LMU results (.xml)**, pick a driver, then select **Add driver with this lap time**. Enter the fuel per lap in **Drivers** afterwards.

### Enter when each driver can drive

1. Enter **Race start** in **Strategy**.
2. Open **Availability** and click through the race. **Slot length** is 60 minutes, or choose 15 or 30.
3. Click a slot to change it from "Yes" to "No" or "Maybe". Hold the mouse button to mark several slots. A white frame shows who drives by the current plan.

An unmarked slot counts as "Yes". The hours belong to the real time, so they stay right if you move the race start. A stint outside the hours of its driver is marked in **Stints** and listed in **Rules**. Select **Choose drivers automatically** in **Stints** to plan around the hours. It goes around "No" and uses "Maybe" only when nobody else can drive. A driver who has time for one stint only gets one, also with double or triple stints.

The hours are part of the shared plan and of plan files. In a team room everyone can enter their own hours and select **Share plan with team**, one after the other. Everyone in the room can see them.

### Compare driver rotations

Open **Compare rotations** in **Stints** and select **Compare**. The list shows laps, stops and pit time of the current plan, a suggested rotation and exact single, double and triple stints. The suggestion tries several orders and may use another number of stints in a row than you set. It is a good order, not proven to be the best one. If a time stays uncovered, it says so. Pick a rotation to see its stints and warnings, then select **Use this rotation**. Lap limits and tyres stay. Changing an input clears the comparison. It covers the full race plan, not a race that is already running.

Before the last stint, the driver only changes if refuelling fuel or VE takes longer than 25 seconds. With a shorter stop the car would wait for the driver change. Tyre changes do not count. The change stays if avoiding it costs another stop, the fair share or somebody's hours in **Availability**. The same rule applies to stints without a chosen driver. The last block in **Stints** shows the amount of fuel or VE above which refuelling takes that long with your car. Point at the hint to see the planned time. To change anyway, choose the driver in **Stints**. **LIVE** checks the rule again at every line crossing, so the next driver can change when the last stop gets longer or shorter.

### Laps per driver and fair share

**Laps per driver** in **Stints** lists stints, laps, driving time and share of every driver for the full race. After a comparison the list shows the selected rotation. The laps per driver are also above the table in **Strategy**.

Team events in LMU have a fair share rule. Every driver who completes laps needs at least half of an equal share of the team's laps: 25 % with 2 drivers, 16.7 % with 3, 12.5 % with 4, 10 % with 5 and 8.3 % with 6. LMU rounds down, so 50 laps with 2 drivers mean 12 laps each. If one driver misses it, the whole lineup gains no DR and SR. Tick **Apply the LMU fair share rule** to check it. The needed laps grow during the race, so plan a margin.

A driver without laps does not count for the rule and gains nothing. With the rule on, the app prefers rotations in which everyone drives enough, and a driver change before the last stint stays if a driver would otherwise not drive at all.

### Qualifying driver

Choose the **Qualifying driver** at the top of **Stints**. With **Also starts the race** ticked, this driver gets stint 1, also when you had chosen someone else before, and the rotation continues from there. Clear it if someone else starts. If you give stint 1 to another driver afterwards, that choice counts and StintControl tells you. The overview in **Strategy** shows the qualifying driver below the number of laps and stops.

### Race usage

Open **Rules** > **Race usage** to inspect the current capture or a saved race. Driver totals are measured elapsed times from completed laps, including possible pit activity, not official driving-time measurements. Missing times, shared/partial laps and unknown attribution are marked. Enter and save the total number of available tyres, with the start set, for the selected race (copy the planned value if appropriate). Observed wear changes yield estimated replacements; missing observations stay unknown. Select a stop and explicitly confirm 0–4 replacement wheels, or clear a confirmation to return to the estimate. The remaining estimate is withheld if the capture has gaps or an unresolved stop. Confirmations and starting inventory are saved with the identified race, separately from the plan.

### Compare fuel saving

Open **Fuel saving**. Enter a hypothetical reduction in **Fuel saving (%)** and, for LMGT3 or Hypercar, **VE saving (%)**. Enter the expected slower lap time as **Pace penalty (s/lap)**. Select **Compare fuel saving** to compare projected laps, safe initial range, first stint length, stops, total fuel/VE use and pit loss. No planned consumption or stint assignment is changed. Scenario assumptions are saved with the plan. If the race has a manual pit-exit correction, the comparison uses the remaining plan and corrected levels.

For **Target stint laps**, enter the desired number of laps (or leave it empty for one extra lap relative to the actual baseline consumption). Choose full tank/energy or current levels. The target uses the first driver's planned consumption, tank/energy and configured reserves, and warns if an explicit max-laps rule blocks the target.

Select **Find one less stop** to scan common fuel and VE reductions up to **Search up to (%)**, using the entered pace penalty. The bounded grid returns the first tested scenario with fewer stops and at least as many projected laps. It can return no result; it is not a continuous optimum or a measured saving recommendation. In a timed race compare projected laps first. Elapsed-time gains and pit-time break-even are presented only when the two projections cover the same distance. Check driver and tyre warnings for every alternative. A pit-time break-even is an estimate at fixed projected distance and service assumptions, not a guarantee of pace or fuel savings.

## Save your plan

Select **Save plan locally**. StintControl adds the plan to **Plans** and names it after track, race length, date and class, for example "Road Atlanta-4h-2026-12-28-LMP2". The date is the race start, or today if you entered none. Saving again updates the plan you have open. Another plan with the same name stays, and the new one gets a number. The last plan you saved here opens at the next start. The line beside the button shows the name, or why nothing was saved. StintControl also remembers the car values for each track, layout and class you save.

To use your own name, open **Plans**. Enter a **Plan name** and select **Save under this name**. Later, pick it from the list and select **Open plan**. **Delete plan** removes it.

To give a plan to a teammate, open it, select **Export plan** in **Plans** and send the file, for example by chat. Your teammate selects **Import plan**. The file holds race length, car, pit times, drivers, stints, the qualifying driver and the fair share option. The plan that was open before stays in **Plans** as "Before import".

Reserves, swap duration and available tyres are saved with the plan.

## Connect to LMU

![The Live data page before connecting](images/live.png)

1. Start LMU and join the session.
2. In StintControl, select **Connect to LMU** at the top right. It is there on every tab, and the line at the top shows what StintControl is following. Orange means data has stopped arriving. The LMU light beside the button is green while StintControl receives data, and grey otherwise.
3. Drive onto the track. The status changes to "Local session" in practice, or to "Timed race" or "Lap race" in a race.

Use practice to measure your car. After a few clean laps, **LAST 5 CLEAN LAPS** shows your average pace, fuel and energy per lap. Copy those numbers into **Drivers**. Laps with a pit visit, a yellow flag or an invalid time are left out, and so is a lap far from your usual use. With fewer than 3 clean laps, the dashboard keeps using your planned numbers. Every driver has their own average.

Tick **Record this race for replay** before you connect if you want to check something afterwards. The recording stays on your PC and contains no driver names or car entry names.

## Use it during a race

![The Race Dashboard with a calculated plan](images/dashboard.png)

**Before the start**

1. Choose the right track, layout and class, enter the full race length, then select **Calculate strategy**.
2. Select **Connect to LMU** before the race goes green. StintControl can then count your stints by itself.
3. Open **Race Dashboard**. Connecting switches it from **PLAN** to **LIVE**. If it was on **MANUAL**, switch it yourself.
4. Set **Fuel reserve (L)** and **VE reserve (pp)** in **Strategy**, then calculate the strategy. The dashboard uses the same reserves.

**While you drive**

The dashboard updates when you cross the line and when you leave the pits, not in between. It shows the driver, the next driver, laps to the stop, and the most fuel and energy you can use per lap. Orange means you must save to reach the planned stop. If fuel or energy won't last until then, the dashboard shows "Pit by lap" with the last lap you can reach while keeping your reserve. On the way to the finish, **LIVE** asks for no extra stop as long as at least half of the reserve is left there. The card for the next stop then shows how much is left.

The FUEL SAVING / EXTRA STINT LAP card shows the maximum fuel and VE use per lap to delay the projected next stop by one lap, keeping the configured reserves. The percentage is the reduction relative to measured consumption when enough clean laps are available, otherwise the planned rate. It refreshes at the same timing-line and pit-exit snapshots, does not recommend an extension beyond an explicit stint lap cap, and hides obsolete advice in the pits or when data is stale. Missing teammate fuel is marked unavailable; a VE-only target is not a confirmed combined range. The target is advisory, not a change to the pit call or proof of a saved stop. Check the pace loss separately.

FINAL STINT / ESTIMATE shows the projected length of the last stint and its remaining laps. Before the final stop, the reference is the preceding driver's full-resource range with reserves. The card also shows the combined preceding and final stint length and the extra laps required against the available range (using current levels if the preceding stint is already underway). An amber border flags a final stint of at most three laps or a direct merge needing one to three additional laps. Missing resources or a stint cap are shown explicitly; use the fuel-saving scenario comparison to review whether earlier stints can absorb the laps. The warning is not a verified stop-saving strategy, and does not change the pit call or assignments.

**TRAFFIC** appears in **LIVE** when LMU sends the positions of the other cars. A lap counts as traffic when you spend at least half of it within 1.5 seconds of a car ahead. After two such laps in a row that cost at least 0.5 seconds each, the card turns orange and shows your loss per lap. It compares with your free laps, or with your planned lap time until you have 3 of them. Traffic is judged on complete, valid laps, so the card changes at the line.

When you are stuck, the card says whether to keep the stop or to stop up to 5 laps from now. An earlier stop is only suggested if it needs no extra stop, gains at least 3 seconds to the finish and brings you back on a free track. Select **Move the stop** to use it. The pit lap, the next driver and all later stints follow at once. **Restore the planned stop** takes it back. Your saved plan stays unchanged, and the change ends with the stop.

The gain is an estimate. It assumes that the traffic lasts until the planned stop and that the other cars keep their pace and do not stop. In a team, the change applies to the PC on which you select it. The team dashboard on the phone shows it if this PC is the one sending. A PC that only gets its data from the team room shows no traffic.

**LIVE STINTS / DRIVEN AND FORECAST** lists every stint. Driven stints show what happened, later ones what the forecast expects now, with the planned laps in brackets where they differ. After 3 clean laps of a driver, their later stints use the measured lap time and consumption. Your saved plan stays unchanged. To forecast with your planned pace and consumption, clear **Use measured lap times and consumption for later stints** in **Dashboard settings**. After a complete outlap, the app estimates net pit loss excluding stationary service. If at least two local estimates agree within five seconds, select **Use consistent measured pit loss for LIVE** to use their median for future stops. Unknown or inconsistent measurements keep the planned pit loss.

**MEASURED PACE** compares the lap time you planned for each driver with their average over all clean laps of the session. It appears after 3 clean laps, also for teammates in your team room. Select **Use measured pace and recalculate** to enter the measured lap times in **Drivers** and calculate the strategy again. The same button is in **Race setup** > **Drivers**. Fuel and VE per lap stay as you entered them. Afterwards, save the plan to keep it and select **Share plan with team** to send it to the others. The names in **Drivers** must match the names in LMU.

**The three modes**

- **PLAN** shows the plan as calculated.
- **LIVE** uses measured data from your car.
- **MANUAL** uses numbers you type in.

## Race Monitor and Pitboard

Open Race Dashboard > Race Monitor while connected to an LMU session. The table shows the cars from local scoring, including class and overall position, driver, completed laps, class leader gap, interval to the same-class car ahead, last and best laps, sectors, pace, sampled session top speed and estimated current lap time. The team row has a contrasting background. Choose a class or Team class, sort a column by clicking its heading and choose 3 to 10 recent clean laps for pace (5 by default). An asterisk marks fewer eligible laps than requested. Unavailable fields are shown as a dash; car numbers are not yet verified.

The Δ P column shows class places gained (green up arrow) or lost (red down arrow), gray zero for unchanged, and a dash when unavailable. The reference is the observed grid or first complete race reading, indicated above the table. A missing or changed class field is not treated as an overtake.

Green times are quicker than the median of known comparable times in their class, red are slower. For last laps and sectors, comparison requires observed clean data. Purple is reserved for the fastest valid known class lap or sector. Delta pace is competitor minus team: a negative number means the competitor is faster. A dot after S1 or S2 identifies the current lap's measured split; otherwise the cell shows the last completed lap's sector. S3 updates at the line. In a race, Gap and Interval use LMU scoring, including lap deficits; a tilde marks the last shared timing-line gap, not a continuous live interval. Practice and qualifying use best-lap differences. Prediction is an estimate from the measured current S1 or S1+S2 plus average remaining clean sectors, with a best-lap/sector reference as fallback. Invalid or unavailable predictions stay blank.

The Pitboard below the controls updates on each completed team lap. It shows the gap to the same-class car immediately ahead and behind, and the change since the preceding comparable lap. A smaller gap ahead or larger gap behind is a gain (green); the reverse is a loss (red). A neighbour change, lapped or unavailable gap, caution or interrupted observation clears the previous comparison. Select your team's car in Live data if necessary.

Open Race Dashboard > Track map for a circular distance view and a circuit trace assembled from game positions during the session. Circuit geometry appears only with sufficient sampled coverage; unknown segments are not connected across gaps. Class codes and colors follow the supplied official LMU reference: HY red, P2 blue, P2E orange, P3 purple, GTE amber, GT3 green, IC gray. Other classes stay neutral. These colors identify classes, not timing performance. Cars in the pit or garage are counted separately. A white outline marks the team. The colored bands represent equivalent relative track progress lost at constant pace: a planned service stop (blue) and a stop-and-go 30 seconds plus pit transit (gold). They are not actual pit-exit coordinates. A compatible calculated strategy and pace are required; missing estimates stay blank.

From 0.3.43, pit service times are read automatically once per local car per connection after 15 seconds of stable practice or qualifying. Open Live data to see the result or select Read pit service times to retry manually. The lookup has a six-second deadline and no automatic retry, cancels/discards on a session change or disconnect, and keeps the selected refill times unchanged. Missing required response fields are named. From 0.3.44, missing race laps are recovered once per race per connection after 15 seconds of stable green running outside the pits. The lookup is limited to six seconds and an 8 MB response; no retry. If it fails or the session changes, the history gap remains visible. It is not available during a race or while loading. Shared-memory live timing, observed pit visits and previously saved refill times remain available. History gaps stay visible. The app uses lower process priority and only refreshes visible timing views.

Race Monitor is local only. It needs actual LMU scoring, and does not send other drivers' data to the team room or record a full field. Online validation of the reader is still pending.

## Share the race with your team

Your team needs one room on the team server. StintControl knows its address, so there is nothing to set up.

1. One person opens **Team room** in StintControl, enters **Your name (shown to your team)**, a new **Room name** and a **Room password** with at least 4 characters, and selects **Create team room**. Use a long password. StintControl joins the new room at once. Send the room name and password to the team. Select **Copy owner key** and save the key privately. It is not stored and disappears when you close StintControl. You need it on the team dashboard page to change the password or delete the room. You can also create the room on that page.
2. Everyone else opens **Team room** in StintControl, enters **Your name (shown to your team)**, **Room name** and **Room password**, and selects **Join team room**.
3. One person prepares the plan in **Race setup** and selects **Share plan with team**. The others receive it within about 15 seconds. Share again after every change.
4. Everyone selects **Connect to LMU** before the start. StintControl finds the car of the current driver by itself. If it does not, pick it in **Team car**.
5. Select **Open team dashboard**, or open `https://team.stintcontrol.com` on a phone, and join the same room there.

The PC of the current driver sends every 15 seconds. LMU tells StintControl who controls the car, so after a driver change the next driver's PC takes over within a few seconds. If the former driver's PC has crashed, it takes about 30 seconds. Until then the dashboard shows the last known values as stale. Fuel and energy are current readings. Laps, targets and the pit lap come from the last crossing, and there is no forecast while the car is in the pits.

**TEAM ROOM** on the **Race Dashboard** shows the same data as the team dashboard. It refreshes every 15 seconds. Select **Get team data now** to refresh at once.

Only race sessions are shared. You can warm up in a practice session while a teammate drives the race: your PC sends nothing, and **LIVE** shows the race from the team room. Without a connection to LMU, choose **LIVE** yourself. The forecast from the room can be one lap off. Tick **Also share practice and qualifying** in **Team room** to share those sessions as well, for example to compare lap times before the race. A race always has priority, and the room keeps its laps for 6 hours. Your own PC records practice either way.

A room closes 4 hours after its last data. Live data and shared plans count, watching does not. The room, its plan and its lap history are then deleted, and the name is free again. The recordings and plans on your PC stay. A shared plan with a **Race start** keeps the room open until 4 hours after the planned end of that race, at most 7 days ahead. You stay signed in on the phone for 24 hours. After that, join again with the same password.

Everyone in the room sees who is connected. A name disappears about 90 seconds after the app or the web page was closed. Versions before 0.3.15 appear as "Without name".

The Team room light at the top right is green while StintControl reaches the room, and grey otherwise.

A plan from the team replaces yours only if you have not changed anything since the last exchange. Otherwise select **Use team plan** in **Team room**. The replaced plan stays in **Plans** as "Before team plan". Clear **Take over the team plan automatically** to decide every time. A pit exit correction stays on your PC and is not shared.

The team dashboard starts with "Your next stint": when you drive next, for how long, and when your later stints begin. It picks your driver name if you joined with the same name as in the plan. Otherwise choose it once on the phone. Before the race the times come from the plan. During the race they follow the live forecast, and the card says which of the two it shows.

The team dashboard also shows the shared plan, the stint history and every recorded lap. Averages use clean laps only. Fuel per lap appears only for laps recorded on the PC of the driver. The history starts again with each new session.

**NEXT DRIVER / PLANNED** shows the ETA of the next driver change below the name. It is an estimate for the end of the lap before the stop and is updated at every crossing. The team dashboard shows the time in the time zone of the phone or PC.

Clear **Share my live data while I drive** to stop sending but stay in the room. StintControl does not save the password, so join again after a restart. The room shows driver names to everyone who has the password.

## When a teammate drives

Stay connected when you hand over. StintControl keeps following the car, records each driver's laps and stops, and keeps the stint number.

If you have not driven the car in this session, for example as an engineer or the next driver, StintControl looks for a car driven by someone from the team room or from **Drivers**. The names must match the names in LMU. If it finds none, open **Race Dashboard** > **Live data** and pick your car in **Team car**. The list shows driver, class and car. Go back to "Automatic (my car)" to follow your own car again.

- **LMGT3 and Hypercar.** **LIVE** keeps working. The forecast follows virtual energy.
- **LMP2, LMP3 and GTE.** LMU sends no fuel level to your PC. In a team room, StintControl uses the level from the driver's PC. Without it, **LIVE** assumes a full tank at the start of the stint and marks the fuel as an estimate. Do not rely on the estimate after a short refuel. Ask the driver, choose **MANUAL** and enter the values.

## Correct a wrong stint or pit exit

At a continuously observed, confirmed service exit the app uses actual completed laps, time and resource levels, and estimates the remaining distance to the next timing line. It charges only the corresponding fraction of normal lap pace and consumption and does not charge the just-completed stop again. The estimate is explicitly marked. A drive-through does not create another stint. If service, distance, fuel, energy or continuity cannot be established, the LIVE forecast waits or offers manual correction; the saved plan is unchanged. For manual correction optionally enter the percent of lap distance left to the timing line. Blank retains the old full-lap assumption. A PC outside the race session waits for the driver's next timing-line snapshot because the room does not send this distance.


**The dashboard shows the wrong stint.** If you connected late, or StintControl missed a pit stop, it takes the stint from the team room, the lap list of LMU or your plan, and says so. If it is wrong, open **Dashboard settings**. In **LIVE** mode, enter the current stint in **Stint #** and the completed laps when it began in **Start lap (completed at exit)**. Then select **Align live stint**.

**The race no longer matches the plan.** After an early stop, for example:

1. Open **Race Dashboard** > **Pit exit**.
2. Enter **Outgoing stint number**, **Completed laps**, **Time left**, **Fuel at exit (L)** and, if shown, **VE at exit (%)**. Take all values from the same moment. Enter the time like 4h33m20s or 4:33:20.
3. Select **Apply correction**. The plan now runs from that point.

**LIVE** pauses while a correction is active. Select **Restore original plan** to remove it. In a connected race, the correction is saved with the race.

## Look back at a race

**History** lists laps, stops, drive-throughs, driver changes and forecasts, newest first. Races are saved as they happen and stay until you delete them.

- Pick an earlier race from the list at the top to see it again.
- **Export CSV** saves the race you are looking at as a spreadsheet file. It contains driver names.
- **Delete saved race** removes the race you picked.

## After a crash or restart

1. Open StintControl. Your last saved plan loads.
2. Select **Connect to LMU**.
3. If the race is still running, StintControl continues it with the same stint, laps, stops and corrections. Laps driven in the meantime are filled in from LMU where it still has them.

If StintControl isn't sure it is the same race, for example after a long pause, it asks at the top. Select **Continue saved race** or **Start new race**.

If a pit stop happened while StintControl was closed, use **Align live stint** to enter the current stint.

## Fix common problems

- **"Waiting for LMU"**: LMU isn't running, or you are not in a session. A race already under way is kept.
- **"Waiting for local driver"**: you are not driving, and StintControl doesn't know which car is yours. Pick it in **Team car**.
- **"Paused or stale data"**: the game is paused or has stopped sending data. The race continues when the clock moves again.
- **"Detected class"**: the class in StintControl differs from the car you drive. Change **CAR CLASS** and calculate again.
- **"Every stint needs a driver"**: add at least one driver in **Drivers**.
- **"Check ... VE per lap"**: LMGT3 and Hypercar need this number for every driver. Measure it in practice.
- **"Inputs changed"**: the **Strategy** table is hidden until you select **Calculate strategy**. The dashboard keeps using the last calculated plan until then.
- **"Lane time unknown" after a stop**: StintControl did not see the whole pit visit. The stop still counts. If the stint number is wrong, use **Align live stint**.
- **"Race not saved"**: Windows could not write the file, for example because the disk is full. StintControl keeps trying.
- **Files cannot be replaced during an update**: StintControl is still open. Close it and try again.

## Sources

The references for the drive-through loss come from Lovely Track Data (`https://github.com/Lovely-Sim-Racing/lovely-track-data`) by Lovely Sim Racing, licensed under CC BY-NC-SA 4.0 (`https://creativecommons.org/licenses/by-nc-sa/4.0/`). Only the drive-through times for LMU are used, assigned to the layouts of this app.

## Where your data is

Everything is in `%LOCALAPPDATA%\StintControl` on your PC. Nothing is uploaded unless you join a team room.

- `strategy.sqlite` holds your plans and saved races, including driver names. Files ending in `.bak` are copies made before an update.
- `strategy.pit-times.json` holds pit times read from LMU.
- `Telemetry` holds small diagnostic logs, without driver names. They help find faults.
- `Recordings` holds races you chose to record.

You can delete old files in `Telemetry` and `Recordings` at any time.
