# term-colors

A small palette of 256-color terminal codes with a swatch script, tuned for
cron output that lands in a terminal before anyone is awake.

Source the module from `.bashrc` and use `paint` for prompts and job logs:

    . ~/dotfiles/bashrc-colors.sh
    paint amber "backup started"

`colors.yml` is the source of truth; `bin/swatch.sh` prints every entry and
`tests/validate.sh` checks that the YAML and the shell module agree.
