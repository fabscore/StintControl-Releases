# User guide

StintControl plans fuel, virtual energy, tyres and drivers for endurance races in Le Mans Ultimate (LMU) and follows the car of your team during the race. It runs on your own PC and needs no account and no connection. Only the optional team room uses the internet.

StintControl is still in development. Live data has only been tested with invented races so far. Compare it with LMU before you rely on it. The app never controls the car and changes nothing in LMU.

Words in **bold** are names in the app.

## Install and update

You need Windows 10 or 11, 64-bit, with two free parts from Microsoft: the .NET 10 Desktop Runtime for x64 and the WebView2 Runtime. Windows 11 already has WebView2. If one is missing, a message at the start says so and leads to the download.

1. Download the ZIP file of the newest version from `https://github.com/fabscore/StintControl-Releases/releases`.
2. Extract the whole ZIP file into a folder of your choice.
3. Open `StintControl.exe`.

The app is not signed, so Windows may warn about an unknown publisher at the first start. To update, close StintControl and replace the files. Your plans and races are kept.

If you used version 0.3 on this PC, your plans, pit times and races are copied at the first start, and the last plan is open. The data of 0.3 stays as it is. What you save in 0.3 after that can be copied with **Copy from StintControl 0.3** under **Plans** and in **History**.

## Plan a race

1. Open **Planning** and select **New race**. At the first start it opens by itself.
2. Choose track, layout and class. Enter the race length and the start in your own time zone.
3. Check tank, drive-through loss and refuelling times. Values of an earlier plan for the same track and class are offered.
4. Enter every driver with lap time and fuel per lap, for LMGT3 and Hypercar also with VE per lap. Lap times can be 1:10.5 or 70.5.

The plan is calculated after every change, and the last one opens at the next start. To take lap times from a finished session, select **LMU results** and choose the file.

## Stints and drivers

**Stints** shows every stint with driver, laps, fuel and tyres. Choose a driver or a lap limit to fix it. Everything you leave open is filled in by the app. **Tyres at every stop** sets the tyres of the whole race, and **Available tyres, as in LMU** checks whether they are enough.

**Availability** holds the hours in which a driver cannot drive, or only maybe. They belong to the real time, so they stay right when the start moves.

**Rotations** compares single, double and triple stints and a suggested order. **Apply the LMU fair share rule** checks that everybody drives enough laps. **Fuel saving** compares the current plan with economical laps, a saved stop, and moving the first planned stop one lap earlier or later. Select an alternative to preview it; the plan is not changed. Time gains are only compared for the same number of laps. An unavailable stop has a reason, and these are planning scenarios, not a rival-relative prediction.

## Keep and share plans

**Plans** keeps plans under a name. A plan can be exported as a file and imported by a teammate, also by one with version 0.3.

## During a race

1. Select **Connect to LMU** before the race starts, so the app counts the stints by itself.
2. Open **Dashboard**. It changes to **Live** when you connect.

The forecast is calculated at the timing line and at the pit exit, not in between. It shows the next stop, the driver after it, and how much fuel and VE each lap may use. After three clean laps the measured values of a driver replace the planned ones in the forecast. Your plan stays as it is.

- **Against the original plan** compares the forecast with the plan that was open at the first forecast of the race: finish, stops, every stint and the time at the line for the same laps and stops. Later changes of the plan do not move it. **Compare with the open plan** starts again with the plan that is open now.
- **Corrections** holds the stint number, in case nobody saw the start of it here, and the choice between measured and planned values.
- **Forecast from the last clean laps** sets how many laps the measured lap time, fuel and VE come from. 3 laps react quickly, 10 laps are steady. **Normal** takes 5 laps for the stint under way and 20 of each driver for later stints. Every device has its own choice, so choose the same one in the team.
- **Newer laps count more** helps when the track dries, gets wet or gains grip. The newest lap counts most and the oldest least, and two laps in a row at a new pace are no longer taken for a mistake.
- Pit times are read automatically once per car and class after 15 s of stable practice or qualifying. **Read the pit times of this car** retries manually. In a race there is no pit-time request.
- **Measured lap times** compares the plan with reality. **Use in the plan** enters the measured lap times.
- **Traffic** appears while a slower car costs time, and says whether an earlier or later stop is worth it.
- **Manual** calculates with the numbers you enter.
- **Record this race for replay** writes the readings to a file on this PC, without the names of drivers and cars. It helps to find the reason when a forecast was wrong.

**Live timing** shows every car with gaps, sectors and pace. Choose **Class** and **Pace over** above the table. **Nearby rivals** shows up to two cars either side of the team in its class. **Stint laps** is an estimate based on a continuously observed grid or counted stationary stop and exit; it is unknown after a gap, ambiguous pit visit or mid-race attachment. It is not tyre age. The line **Follow my car** returns to your own car after you have selected another one.

- A dot marks a sector of the lap under way. Without it the time is from the last completed lap. A tilde (~) in front of a gap means that it was measured at the last timing line.
- Drag a column title to move the column, and its right edge to change the width. A double-click on the edge resets it. **Columns and text** hides columns and changes the text size. This device remembers the choice.
- **Track map** puts the map and the pitboard to the right of the table or below it. Drag the edge between them to make the table smaller or larger, a double-click resets it. The columns keep their width, so a small table scrolls sideways. To see everything at once, hide columns or choose a smaller text size. This choice needs a window of at least 1024 px.
- LMU gives every custom team the number 397 in its data, so StintControl asks LMU once for the real numbers, 15 s after the session has started. In a race it waits until you are in the pits or the garage. If a dash stays under **No.**, select it to enter the number, or select **Ask LMU again**.

**History** lists saved races with every lap and stop. After a gap, missed race laps are recovered once per race per connection after 15 s of stable green running outside the pits. They never contribute to measured fuel consumption or pace. Disconnect from LMU before copying races of version 0.3. Different histories of the same race are not merged or overwritten.

## Team room

Open **Team** and select **Join or create a room**. Everybody with the name and the password of the room sees the same race. Teammates with version 0.3 can join the same room. The one who creates it gets an owner key. Save it, it is shown only once.

- **Share my live data while I drive** sends the race from the PC of the driver. When another driver takes over, their PC continues. The garage does not interrupt it.
- **Also share the live timing of the whole field** is off at first, because it contains the names of everybody in the session. It is sent only while a teammate looks at it.
- After a stop the others get the exact time, fuel, VE and position of the pit exit from the PC of the driver, a few seconds after it. Only the own car is sent for this, also without the live timing. It needs version 0.4 on both sides. Otherwise the forecast of the others waits for the next crossing of the line.
- Teammates without Windows open https://team.stintcontrol.com/next/ in a browser and join with the same room name and password. Only one browser tab may save plans. If storage or the tab lock is unavailable, export changes as a file.
- **Plan of the team** shows a plan that a teammate has shared. If you have changes of your own, it waits, and the table shows what it would change.

## Where your data is

Plans, races and recordings are in the folder `%LOCALAPPDATA%\StintControl Next`. Version 0.3 has its own folder `%LOCALAPPDATA%\StintControl`, which is not touched. Without a team room nothing leaves this PC.

## When something goes wrong

Select the version at the top right.

- **Save a report** writes one file with the logs of the last 14 days and the three newest live traces. Send it to the developers together with the time of the problem.
- **Open the logs** shows the folder `Logs`. The live traces are beside it in `Telemetry`. They hold laps, pit states, fuel and VE of your car.
- For a wrong forecast also switch on **Record this race for replay** before the next race. A recording is large, so it is not part of the report. Recordings are never deleted by the app.

The app adds no driver, room or plan names to logs and traces, and sends none of them. An error text of Windows can contain a file name, so look at the file before you share it in public.
