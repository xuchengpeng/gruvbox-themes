# gruvbox-themes

[Gruvbox](https://github.com/morhetz/gruvbox) themes for GNU Emacs, built as derivatives of [modus-themes](https://github.com/protesilaos/modus-themes) (5.0 or newer).

Both official Gruvbox palettes and all three contrast levels are included:

- `gruvbox-dark-hard`, `gruvbox-dark-medium`, `gruvbox-dark-soft`
- `gruvbox-light-hard`, `gruvbox-light-medium`, `gruvbox-light-soft`

## Install

```elisp
(use-package gruvbox-themes
  :vc (:url "https://github.com/xuchengpeng/gruvbox-themes")
  :config
  (setq modus-themes-to-toggle '(gruvbox-dark-medium gruvbox-light-medium))
  (gruvbox-themes-take-over-modus-themes-mode 1)
  (modus-themes-load-theme 'gruvbox-dark-medium)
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
     `(echo-bar-aqua-face ((t :foreground ,aqua)))
     `(echo-bar-gray-face ((t :foreground ,gray))))))
(add-hook 'modus-themes-after-load-theme-hook #'+gruvbox-custom-faces)
```
