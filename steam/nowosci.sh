#!/usr/bin/env bash
set -euo pipefail

appid=570
dane=$(curl -fsS --max-time 20 "https://api.steampowered.com/ISteamNews/GetNewsForApp/v2/?appid=${appid}&count=1&maxlength=300&feeds=steam_community_announcements")
printf '%s' "$dane" | perl -MJSON::PP -0777 -ne '
    my $d = decode_json($_);
    my $n = $d->{appnews}{newsitems}[0] or die "Brak wiadomosci\n";
    print "$n->{title} | $n->{url}\n";
'
