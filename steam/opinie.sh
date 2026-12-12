#!/usr/bin/env bash
set -euo pipefail

cfg=$(perl -MJSON::PP -0777 -ne '
    my $g = decode_json($_);
    print "$g->{appid}\t$g->{nazwa}\n";
' steam/gra.json)
IFS=$'\t' read -r appid nazwa <<< "$cfg"

parametry=$(APPID="$appid" perl -MJSON::PP -e '
    print encode_json({
        appid => int($ENV{APPID}),
        languages => ["all"],
        num_per_page => 1,
        purchase_type => 1,
    });
')

dane=$(curl -fsS --max-time 20 -G --data-urlencode "input_json=${parametry}" "https://api.steampowered.com/IUserReviewsService/GetAppReviews/v1/")
printf '%s' "$dane" | NAZWA="$nazwa" perl -MJSON::PP -0777 -ne '
    my $d = decode_json($_);
    my $q = $d->{response}{query_summary} or die "Brak query_summary\n";
    print "$ENV{NAZWA} | ocena: $q->{review_score_desc} | recenzji: $q->{total_reviews}\n";
'
