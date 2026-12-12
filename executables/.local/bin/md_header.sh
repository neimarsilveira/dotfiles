#!/usr/bin/env bash
#
# Print a Markdown YAML front-matter header with title, author and today's date.
#
# Usage:
#   markdown_header.sh [--title TITLE] [--author AUTHOR]
#   markdown_header.sh [TITLE [AUTHOR]]
#
# Defaults:
#   title  -> <title>
#   author -> John Doe

set -euo pipefail

title="<title>"
author="Neimar A. da Silveira Filho"

usage() {
    cat <<'EOF'
Usage:
  markdown_header.sh [--title TITLE] [--author AUTHOR]
  markdown_header.sh [TITLE [AUTHOR]]

Print a Markdown YAML front-matter header. The date is always today's date.
Defaults: title="<title>", author="John Doe".
EOF
}

# Escape a value so it is safe inside a YAML double-quoted scalar.
yaml_quote() {
    local value=$1
    value=${value//\\/\\\\}   # escape backslashes
    value=${value//\"/\\\"}   # escape double quotes
    value=${value//$'\n'/ }   # collapse newlines to spaces
    printf '"%s"' "$value"
}

while (($# > 0)); do
    case $1 in
        -t|--title)
            [[ $# -ge 2 ]] || { echo "error: $1 requires a value" >&2; exit 2; }
            title=$2
            shift 2
            ;;
        -a|--author)
            [[ $# -ge 2 ]] || { echo "error: $1 requires a value" >&2; exit 2; }
            author=$2
            shift 2
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        --)
            shift
            break
            ;;
        -*)
            echo "error: unknown option: $1" >&2
            usage >&2
            exit 2
            ;;
        *)
            break
            ;;
    esac
done

# Remaining positional arguments: TITLE, then AUTHOR.
if (($# > 0)); then
    title=$1
    shift
fi
if (($# > 0)); then
    author=$1
    shift
fi
if (($# > 0)); then
    echo "error: too many arguments: $*" >&2
    usage >&2
    exit 2
fi

printf -- '---\n'
printf 'title: %s\n' "$(yaml_quote "$title")"
printf 'author: %s\n' "$(yaml_quote "$author")"
printf 'date: %s\n' "$(yaml_quote "$(date +%F)")"
printf -- '---\n'
