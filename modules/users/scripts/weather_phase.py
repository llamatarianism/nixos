#!/usr/bin/env python
import requests
import json

# Weather:

icon_list = [' ', ' ', '󰖐 ', '󰖐 ', '', ' ', ' ', '󰖔 ', ' ', ' ', '󰼶 ', '󰼶 ', '󰙿 ', '', '', '󰖓 ',
        ' ', ' ', '󰼶 ', '󰼶 ', '󰙿 ', '', '', '󰖓 ', ' ', ' ', '󰼶 ', '󰼶 ','󰙿 ','','','󰖓 ',' ', ' ',
        '󰼶 ', '󰼶 ', '󰙿 ', '', '',  '󰖓 ' ]


res = requests.get('https://wttr.in/?format=j2').json()
weather = res['current_condition'][0]

temp = weather['temp_C']

if temp == '-0':
    temp = '0'

icon_type = weather['weatherIconUrl'][0]['value'].split('/')[-1].split('_')[1]

weather_print = icon_list[int(icon_type) - 1] + temp + '°C'

# Moon phase:

moon_phase = res['weather'][0]['astronomy'][0]['moon_phase']

# These look wrong in a dark mode editor but right in the bar.
moon_dict = {
    'New Moon': '',
    'Waxing Crescent': '',
    'First Quarter': '',
    'Waxing Gibbous': '',
    'Full Moon': '',
    'Waning Gibbous': '',
    'Last Quarter': '',
    'Waning Crescent': '',
}

moon_print = moon_dict[moon_phase]

print(json.dumps({'text': weather_print, 'alt': moon_print}))
