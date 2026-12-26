#!/usr/bin/env bash
#
# Generate stubs from the source directory, one file per plugin.
#

set -ex

# One header per plugin, so each stub file names the plugin it came from.
header() {
    printf '/**\n * Generated stub declarations for %s.\n * @see %s\n * @see https://github.com/saas786/php-scoper-wp-excludes\n */' "$1" "$2"
}

HEADER_TEC=$(header "The Events Calendar" "https://evnt.is")
HEADER_ET=$(header "Event Tickets" "https://evnt.is")

FILE="stubs/the-events-calendar-stubs.php"
FILE_ET="stubs/event-tickets-stubs.php"

# Only proceed if these files / folders exists
# test -f "$FILE"
# test -f "$FILE_ET"
test -d "source/vendor/the-events-calendar"
test -d "source/vendor/event-tickets"

"$(dirname "$0")/vendor/bin/generate-stubs" \
    --include-inaccessible-class-nodes \
    --force \
    --finder=finder-the-events-calendar.php \
    --header="$HEADER_TEC" \
    --functions \
    --classes \
    --interfaces \
    --traits \
    --out="$FILE"

"$(dirname "$0")/vendor/bin/generate-stubs" \
    --include-inaccessible-class-nodes \
    --force \
    --finder=finder-event-tickets.php \
    --header="$HEADER_ET" \
    --functions \
    --classes \
    --interfaces \
    --traits \
    --out="$FILE_ET"

