# i2 LOT8s Music
## 12/23/2026 Patches: SD and HD music both should work NATIVELY on their respective IntelliSTAR units. If there are any issues, please make an issue and it'll be looked at asap.
This repo contains 2 very simple scripts, hd_music and sd_music.

To use them, drag a audio file into the folder, run the script, and enter the filename when prompted.

Default duration is 65 for a 1950 duration LOT8s, but can be set to 120 for a 3600 duration Azul LOT8s.

There is also an example flavor file (htagMORNING.xml) for this. Place the file in "C:/Program Files/TWC/i2/Managed/Flavors/domestic(SD)" and run "domestic/htagMORNING" (or whatever you have changed the filename to), and it will run. You need to change the path to the .ts file to the name of the file created by the script, in the managed flavor .xml file.

There are also included modifications to I2-Heartbeat by [FortyFiveDegrees](https://github.com/FortyFiveDegrees/i2-heartbeat).
