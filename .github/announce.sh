#!/usr/bin/env bash
# The number of the Discord message is kept as a hidden comment at the end of the release text.
set -euo pipefail
repo="${GITHUB_REPOSITORY:?}"
if [ -z "${DISCORD_WEBHOOK:-}" ]; then echo "::error::The secret DISCORD_RELEASES_WEBHOOK is missing."; exit 1; fi
# The address for a GitHub webhook ends with /github. This script needs the part before it.
hook="${DISCORD_WEBHOOK%/}"; hook="${hook%/github}"
if [[ ! "$hook" =~ ^https://(discord|discordapp)\.com/api/webhooks/[0-9]+/[A-Za-z0-9_-]+$ ]]; then
  echo "::error::DISCORD_RELEASES_WEBHOOK is not a plain Discord webhook address."; exit 1
fi
mark='<!-- discord:([0-9]+) -->'

gh api "repos/$repo/releases?per_page=100" > releases.json
# The highest version counts, not the latest date.
jq '[.[] | select(.draft | not) | select(.tag_name | test("^[vV][0-9]+(\\.[0-9]+)*$"))]
  | sort_by(.tag_name[1:] | split(".") | map(tonumber)) | reverse' releases.json > public.json
if [ "$(jq length public.json)" = 0 ]; then echo "No public release."; exit 0; fi

shown=no
known=$(jq -r --arg mark "$mark" '.[0].body // "" | [match($mark).captures[0].string][0] // ""' public.json)
if [ -n "$known" ]; then
  # A message that was removed, or that belongs to another webhook, is posted again.
  code=$(curl -sS --retry 3 -o /dev/null -w '%{http_code}' "$hook/messages/$known")
  case "$code" in 200) shown=yes ;; 404) ;; *) echo "::error::Discord did not answer for the current message ($code)."; exit 1 ;; esac
fi
if [ "$shown" = no ]; then
  # The first sentence of every change, at most six.
  jq '.[0] | (.body // "" | gsub("\r"; "") | split("## What is new") | .[1] // "") as $news
    | [$news | split("\n")[] | select(startswith("- ")) | sub("(?<s>[.!?]) [A-Z].*$"; "\(.s)") | if length > 200 then .[:197] + "..." else . end] as $all
    | ($all[:6] + (if ($all | length) > 6 then ["- And \(($all | length) - 6) more"] else [] end) | join("\n")) as $list
    | {allowed_mentions: {parse: []}, embeds: [{title: "StintControl \(.tag_name[1:])", url: .html_url, color: 8202239, timestamp: .published_at,
        description: ((if $list == "" then "" else $list + "\n\n" end) + "[Download and all changes](\(.html_url))")}]}' public.json > message.json
  id=$(curl -fsS --retry 3 -H 'Content-Type: application/json' -d @message.json "$hook?wait=true" | jq -er '.id')
  jq --arg id "$id" --arg mark "$mark" '.[0] | {body: ((.body // "" | gsub($mark; "") | sub("\\s+$"; "")) + "\n\n<!-- discord:\($id) -->\n")}' public.json > body.json
  gh api -X PATCH "repos/$repo/releases/$(jq '.[0].id' public.json)" --input body.json > /dev/null
  echo "Posted $(jq -r '.[0].tag_name' public.json)."
else
  echo "The newest release is already in Discord."
fi

# Older messages go last, so the channel is never empty.
jq -c --arg mark "$mark" '.[1:][] | select(.body // "" | test($mark)) | {id, message: (.body | match($mark).captures[0].string), body: (.body | sub("\\s*" + $mark + "\\s*$"; "\n"))}' public.json |
while read -r old; do
  code=$(curl -sS --retry 3 -o /dev/null -w '%{http_code}' -X DELETE "$hook/messages/$(jq -r .message <<< "$old")")
  # 404: somebody removed the message by hand.
  if [ "$code" != 204 ] && [ "$code" != 404 ]; then echo "::error::Discord did not remove an older message ($code)."; exit 1; fi
  jq '{body}' <<< "$old" > body.json
  gh api -X PATCH "repos/$repo/releases/$(jq .id <<< "$old")" --input body.json > /dev/null
  echo "Removed an older message."
done
