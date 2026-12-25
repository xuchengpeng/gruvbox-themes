;;; gruvbox-dark-hard-theme.el --- Gruvbox Dark Hard -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(require 'gruvbox-themes)

(defconst gruvbox-dark-hard-palette
  (modus-themes-generate-palette
   (gruvbox-themes-generate-palette
    '((bg0 "#1d2021") ; dark0_hard
      (bg1 "#3c3836") ; dark1
      (bg2 "#504945") ; dark2
      (bg3 "#665c54") ; dark3
      (bg4 "#7c6f64") ; dark4
      (gray "#928374") ; gray_245
      (fg0 "#fbf1c7") ; light0
      (fg1 "#ebdbb2") ; light1
      (fg2 "#d5c4a1") ; light2
      (fg3 "#bdae93") ; light3
      (fg4 "#a89984") ; light4
      (red "#fb4934") ; bright_red
      (green "#b8bb26") ; bright_green
      (yellow "#fabd2f") ; bright_yellow
      (blue "#83a598") ; bright_blue
      (purple "#d3869b") ; bright_purple
      (aqua "#8ec07c") ; bright_aqua
      (orange "#fe8019"))) ; bright_orange
   nil
   nil
   gruvbox-themes-palette-common)
  "Gruvbox Dark Hard palette.")

(defcustom gruvbox-dark-hard-palette-overrides nil
  "Overrides for `gruvbox-dark-hard-palette'."
  :group 'gruvbox-themes
  :type '(repeat (list symbol (choice symbol string)))
  :link '(info-link "(modus-themes) Palette overrides"))

(modus-themes-theme
 'gruvbox-dark-hard
 'gruvbox-themes
 "Gruvbox Dark Hard"
 'dark
 'gruvbox-dark-hard-palette
 nil
 'gruvbox-dark-hard-palette-overrides
 'gruvbox-themes-custom-faces)

(provide 'gruvbox-dark-hard-theme)
;;; gruvbox-dark-hard-theme.el ends here
