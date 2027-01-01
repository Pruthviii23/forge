#!/bin/sh
# Privacy scan for a git repository. Run it from anywhere inside the repository.
#
#   sh privacy-scan.sh            staged changes plus commits not yet on any remote
#   sh privacy-scan.sh --history  staged changes plus every commit on every branch
#
# BLOCK  = keys, credentials, private files. Exit code 1.
# REVIEW = your name, email, home path, data files. Read these yourself.
# Exit 0 = nothing blocking, 1 = blocked, 2 = the scan could not run or is incomplete.
#
# Matched text is never printed, only file names and counts, so a secret does
# not end up in a log. It can't see inside compressed files (zip, docx, pdf),
# Git LFS files or submodules, and it only knows common key formats. For a
# deeper check, also run gitleaks if you have it.

LC_ALL=C; export LC_ALL   # read files as bytes, so an odd encoding can't hide a match

mode=unpushed
case "${1:-}" in
  "") ;;
  --history) mode=history ;;
  *) echo "Usage: privacy-scan.sh [--history]" >&2; exit 2 ;;
esac

die() { echo "Scan incomplete: $1. Treat this as NOT scanned." >&2; exit 2; }
root=$(git rev-parse --show-toplevel) || die "no git working folder here"
cd "$root" || die "can't open $root"
tmp=$(mktemp -d) || die "can't make a temporary folder"
trap 'rm -rf "$tmp"' EXIT
trap 'exit 2' HUP INT TERM

# The user's git settings must not change what we read.
g() { git -c core.quotePath=false -c color.ui=false -c color.diff=false -c log.showRoot=true -c log.showSignature=false "$@"; }
names="--name-only -z --no-renames --diff-filter=d"
patch="-p -U0 --text --no-renames --no-ext-diff --no-textconv --submodule=short --src-prefix=a/ --dst-prefix=b/"

# Collect: names of files added or changed, the patches, and commit messages.
# -c includes what a merge commit itself changed.
g diff --cached $names > "$tmp/names" || die "git failed on the staged files"
g diff --cached $patch > "$tmp/patch" || die "git failed on the staged changes"
staged=$(tr '\000' '\n' < "$tmp/names" | grep -c .)
: > "$tmp/commits"; : > "$tmp/messages"; : > "$tmp/authors"; : > "$tmp/notes"
range=
if [ "$mode" = history ]; then range="--exclude=refs/stash --all"
elif git rev-parse -q --verify HEAD >/dev/null; then range="HEAD --not --remotes"; fi
if [ -n "$range" ]; then
  g log $range --format=%H > "$tmp/commits" || die "git failed on the commit list"
  g log $range --format= -c $names >> "$tmp/names" || die "git failed on the commit file names"
  g log $range --format= -c $patch >> "$tmp/patch" || die "git failed on the commit contents"
  g log $range --format=%B > "$tmp/messages" || die "git failed on the commit messages"
  g log $range --format='%ae%n%ce' > "$tmp/authors" || die "git failed on the commit authors"
fi
commits=$(grep -c . "$tmp/commits")
tr '\000' '\n' < "$tmp/names" | sort -u | grep . > "$tmp/files"

# Turn the patches into "file<TAB>added line".
tr -d '\000' < "$tmp/patch" | awk '
  /^diff / { header = 1; next }
  /^@@/ { header = 0; next }
  header { if (/^\+\+\+ /) { file = substr($0, 5); sub(/^"?b\//, "", file); sub(/"?\t?$/, "", file) }; next }
  /^\+/ { print file "\t" substr($0, 2) }
' > "$tmp/added" || die "awk failed"
awk '{ print "(commit message)\t" $0 }' "$tmp/messages" >> "$tmp/added" || die "awk failed"
cut -f2- "$tmp/added" > "$tmp/lines" || die "cut failed"

tab=$(printf '\t')
: > "$tmp/block"; : > "$tmp/review"

# grep, where "no match" is fine but a real error stops the scan
search() { grep "$@"; [ $? -le 1 ] || die "grep failed"; }
# files LEVEL LABEL REGEX [EXCLUDE]: match on file names, case-insensitive
files() {
  search -iE -e "$3" "$tmp/files" > "$tmp/found"
  search -viE -e "${4:-^\$}" "$tmp/found" > "$tmp/kept"
  sed "s|^|$2: |" "$tmp/kept" >> "$tmp/$1"
}
# text LEVEL LABEL GREP-FLAGS PATTERN: match on added lines, report file and count
text() {
  search -a -n $3 -e "$4" "$tmp/lines" > "$tmp/found"
  [ -s "$tmp/found" ] || return 0
  cut -d: -f1 "$tmp/found" > "$tmp/hits"
  awk -F "$tab" -v label="$2" 'NR == FNR { hit[$1]; next } FNR in hit { n[$1]++ }
    END { for (f in n) print label ": " f " (" n[f] (n[f] == 1 ? " line)" : " lines)") }' "$tmp/hits" "$tmp/added" > "$tmp/kept" || die "awk failed"
  sort "$tmp/kept" >> "$tmp/$1"
}
# mine LABEL TEXT: look for your own details as whole words
mine() { text review "$1" -iE "(^|[^[:alnum:]_])$2([^[:alnum:]_]|\$)"; }
escape() { printf '%s' "$1" | sed 's/[][\.*^$+?(){}|]/\\&/g'; }

files block "environment file" '(^|/)\.env(\.[^/]*)?$|\.env$' '(example|sample|template)[^/]*$|\.(dist|defaults|vault)$'
files block "private key or keystore" '(^|/)id_(rsa|dsa|ecdsa|ed25519)$|\.(key|p12|pfx|ppk|jks|keystore|kdbx)$'
files block "credentials file" '(^|/)(\.git-credentials|[._]netrc|\.pypirc|credentials(\.json)?|client_secret[^/]*\.json|service[-_]?account[^/]*\.json|secrets?\.(ya?ml|json|toml|ini))$' '(^|/)templates/'
files review "often holds secrets, check inside" '(^|/)(\.npmrc|\.yarnrc(\.yml)?|\.envrc|\.htpasswd|kubeconfig)$|\.(pem|tfstate|tfvars)$'
files review "data or log file" '\.(db|sqlite3?|log|dump|bak|csv|tsv|jsonl|ndjson|parquet|eml|mbox)$|(^|/)(data|logs|backups?)/'
files review "photo, may carry location data" '\.(jpe?g|heic|tiff?)$'
files review "contents not read, open it yourself" '\.(zip|7z|rar|gz|tgz|docx?|xlsx?|pptx?|pdf)$'

s='[[:space:]]*'
word='(api[_-]?key|secret([_-]?(access[_-]?)?key)?|(access|auth|bearer|bot)[_-]?token|passw(or)?d|passphrase)'
plain="[^[:space:]\"'(){}<>\$;,]*"
text block "private key" -E '-----BEGIN ([A-Z]+ )*PRIVATE KEY'
text block "access key or token" -E '(^|[^A-Za-z0-9])(A(KIA|SIA)[0-9A-Z]{16}|gh[pousr]_[A-Za-z0-9]{36}|github_pat_[A-Za-z0-9_]{50,}|glpat-[A-Za-z0-9_-]{20}|sk-(ant|proj|svcacct|or)-[A-Za-z0-9_-]{20,}|sk-[A-Za-z0-9]{32,}|[sr]k_live_[A-Za-z0-9]{20,}|xox[abeprs]-[A-Za-z0-9-]{10,}|AIza[0-9A-Za-z_-]{35}|GOCSPX-[A-Za-z0-9_-]{20,}|hf_[A-Za-z0-9]{34}|npm_[A-Za-z0-9]{36}|pypi-[A-Za-z0-9_-]{50,}|gsk_[A-Za-z0-9]{40,}|SG\.[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]{40,}|[0-9]{8,10}:AA[A-Za-z0-9_-]{33})'
text block "webhook address" -E 'hooks\.slack\.com/services/T[A-Z0-9]+/B[A-Z0-9]+/[A-Za-z0-9]{20,}|discord(app)?\.com/api/webhooks/[0-9]+/[A-Za-z0-9_-]{50,}'
text review "looks like a hard-coded secret" -iE "$word[\"']?$s[:=]+>?$s([\"'][^\"' ]{8,}[\"']|$plain[0-9]$plain$s\$)"
text review "address with a password in it" -E '[a-z][a-z0-9+]*://[^/:@[:space:]]*:[^/@[:space:]]+@'

email=$(git config user.email); name=$(git config user.name); user=$(basename "${HOME:-/}")
[ -z "$email" ] || mine "your email" "$(escape "$email")"
[ -z "$name" ] || mine "your name" "$(escape "$name")"
[ "$user" = / ] || mine "your home folder" "(users|home)[/\\\\]+$(escape "$user")"
[ -n "$email" ] && [ -n "$name" ] || echo "Your name or email isn't set in git, so it wasn't searched for." >> "$tmp/notes"
[ "$staged" -eq 0 ] || [ -z "$email" ] || echo "$email" >> "$tmp/authors"
g status --porcelain > "$tmp/status" || die "git status failed"
unstaged=$(grep -c '^.[^ ]' "$tmp/status")
[ "$unstaged" -eq 0 ] || echo "$unstaged changed or new item(s) not staged, so not scanned." >> "$tmp/notes"

show() {
  n=$(grep -c . "$tmp/$1")
  [ "$n" -gt 0 ] || return 0
  echo; echo "$2 ($n)"
  awk '{ label = $0; sub(/: .*/, "", label); if (++n[label] <= 20) print "  " $0 }
    END { for (l in n) if (n[l] > 20) print "  " l ": ...and " (n[l] - 20) " more" }' "$tmp/$1"
}

echo "Scanned $staged staged file(s) and $commits commit(s): $(grep -c . "$tmp/files") file name(s), $(wc -l < "$tmp/lines" | tr -d ' ') added line(s)."
show block BLOCK
show review REVIEW
grep -v noreply "$tmp/authors" | sort -u > "$tmp/public"
if [ -s "$tmp/public" ]; then
  echo; echo "Commit author emails, public once pushed ($(grep -c . "$tmp/public")):"; head -n 10 "$tmp/public" | sed 's/^/  /'
fi
echo
sed 's/^/Note: /' "$tmp/notes"
if [ -s "$tmp/block" ]; then
  echo "Result: BLOCKED. Remove these before sharing, and replace any key that was already pushed."
  [ "$commits" -eq 0 ] || echo "If one is in a commit, deleting the file isn't enough: it has to come out of the commits too."
  exit 1
fi
[ "$mode" = history ] && [ "$(git rev-parse --is-shallow-repository)" = true ] && die "this is a shallow clone, older commits are missing (git fetch --unshallow)"
if [ "$staged" -eq 0 ] && [ "$commits" -eq 0 ]; then echo "Result: nothing to scan. Stage your changes, or use --history."; exit 0; fi
if [ -s "$tmp/review" ]; then echo "Result: nothing blocking. Read the REVIEW items."; else echo "Result: clean."; fi
