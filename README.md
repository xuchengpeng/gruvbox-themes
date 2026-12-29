# gruvbox-themes

[Gruvbox](https://github.com/morhetz/gruvbox) and [Gruvbox Material](https://github.com/sainnhe/gruvbox-material) themes for GNU Emacs, built as derivatives of [modus-themes](https://github.com/protesilaos/modus-themes) (5.0 or newer).

Both Gruvbox and Gruvbox Material palettes, in dark and light variants with all three contrast levels, are included:

- `gruvbox-dark-hard`, `gruvbox-dark-medium`, `gruvbox-dark-soft`
- `gruvbox-light-hard`, `gruvbox-light-medium`, `gruvbox-light-soft`
- `gruvbox-material-dark-hard`, `gruvbox-material-dark-medium`, `gruvbox-material-dark-soft`
- `gruvbox-material-light-hard`, `gruvbox-material-light-medium`, `gruvbox-material-light-soft`

## Install

```elisp
(use-package gruvbox-themes
  :vc (:url "https://github.com/xuchengpeng/gruvbox-themes")
  :config
  (setq modus-themes-to-toggle '(gruvbox-material-dark-medium gruvbox-material-light-medium))
  (gruvbox-themes-take-over-modus-themes-mode 1)
  (modus-themes-load-theme 'gruvbox-material-dark-medium)
  (keymap-global-set "<f5>" #'modus-themes-toggle))
```

The package also provides `gruvbox-themes-toggle`, `gruvbox-themes-select`, `gruvbox-themes-rotate`, `gruvbox-themes-load-random`, and the light/dark variants of those commands.

## Customize

```elisp
(setq gruvbox-dark-medium-palette-overrides '((cursor orange)))
```

See `modus-themes-common-palette-overrides` for the available mappings.

To customize faces of other packages:

```elisp
(defun +gruvbox-custom-faces (&rest _)
  (modus-themes-with-colors
    (custom-set-faces
     `(echo-bar-red-face ((t :foreground ,red)))
     `(echo-bar-green-face ((t :foreground ,green)))
     `(echo-bar-yellow-face ((t :foreground ,yellow)))
     `(echo-bar-blue-face ((t :foreground ,blue)))
     `(echo-bar-magenta-face ((t :foreground ,magenta)))
     `(echo-bar-cyan-face ((t :foreground ,cyan)))
     `(echo-bar-gray-face ((t :foreground ,fg-dim))))))
(add-hook 'modus-themes-after-load-theme-hook #'+gruvbox-custom-faces)
```
