;;; gruvbox-light-soft-theme.el --- Gruvbox Light Soft -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(require 'gruvbox-themes)

(defconst gruvbox-light-soft-palette
  (modus-themes-generate-palette
   (gruvbox-themes-generate-palette
    '((bg0 "#f2e5bc") ; light0_soft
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
  "Gruvbox Light Soft palette.")

(defcustom gruvbox-light-soft-palette-overrides nil
  "Overrides for `gruvbox-light-soft-palette'."
  :group 'gruvbox-themes
  :type '(repeat (list symbol (choice symbol string)))
  :link '(info-link "(modus-themes) Palette overrides"))

(modus-themes-theme
 'gruvbox-light-soft
 'gruvbox-themes
 "Gruvbox Light Soft"
 'light
 'gruvbox-light-soft-palette
 nil
 'gruvbox-light-soft-palette-overrides
 'gruvbox-themes-custom-faces)

(provide 'gruvbox-light-soft-theme)
;;; gruvbox-light-soft-theme.el ends here
