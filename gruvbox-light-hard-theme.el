;;; gruvbox-light-hard-theme.el --- Gruvbox Light Hard -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(require 'gruvbox-themes)

(defconst gruvbox-light-hard-palette
  (modus-themes-generate-palette
   (gruvbox-themes-generate-palette
    '((bg0 "#f9f5d7") ; light0_hard
      (bg1 "#ebdbb2") ; light1
      (bg2 "#d5c4a1") ; light2
      (bg3 "#bdae93") ; light3
      (bg4 "#a89984") ; light4
      (gray "#928374") ; gray_244
      (fg0 "#282828") ; dark0
      (fg1 "#3c3836") ; dark1
      (fg2 "#504945") ; dark2
      (fg3 "#665c54") ; dark3
      (fg4 "#7c6f64") ; dark4
      (red "#9d0006") ; faded_red
      (green "#79740e") ; faded_green
      (yellow "#b57614") ; faded_yellow
      (blue "#076678") ; faded_blue
      (purple "#8f3f71") ; faded_purple
      (aqua "#427b58") ; faded_aqua
      (orange "#af3a03"))) ; faded_orange
   nil
   nil
   gruvbox-themes-palette-common)
  "Gruvbox Light Hard palette.")

(defcustom gruvbox-light-hard-palette-overrides nil
  "Overrides for `gruvbox-light-hard-palette'."
  :group 'gruvbox-themes
  :type '(repeat (list symbol (choice symbol string)))
  :link '(info-link "(modus-themes) Palette overrides"))

(modus-themes-theme
 'gruvbox-light-hard
 'gruvbox-themes
 "Gruvbox Light Hard"
 'light
 'gruvbox-light-hard-palette
 nil
 'gruvbox-light-hard-palette-overrides
 'gruvbox-themes-custom-faces)

(provide 'gruvbox-light-hard-theme)
;;; gruvbox-light-hard-theme.el ends here
