#!/usr/bin/env bash
set -euo pipefail

cfg=$(perl -MJSON::PP -0777 -ne '
    my $g = decode_json($_);
    print "$g->{appid}\t$g->{nazwa}\n";
' steam/gra.json)
IFS=$'\t' read -r appid nazwa <<< "$cfg"

dane=$(curl -fsS --max-time 20 "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=${appid}")
count=$(printf '%s' "$dane" | perl -MJSON::PP -0777 -ne 'my $d = decode_json($_); print $d->{response}{player_count}')
echo "${nazwa} | gracze teraz: ${count}"
