;;; gruvbox-material-dark-hard-theme.el --- Gruvbox Material Dark Hard -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(require 'gruvbox-themes)

(defconst gruvbox-material-dark-hard-palette
  (modus-themes-generate-palette
   (gruvbox-themes-generate-palette
    '((bg_dim "#141617")
      (bg0 "#1d2021")
      (bg1 "#282828")
      (bg2 "#282828")
      (bg3 "#3c3836")
      (bg4 "#3c3836")
      (bg5 "#504945")
      (bg_statusline1 "#282828")
      (bg_statusline2 "#32302f")
      (bg_statusline3 "#504945")
      (bg_visual_red "#442e2d")
      (bg_visual_yellow "#473c29")
      (bg_visual_green "#333e34")
      (bg_visual_blue "#2e3b3b")
      (bg_visual_purple "#3c333b")
      (bg_diff_red "#3c1f1e")
      (bg_diff_green "#32361a")
      (bg_diff_blue "#0d3138")
      (bg_current_word "#32302f")
      (fg0 "#d4be98")
      (fg1 "#ddc7a1")
      (red "#ea6962")
      (orange "#e78a4e")
      (yellow "#d8a657")
      (green "#a9b665")
      (aqua "#89b482")
      (blue "#7daea3")
      (purple "#d3869b")
      (bg_red "#ea6962")
      (bg_green "#a9b665")
      (bg_yellow "#d8a657")
      (grey0 "#7c6f64")
      (grey1 "#928374")
      (grey2 "#a89984")))
   nil
   nil
   gruvbox-themes-palette-common)
  "Gruvbox Material Dark Hard palette.")

(defcustom gruvbox-material-dark-hard-palette-overrides nil
  "Overrides for `gruvbox-material-dark-hard-palette'."
  :group 'gruvbox-themes
  :type '(repeat (list symbol (choice symbol string)))
  :link '(info-link "(modus-themes) Palette overrides"))

(modus-themes-theme
 'gruvbox-material-dark-hard
 'gruvbox-themes
 "Gruvbox Material Dark Hard"
 'dark
 'gruvbox-material-dark-hard-palette
 nil
 'gruvbox-material-dark-hard-palette-overrides
 'gruvbox-themes-custom-faces)

(provide 'gruvbox-material-dark-hard-theme)
;;; gruvbox-material-dark-hard-theme.el ends here
