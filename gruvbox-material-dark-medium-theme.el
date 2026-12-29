;;; gruvbox-material-dark-medium-theme.el --- Gruvbox Material Dark Medium -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(require 'gruvbox-themes)

(defconst gruvbox-material-dark-medium-palette
  (modus-themes-generate-palette
   (gruvbox-themes-generate-palette
    '((bg_dim "#1b1b1b")
      (bg0 "#282828")
      (bg1 "#32302f")
      (bg2 "#32302f")
      (bg3 "#45403d")
      (bg4 "#45403d")
      (bg5 "#5a524c")
      (bg_statusline1 "#32302f")
      (bg_statusline2 "#3a3735")
      (bg_statusline3 "#504945")
      (bg_visual_red "#4c3432")
      (bg_visual_yellow "#4f422e")
      (bg_visual_green "#3b4439")
      (bg_visual_blue "#374141")
      (bg_visual_purple "#443840")
      (bg_diff_red "#402120")
      (bg_diff_green "#34381b")
      (bg_diff_blue "#0e363e")
      (bg_current_word "#3c3836")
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
  "Gruvbox Material Dark Medium palette.")

(defcustom gruvbox-material-dark-medium-palette-overrides nil
  "Overrides for `gruvbox-material-dark-medium-palette'."
  :group 'gruvbox-themes
  :type '(repeat (list symbol (choice symbol string)))
  :link '(info-link "(modus-themes) Palette overrides"))

(modus-themes-theme
 'gruvbox-material-dark-medium
 'gruvbox-themes
 "Gruvbox Material Dark Medium"
 'dark
 'gruvbox-material-dark-medium-palette
 nil
 'gruvbox-material-dark-medium-palette-overrides
 'gruvbox-themes-custom-faces)

(provide 'gruvbox-material-dark-medium-theme)
;;; gruvbox-material-dark-medium-theme.el ends here
