#!/bin/sh
#
# Remove ISET output files from the current directory.
#
# Usage: iset_clear_dir.sh [-y|yes|Y]
#
# Without an argument, the files to be deleted are listed and a single
# confirmation is requested. Pass -y (or yes/Y) to skip the confirmation.

set -u

delete_patterns='*.vtk *.vtu *.cm_sif *.extract *.crp *.cfi *.crf_* *.rst CRFFileBeforeRemeshing.crf'

assume_yes=0
case "${1:-}" in
	-y|-Y|--yes|--YES|--Yes) assume_yes=1 ;;
	"") ;;
	*)
		printf 'Usage: %s [-y|yes|Y]\n' "${0##*/}" >&2
		exit 2
		;;
esac

# Collect matching files. Positional parameters are used instead of a string
# so that file names containing spaces are handled correctly.
set --
for pattern in $delete_patterns; do
	for file in $pattern; do
		if [ -f "$file" ] || [ -L "$file" ]; then
			set -- "$@" "$file"
		fi
	done
done

if [ "$#" -eq 0 ]; then
	printf 'No files to delete in %s.\n' "$PWD"
	exit 0
fi

printf 'The following %d file(s) will be deleted from %s:\n\n' "$#" "$PWD"
for file do
	printf '  %s\n' "$file"
done
printf '\n'

if [ "$assume_yes" -eq 0 ]; then
	printf 'Delete these files? [y/N] '
	if ! read -r answer; then
		printf '\nAborted.\n' >&2
		exit 1
	fi
	case "$answer" in
		y|Y|yes|YES|Yes) ;;
		*)
			printf 'Aborted.\n'
			exit 1
			;;
	esac
fi

rm -- "$@"
