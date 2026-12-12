#!/usr/bin/env bash
set -euo pipefail

appid="${1:?Podaj AppId jako pierwszy argument}"
dane=$(curl -fsS --max-time 20 "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=${appid}")
count=$(printf '%s' "$dane" | perl -MJSON::PP -0777 -ne 'my $d = decode_json($_); print $d->{response}{player_count}')
echo "Steam ${appid} | gracze teraz: ${count}"
