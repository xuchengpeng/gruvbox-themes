;;; gruvbox-material-light-soft-theme.el --- Gruvbox Material Light Soft -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(require 'gruvbox-themes)

(defconst gruvbox-material-light-soft-palette
  (modus-themes-generate-palette
   (gruvbox-themes-generate-palette
    '((bg_dim "#ebdbb2")
      (bg0 "#f2e5bc")
      (bg1 "#eddeb5")
      (bg2 "#ebdbb2")
      (bg3 "#e6d5ae")
      (bg4 "#dac9a5")
      (bg5 "#d5c4a1")
      (bg_statusline1 "#ebdbb2")
      (bg_statusline2 "#ebdbb2")
      (bg_statusline3 "#dac9a5")
      (bg_visual_red "#efd2b3")
      (bg_visual_yellow "#f3deaa")
      (bg_visual_green "#d7d9ae")
      (bg_visual_blue "#d3d5b8")
      (bg_visual_purple "#e8d4ba")
      (bg_diff_red "#f7d9b9")
      (bg_diff_green "#dfe1b4")
      (bg_diff_blue "#dbddbf")
      (bg_current_word "#ebdbb2")
      (fg0 "#654735")
      (fg1 "#4f3829")
      (red "#c14a4a")
      (orange "#c35e0a")
      (yellow "#b47109")
      (green "#6c782e")
      (aqua "#4c7a5d")
      (blue "#45707a")
      (purple "#945e80")
      (bg_red "#ae5858")
      (bg_green "#6f8352")
      (bg_yellow "#a96b2c")
      (grey0 "#a89984")
      (grey1 "#928374")
      (grey2 "#7c6f64")))
   nil
   nil
   gruvbox-themes-palette-common)
  "Gruvbox Material Light Soft palette.")

(defcustom gruvbox-material-light-soft-palette-overrides nil
  "Overrides for `gruvbox-material-light-soft-palette'."
  :group 'gruvbox-themes
  :type '(repeat (list symbol (choice symbol string)))
  :link '(info-link "(modus-themes) Palette overrides"))

(modus-themes-theme
 'gruvbox-material-light-soft
 'gruvbox-themes
 "Gruvbox Material Light Soft"
 'light
 'gruvbox-material-light-soft-palette
 nil
 'gruvbox-material-light-soft-palette-overrides
 'gruvbox-themes-custom-faces)

(provide 'gruvbox-material-light-soft-theme)
;;; gruvbox-material-light-soft-theme.el ends here
