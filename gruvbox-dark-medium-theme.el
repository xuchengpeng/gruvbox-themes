;;; gruvbox-dark-medium-theme.el --- Gruvbox Dark Medium -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(require 'gruvbox-themes)

(defconst gruvbox-dark-medium-palette
  (modus-themes-generate-palette
   (gruvbox-themes-generate-palette
    '((bg0 "#282828") ; dark0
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
