#!/bin/sh
# 旅程表（卒業旅行/旅程表 の trip-route.html / trip-bookings.html）を公開用にコピーする
set -e
SRC="/c/Users/aozho/travel/卒業旅行/旅程表"
DST="$(cd "$(dirname "$0")" && pwd)"
link() { # $1=file $2=href $3=label
  sed -i "s#</div></nav>#<a href=\"$2\" style=\"margin-left:auto;padding:0 8px;font-size:13px;white-space:nowrap;color:var(--t1)\">$3</a></div></nav>#; s#<meta charset=\"utf-8\">#<meta charset=\"utf-8\">\n<meta name=\"robots\" content=\"noindex, nofollow\">#" "$1"
}
cp "$SRC/trip-route.html" "$DST/index.html"
cp "$SRC/trip-bookings.html" "$DST/bookings.html"
sed -i 's#href="trip-bookings.html"#href="bookings.html"#g' "$DST/index.html"
link "$DST/index.html" "bookings.html" "航空券・宿比較 →"
link "$DST/bookings.html" "./" "← 旅程"
# 航空券・宿比較はナビが無い作りなので、「航空券＋宿」の合計の行の先頭に戻るリンクを入れる
sed -i 's#<p class="sum-line">#<p class="sum-line"><a href="./" style="color:var(--t1);margin-right:12px;white-space:nowrap">← 旅程</a>#' "$DST/bookings.html"
grep -q '← 旅程' "$DST/bookings.html" || { echo "bookings.html に戻るリンクを入れられなかった" >&2; exit 1; }
printf 'User-agent: *\nDisallow: /\n' > "$DST/robots.txt"
touch "$DST/.nojekyll"
