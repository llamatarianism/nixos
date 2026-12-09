#!/usr/bin/env python
import sys
import ephem
import datetime

now = sys.argv[1] if len(sys.argv) > 1 else datetime.datetime.now()

waxing_icons = ['', '', '', '', '' ]
waning_icons = ['', '', '', '', '' ]

moon = ephem.Moon(now)

phase = moon.moon_phase

d1 = ephem.next_new_moon(now)
d2 = ephem.next_full_moon(now)

# If the next new moon is further away than the next full moon,
# then the moon is waxing. Otherwise it's waning. 
phase_icons = waxing_icons if d1 > d2 else waning_icons

print(phase_icons[round(phase * 4)])
