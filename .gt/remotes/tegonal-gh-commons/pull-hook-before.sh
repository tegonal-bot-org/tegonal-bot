#!/usr/bin/env bash
#
#    __                          __
#   / /____ ___ ____  ___  ___ _/ /       This script is provided to you by https://github.com/tegonal-bot-org/tegonal-bot
#  / __/ -_) _ `/ _ \/ _ \/ _ `/ /        Copyright 2024 Tegonal Genossenschaft <info@tegonal.com>
#  \__/\__/\_, /\___/_//_/\_,_/_/         It is licensed under Apache License, Version 2.0
#         /___/                           Please report bugs and contribute back your improvements
#
#                                         Version: v0.1.0-SNAPSHOT
###################################
set -euo pipefail
shopt -s inherit_errexit || { echo >&2 "please update to bash 5, see errors above" && exit 1; }
unset CDPATH
TEGONAL_BOT_LATEST_VERSION="main"

if ! [[ -v scriptsDir ]]; then
	scriptsDir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]:-$0}")" >/dev/null && pwd 2>/dev/null)/../../../scripts"
	readonly scriptsDir
fi
source "$scriptsDir/dirs.source.sh"
sourceOnce "$dir_of_github_commons/gt/pull-hook-functions.sh"
sourceOnce "$dir_of_tegonal_scripts/utility/parse-fn-args.sh"

function pull_hook_before() {
	local _currentTag _tag source _target
	# shellcheck disable=SC2034   # is passed by name to parseFnArgs
	local -ra params=(_currentTag _tag source _target)
	parseFnArgs params "$@"

	replaceTegonalGhCommonsPlaceholders "$source" "tegonal-bot" "$TEGONAL_BOT_LATEST_VERSION" \
		"Tegonal Genossenschaft" "info@tegonal.com" "tegonal-bot-org" "tegonal-bot"
}
pull_hook_before "$@"
