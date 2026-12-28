#!/bin/sh
# Print the DayVer version of a commit.
# If you do not give a commit, the script uses HEAD (the current commit).
set -eu
commit=${1:-HEAD}

# Use UTC for all dates.
export TZ=UTC0

# Stop if the clone does not have all the commits. The count would be wrong.
if [ "$(git rev-parse --is-shallow-repository)" = true ]; then
  echo "dayver: shallow clone, fetch the full history first" >&2
  exit 1
fi

# List the date of each change, newest first. Example: 20261228
days=$(git log --first-parent --format=%cd --date=format-local:%Y%m%d "$commit")

# Take the newest date. Then count how many times it is in the list.
day=$(printf '%s\n' "$days" | head -n 1)
count=$(printf '%s\n' "$days" | grep -c "^$day$")

# Split the date: 20261228 becomes 26 and 1228.
year=${day%????}
year=${year#??}
monthday=${day#????}

# Print the version. Remove the first zero: 0105 becomes 105.
echo "$year.${monthday#0}.$count"
