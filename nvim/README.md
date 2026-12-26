# My Neovim

> Personal Neovim configuration

## Required

- neovim >= 0.13

- ripgrep

- fd/fd-find

- make

- cc

- git

- lazygit

## Snacks-derived code

Selected `snacks.nvim` utilities are vendored under `lua/utils/snacks` so this
configuration does not load or manage the upstream plugin. The adapted source
is based on `folke/snacks.nvim` `v2.32.0`, commit
`f0b53692ffae53647b2cfd2627e8d9254994fa04`, and is distributed under
Apache-2.0. See `lua/utils/snacks/ATTRIBUTION.md` and
`lua/utils/snacks/LICENSE` for provenance, local modifications, and the full
license text.
