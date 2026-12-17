#!/usr/bin/env bash
# Проверка сервера статистики Cursed War: Reborn на некорректные данные.
# Карта шлёт (libHTTP):
#   GET /start?count=N&slot0=<ник|bot>...&slot5=...
#   GET /end?count=N&slot0=...&slot5=...&slot0Status=win|defeat...&slot5Status=...
#   GET /vips   -> ini: [INFO] VIPS=..., VERSION=...
# Ожидание для некорректного запроса: 4xx (400/404/405/414), а не 200 и не 5xx/обрыв.
H="${1:-http://82.153.138.12:6969}"
# The report goes to the repository's test-output/ (git-ignored).
OUT_DIR="$(cd "$(dirname "$0")/.." && pwd)/test-output"
mkdir -p "$OUT_DIR"
REPORT="$OUT_DIR/stats_server_$(date +%Y-%m-%d_%H-%M-%S).txt"
exec > >(tee "$REPORT") 2>&1
echo "# $H  $(date)"

# Preflight: no connection is not a server's wrong answer.
if ! curl -s -m 10 -o /dev/null "$H/vips"; then
  echo "NO CONNECTION to $H (curl: $(curl -s -m 10 -o /dev/null -w '%{errormsg}' "$H/vips"))"
  echo "# report: $REPORT"
  exit 2
fi
OK6="count=6&slot0=a&slot1=b&slot2=c&slot3=d&slot4=e&slot5=f"
ST="&slot0Status=win&slot1Status=win&slot2Status=win&slot3Status=defeat&slot4Status=defeat&slot5Status=defeat"
LONG=$(printf 'x%.0s' {1..5000})
HUGE=$(printf 'y%.0s' {1..20000})

fails=0
t() { # expect method path [desc]
  local exp="$1" m="$2" p="$3" d="${4:-$3}"
  local out code body
  out=$(curl -s -m 10 -X "$m" -o /tmp/cwr_body.$$ -w "%{http_code}" "$H$p")
  code=$out; body=$(head -c 120 /tmp/cwr_body.$$ 2>/dev/null | tr '\n\r' '  ')
  local verdict=OK
  case "$exp" in
    2xx) [[ $code == 2* ]] || verdict=FAIL ;;
    4xx) [[ $code == 4* ]] || verdict=FAIL ;;
  esac
  [[ $verdict == FAIL ]] && fails=$((fails+1))
  printf '%-4s %-4s exp=%-3s got=%-3s %-6s %s | %s\n' "$verdict" "$m" "$exp" "$code" "" "${d:0:70}" "$body"
}

echo "== эталон"
t 2xx GET  /vips
t 2xx GET  "/start?$OK6" "/start корректный"
t 2xx GET  "/end?$OK6$ST" "/end корректный"

echo "== пути и методы"
t 4xx GET    /nonexistent
t 4xx GET    "/vips/../../etc/passwd" "traversal"
t 4xx GET    "/%2e%2e/%2e%2e/etc/passwd" "traversal encoded"
t 4xx POST   /vips
t 4xx DELETE /vips
t 4xx PUT    /start

echo "== /start: count"
t 4xx GET "/start" "без параметров"
t 4xx GET "/start?count=" "count пустой"
t 4xx GET "/start?count=abc&slot0=a" "count=abc"
t 4xx GET "/start?count=-1&slot0=a" "count=-1"
t 4xx GET "/start?count=0" "count=0"
t 4xx GET "/start?count=7&slot0=a" "count=7 (>6)"
t 4xx GET "/start?count=99999999999999999999" "count переполнение"
t 4xx GET "/start?count=2.5" "count дробный"
t 4xx GET "/start?count=6&slot0=a" "count=6, слотов 1"
t 4xx GET "/start?count=1&count=6&slot0=a" "count дважды"

echo "== /start: ники"
t 4xx GET "/start?count=1&slot0=" "ник пустой"
t 4xx GET "/start?count=1&slot0=$LONG" "ник 5000 символов"
t 4xx GET "/start?count=1&slot0=%3Cscript%3Ealert(1)%3C%2Fscript%3E" "XSS в нике"
t 4xx GET "/start?count=1&slot0=a'%3B%20DROP%20TABLE%20games%3B--" "SQL в нике"
t 4xx GET "/start?count=1&slot0=a%00b" "NUL в нике"
t 4xx GET "/start?count=1&slot9=a" "слот 9"
t 4xx GET "/start?count=1&slot-1=a" "слот -1"

echo "== /end"
t 4xx GET "/end" "без параметров"
t 4xx GET "/end?$OK6" "без статусов"
t 4xx GET "/end?$OK6&slot0Status=maybe" "Status=maybe"
t 4xx GET "/end?$OK6${ST//defeat/win}" "все победили"
t 4xx GET "/end?$OK6${ST//win/defeat}" "все проиграли"
t 4xx GET "/end?count=abc$ST" "count=abc"

echo "== размер"
t 4xx GET "/start?count=1&slot0=$HUGE" "URL 20000 символов"

rm -f /tmp/cwr_body.$$
echo "== FAIL: $fails"
echo "# report: $REPORT"
exit $(( fails > 0 ? 1 : 0 ))
