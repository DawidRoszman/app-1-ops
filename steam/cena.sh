#!/usr/bin/env bash
set -euo pipefail

dane=$(curl -fsS --max-time 20 "https://store.steampowered.com/api/appdetails?appids=620&cc=pl")
printf '%s' "$dane" | perl -MJSON::PP -0777 -ne '
    my $d = decode_json($_);
    my $cena = $d->{"620"}{data}{price_overview};
    die "Brak ceny w odpowiedzi Steam.\n" unless $cena;
    printf "%.2f %s\n", ($cena->{final} / 100), $cena->{currency};
'
