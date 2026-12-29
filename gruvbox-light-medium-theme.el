;;; gruvbox-light-medium-theme.el --- Gruvbox Light Medium -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(require 'gruvbox-themes)

(defconst gruvbox-light-medium-palette
  (modus-themes-generate-palette
   (gruvbox-themes-generate-palette
    '((bg_dim "#f2e5bc")
      (bg0 "#fbf1c7")
      (bg1 "#f4e8be")
      (bg2 "#f2e5bc")
      (bg3 "#eee0b7")
      (bg4 "#e5d5ad")
      (bg5 "#ddccab")
      (bg_statusline1 "#f2e5bc")
      (bg_statusline2 "#f2e5bc")
      (bg_statusline3 "#e5d5ad")
      (bg_visual_red "#f1d9b5")
      (bg_visual_yellow "#fae7b3")
      (bg_visual_green "#dee2b6")
      (bg_visual_blue "#dadec0")
      (bg_visual_purple "#efdec3")
      (bg_diff_red "#f9e0bb")
      (bg_diff_green "#e6eabc")
      (bg_diff_blue "#e2e6c7")
      (bg_current_word "#f2e5bc")
      (fg0 "#3c3836")
      (fg1 "#3c3836")
      (red "#9d0006")
      (orange "#af3a03")
      (yellow "#b57614")
      (green "#79740e")
      (aqua "#427b58")
      (blue "#076678")
      (purple "#8f3f71")
      (bg_red "#ae5858")
      (bg_green "#6f8352")
      (bg_yellow "#a96b2c")
      (grey0 "#a89984")
      (grey1 "#928374")
      (grey2 "#7c6f64")))
   nil
   nil
   gruvbox-themes-palette-common)
  "Gruvbox Light Medium palette.")

(defcustom gruvbox-light-medium-palette-overrides nil
  "Overrides for `gruvbox-light-medium-palette'."
  :group 'gruvbox-themes
  :type '(repeat (list symbol (choice symbol string)))
  :link '(info-link "(modus-themes) Palette overrides"))

(modus-themes-theme
 'gruvbox-light-medium
 'gruvbox-themes
 "Gruvbox Light Medium"
 'light
 'gruvbox-light-medium-palette
 nil
 'gruvbox-light-medium-palette-overrides
 'gruvbox-themes-custom-faces)

(provide 'gruvbox-light-medium-theme)
;;; gruvbox-light-medium-theme.el ends here
