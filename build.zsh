#!/usr/bin/env zsh

cd "${0:A:h}" || exit 1

exec make "$@"
