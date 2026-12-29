;;; gruvbox-dark-medium-theme.el --- Gruvbox Dark Medium -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(require 'gruvbox-themes)

(defconst gruvbox-dark-medium-palette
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
      (fg0 "#ebdbb2")
      (fg1 "#ebdbb2")
      (red "#fb4934")
      (orange "#fe8019")
      (yellow "#fabd2f")
      (green "#b8bb26")
      (aqua "#8ec07c")
      (blue "#83a598")
      (purple "#d3869b")
      (bg_red "#cc241d")
      (bg_green "#b8bb26")
      (bg_yellow "#fabd2f")
      (grey0 "#7c6f64")
      (grey1 "#928374")
      (grey2 "#a89984")))
   nil
   nil
   gruvbox-themes-palette-common)
  "Gruvbox Dark Medium palette.")

(defcustom gruvbox-dark-medium-palette-overrides nil
  "Overrides for `gruvbox-dark-medium-palette'."
  :group 'gruvbox-themes
  :type '(repeat (list symbol (choice symbol string)))
  :link '(info-link "(modus-themes) Palette overrides"))

(modus-themes-theme
 'gruvbox-dark-medium
 'gruvbox-themes
 "Gruvbox Dark Medium"
 'dark
 'gruvbox-dark-medium-palette
 nil
 'gruvbox-dark-medium-palette-overrides
 'gruvbox-themes-custom-faces)

(provide 'gruvbox-dark-medium-theme)
;;; gruvbox-dark-medium-theme.el ends here
