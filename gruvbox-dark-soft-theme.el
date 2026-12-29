;;; gruvbox-dark-soft-theme.el --- Gruvbox Dark Soft -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(require 'gruvbox-themes)

(defconst gruvbox-dark-soft-palette
  (modus-themes-generate-palette
   (gruvbox-themes-generate-palette
    '((bg_dim "#252423")
      (bg0 "#32302f")
      (bg1 "#3c3836")
      (bg2 "#3c3836")
      (bg3 "#504945")
      (bg4 "#504945")
      (bg5 "#665c54")
      (bg_statusline1 "#3c3836")
      (bg_statusline2 "#46413e")
      (bg_statusline3 "#5b534d")
      (bg_visual_red "#543937")
      (bg_visual_yellow "#574833")
      (bg_visual_green "#424a3e")
      (bg_visual_blue "#404946")
      (bg_visual_purple "#4b3e45")
      (bg_diff_red "#472322")
      (bg_diff_green "#3d4220")
      (bg_diff_blue "#0f3a42")
      (bg_current_word "#45403d")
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
  "Gruvbox Dark Soft palette.")

(defcustom gruvbox-dark-soft-palette-overrides nil
  "Overrides for `gruvbox-dark-soft-palette'."
  :group 'gruvbox-themes
  :type '(repeat (list symbol (choice symbol string)))
  :link '(info-link "(modus-themes) Palette overrides"))

(modus-themes-theme
 'gruvbox-dark-soft
 'gruvbox-themes
 "Gruvbox Dark Soft"
 'dark
 'gruvbox-dark-soft-palette
 nil
 'gruvbox-dark-soft-palette-overrides
 'gruvbox-themes-custom-faces)

(provide 'gruvbox-dark-soft-theme)
;;; gruvbox-dark-soft-theme.el ends here
