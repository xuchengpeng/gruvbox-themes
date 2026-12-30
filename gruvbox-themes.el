;;; gruvbox-themes.el --- Gruvbox themes. -*- lexical-binding: t; -*-

;; Package-Requires: ((emacs "29.1") (modus-themes "5.0.0"))
;; Keywords: faces, themes

;;; Commentary:
;;; Gruvbox themes implemented as derivatives of the Modus themes.
;;; Color roles follow the official Gruvbox colorscheme:
;;; https://github.com/morhetz/gruvbox
;;; Extended palettes and the Material variants follow Gruvbox Material:
;;; https://github.com/sainnhe/gruvbox-material
;;; Code:

(require 'cl-lib)
(require 'subr-x)
(require 'modus-themes)

(defgroup gruvbox-themes nil
  "Gruvbox themes."
  :group 'faces)

(defconst gruvbox-themes-with-properties
  '((gruvbox-dark-hard gruvbox-themes "Gruvbox Dark Hard" dark gruvbox-dark-hard-palette nil gruvbox-dark-hard-palette-overrides)
    (gruvbox-dark-medium gruvbox-themes "Gruvbox Dark Medium" dark gruvbox-dark-medium-palette nil gruvbox-dark-medium-palette-overrides)
    (gruvbox-dark-soft gruvbox-themes "Gruvbox Dark Soft" dark gruvbox-dark-soft-palette nil gruvbox-dark-soft-palette-overrides)
    (gruvbox-light-hard gruvbox-themes "Gruvbox Light Hard" light gruvbox-light-hard-palette nil gruvbox-light-hard-palette-overrides)
    (gruvbox-light-medium gruvbox-themes "Gruvbox Light Medium" light gruvbox-light-medium-palette nil gruvbox-light-medium-palette-overrides)
    (gruvbox-light-soft gruvbox-themes "Gruvbox Light Soft" light gruvbox-light-soft-palette nil gruvbox-light-soft-palette-overrides)
    (gruvbox-material-dark-hard gruvbox-themes "Gruvbox Material Dark Hard" dark gruvbox-material-dark-hard-palette nil gruvbox-material-dark-hard-palette-overrides)
    (gruvbox-material-dark-medium gruvbox-themes "Gruvbox Material Dark Medium" dark gruvbox-material-dark-medium-palette nil gruvbox-material-dark-medium-palette-overrides)
    (gruvbox-material-dark-soft gruvbox-themes "Gruvbox Material Dark Soft" dark gruvbox-material-dark-soft-palette nil gruvbox-material-dark-soft-palette-overrides)
    (gruvbox-material-light-hard gruvbox-themes "Gruvbox Material Light Hard" light gruvbox-material-light-hard-palette nil gruvbox-material-light-hard-palette-overrides)
    (gruvbox-material-light-medium gruvbox-themes "Gruvbox Material Light Medium" light gruvbox-material-light-medium-palette nil gruvbox-material-light-medium-palette-overrides)
    (gruvbox-material-light-soft gruvbox-themes "Gruvbox Material Light Soft" light gruvbox-material-light-soft-palette nil gruvbox-material-light-soft-palette-overrides))
  "Properties of the Gruvbox themes.")

(defvar gruvbox-themes--declared-p nil)

(defun gruvbox-themes-declare-themes ()
  "Declare the Gruvbox themes."
  (unless gruvbox-themes--declared-p
    (dolist (theme gruvbox-themes-with-properties)
      (apply #'modus-themes-declare theme)
      (modus-themes-register (car theme)))
    (setq gruvbox-themes--declared-p t)))

(gruvbox-themes-declare-themes)

(defconst gruvbox-themes-palette-common
  '((fringe unspecified)
    (fg-region unspecified)
    (bg-diff-context bg-dim)

    (bg-tab-bar bg-alt)
    (bg-tab-current bg-main)
    (bg-tab-other bg4)

    (fg-link-symbolic aqua)
    (underline-link blue)
    (underline-link-visited purple)
    (underline-link-symbolic aqua)

    (bg-mode-line-active bg_statusline3)
    (fg-mode-line-active fg-main)
    (bg-mode-line-inactive bg_statusline2)
    (fg-mode-line-inactive fg-dim)
    (border-mode-line-active bg-mode-line-active)
    (border-mode-line-inactive bg-mode-line-inactive)

    (bg-line-number-active unspecified)
    (fg-line-number-active yellow)
    (bg-line-number-inactive unspecified)
    (fg-line-number-inactive grey0)

    (bg-prominent-err bg-err)
    (bg-prominent-warning bg-warning)
    (bg-prominent-note bg-info)
    (fg-prominent-err err)
    (fg-prominent-warning warning)
    (fg-prominent-note info)

    (bg-space unspecified)
    (fg-space border)

    (bg-active-argument bg-warning)
    (fg-active-argument warning)
    (bg-active-value bg-info)
    (fg-active-value info)

    (bg-mark-delete bg-err)
    (fg-mark-delete err)
    (bg-mark-select bg-info)
    (fg-mark-select info)
    (bg-mark-other bg-warning)
    (fg-mark-other warning)

    (bg-search-current bg-red-intense)
    (fg-search-current fg-main)
    (bg-search-lazy bg-green-intense)
    (fg-search-lazy fg-main)
    (bg-search-static bg-yellow-nuanced)
    (fg-search-static fg-main)
    (bg-search-replace bg-yellow-subtle)
    (fg-search-replace fg-main)
    (bg-search-rx-group-0 bg-blue-subtle)
    (fg-search-rx-group-0 fg-main)
    (bg-search-rx-group-1 bg-magenta-subtle)
    (fg-search-rx-group-1 fg-main)
    (bg-search-rx-group-2 bg-red-subtle)
    (fg-search-rx-group-2 fg-main)
    (bg-search-rx-group-3 bg-cyan-subtle)
    (fg-search-rx-group-3 fg-main)

    (fg-completion-match-0 accent-0)
    (fg-completion-match-1 accent-1)
    (fg-completion-match-2 accent-2)
    (fg-completion-match-3 accent-3)

    (fg-heading-0 fg-main)
    (fg-heading-1 rainbow-0)
    (fg-heading-2 rainbow-1)
    (fg-heading-3 rainbow-2)
    (fg-heading-4 rainbow-3)
    (fg-heading-5 rainbow-4)
    (fg-heading-6 rainbow-5)
    (fg-heading-7 rainbow-6)
    (fg-heading-8 rainbow-7)

    (err red)
    (warning yellow)
    (info blue)
    (underline-err red)
    (underline-warning yellow)
    (underline-note aqua)
    (modeline-err red)
    (modeline-warning yellow)
    (modeline-info blue)

    (fg-link blue)
    (fg-link-visited purple)
    (name green)
    (keybind blue)
    (identifier blue)
    (fg-prompt orange)

    (bracket fg-main)
    (delimiter fg-main)
    (docmarkup aqua)
    (number purple)
    (operator fg-main)
    (property blue)

    (builtin orange)
    (comment grey1)
    (constant purple)
    (fnname green)
    (fnname-call green)
    (keyword red)
    (preprocessor aqua)
    (docstring grey1)
    (string green)
    (type yellow)
    (variable blue)
    (variable-use blue)
    (rx-backslash orange)
    (rx-construct orange)

    (accent-0 blue)
    (accent-1 purple)
    (accent-2 red)
    (accent-3 orange)

    (date-common blue)
    (date-deadline red)
    (date-deadline-subtle red)
    (date-event fg-alt)
    (date-holiday orange)
    (date-holiday-other blue)
    (date-now fg-main)
    (date-range fg-alt)
    (date-scheduled yellow)
    (date-scheduled-subtle yellow)
    (date-weekday blue)
    (date-weekend purple)

    (fg-prose-code aqua)
    (prose-done green)
    (fg-prose-macro aqua)
    (prose-metadata grey1)
    (prose-metadata-value fg-alt)
    (prose-table fg-alt)
    (prose-table-formula orange)
    (prose-tag grey1)
    (prose-todo orange)
    (fg-prose-verbatim green)

    (mail-cite-0 blue)
    (mail-cite-1 aqua)
    (mail-cite-2 green)
    (mail-cite-3 purple)
    (mail-part blue)
    (mail-recipient blue)
    (mail-subject fg-main)
    (mail-other fg-alt)

    (rainbow-0 red)
    (rainbow-1 orange)
    (rainbow-2 yellow)
    (rainbow-3 green)
    (rainbow-4 aqua)
    (rainbow-5 blue)
    (rainbow-6 purple)
    (rainbow-7 grey1)
    (rainbow-8 fg-main))
  "Palette mappings shared by all Gruvbox themes.")

(defun gruvbox-themes-generate-palette (base-colors)
  "Generate the Gruvbox palette entries from BASE-COLORS."
  (let* ((c (lambda (name)
              (or (car (alist-get name base-colors))
                  (error "Gruvbox palette lacks `%s'" name))))
         (bl (lambda (fg alpha)
               (modus-themes-generate-color-blend
                (funcall c fg) (funcall c 'bg0) alpha)))
         (hues '((red orange purple red red)
                 (green yellow aqua green green)
                 (yellow orange green yellow yellow)
                 (blue aqua purple blue blue)
                 (magenta red blue purple purple)
                 (cyan green blue aqua aqua)))
         (named
          (append
           `((bg-main ,(funcall c 'bg0))
             (fg-main ,(funcall c 'fg0))
             (bg-dim ,(funcall c 'bg_dim))
             (fg-dim ,(funcall c 'grey1))
             (bg-alt ,(funcall c 'bg2))
             (fg-alt ,(funcall c 'fg1))
             (bg-active ,(funcall c 'bg1))
             (bg-inactive ,(funcall c 'bg_dim))
             (border ,(funcall c 'bg5))
             (magenta ,(funcall c 'purple))
             (cyan ,(funcall c 'aqua))
             (cursor ,(funcall c 'fg1))
             (bg-completion ,(funcall c 'bg5))
             (bg-popup ,(funcall c 'bg3))
             (bg-hover ,(funcall c 'bg_current_word))
             (bg-hover-secondary ,(funcall c 'bg1))
             (bg-hl-line ,(funcall c 'bg1))
             (bg-region ,(funcall c 'bg3))
             (bg-paren-match ,(funcall c 'bg4))
             (bg-paren-expression ,(funcall c 'bg1))
             (fg-paren-match ,(funcall c 'fg1))
             (bg-err ,(funcall c 'bg_visual_red))
             (bg-warning ,(funcall c 'bg_visual_yellow))
             (bg-info ,(funcall c 'bg_visual_blue)))
           (cl-loop for (name warmer cooler faint intense) in hues
                    nconc `((,(intern (format "%s-warmer" name)) ,(funcall c warmer))
                            (,(intern (format "%s-cooler" name)) ,(funcall c cooler))
                            (,(intern (format "%s-faint" name)) ,(funcall c faint))
                            (,(intern (format "%s-intense" name)) ,(funcall c intense))))
           (cl-loop for (name accent) in '((red red) (green green) (yellow yellow)
                                           (blue blue) (magenta purple) (cyan aqua))
                    nconc `((,(intern (format "bg-%s-intense" name)) ,(funcall bl accent 0.30))
                            (,(intern (format "bg-%s-subtle" name)) ,(funcall bl accent 0.20))
                            (,(intern (format "bg-%s-nuanced" name)) ,(funcall bl accent 0.10))))
           (cl-loop for (name bg-key accent) in '((added bg_diff_green green)
                                                  (changed bg_diff_blue blue)
                                                  (removed bg_diff_red red))
                    nconc `((,(intern (format "bg-%s" name)) ,(funcall c bg-key))
                            (,(intern (format "bg-%s-faint" name)) ,(funcall bl accent 0.10))
                            (,(intern (format "bg-%s-refine" name)) ,(funcall bl accent 0.25))
                            (,(intern (format "bg-%s-fringe" name)) ,(funcall c accent))
                            (,(intern (format "fg-%s" name)) ,(funcall c accent))
                            (,(intern (format "fg-%s-intense" name)) ,(funcall c accent)))))))
    (append named base-colors)))

(defconst gruvbox-themes-custom-faces
  '(`(success ((,c :inherit modus-themes-bold :foreground ,green))))
  "Custom faces for the Gruvbox themes.")

;;;###autoload
(define-minor-mode gruvbox-themes-take-over-modus-themes-mode
  "When enabled, all Modus themes commands consider only Gruvbox themes."
  :global t
  :init-value nil)

(cl-defmethod modus-themes-get-themes (&context (gruvbox-themes-take-over-modus-themes-mode (eql t)))
  "Return Gruvbox themes when take-over mode is enabled."
  (if-let* ((themes (modus-themes-get-all-known-themes 'gruvbox-themes))
            (sorted-a-z (sort themes #'string-lessp))
            (sorted-light-dark (modus-themes-sort sorted-a-z 'light)))
      sorted-light-dark
    (modus-themes-sort (sort (mapcar #'car gruvbox-themes-with-properties) #'string-lessp) 'light)))

;;;; Convenience commands

;;;###autoload (autoload 'gruvbox-themes-toggle "gruvbox-themes")
(modus-themes-define-derivative-command gruvbox-themes toggle)

;;;###autoload (autoload 'gruvbox-themes-select "gruvbox-themes")
(modus-themes-define-derivative-command gruvbox-themes select)

;;;###autoload (autoload 'gruvbox-themes-select-light "gruvbox-themes")
(modus-themes-define-derivative-command gruvbox-themes select-light)

;;;###autoload (autoload 'gruvbox-themes-select-dark "gruvbox-themes")
(modus-themes-define-derivative-command gruvbox-themes select-dark)

;;;###autoload (autoload 'gruvbox-themes-rotate "gruvbox-themes")
(modus-themes-define-derivative-command gruvbox-themes rotate)

;;;###autoload (autoload 'gruvbox-themes-load-random "gruvbox-themes")
(modus-themes-define-derivative-command gruvbox-themes load-random)

;;;###autoload (autoload 'gruvbox-themes-load-random-light "gruvbox-themes")
(modus-themes-define-derivative-command gruvbox-themes load-random-light)

;;;###autoload (autoload 'gruvbox-themes-load-random-dark "gruvbox-themes")
(modus-themes-define-derivative-command gruvbox-themes load-random-dark)

;;;###autoload (autoload 'gruvbox-themes-list-colors "gruvbox-themes")
(modus-themes-define-derivative-command gruvbox-themes list-colors)

;;;###autoload (autoload 'gruvbox-themes-list-colors-current "gruvbox-themes")
(modus-themes-define-derivative-command gruvbox-themes list-colors-current)

;;;; Add themes from package to path

;;;###autoload
(when load-file-name
  (let ((dir (file-name-directory load-file-name)))
    (unless (equal dir (expand-file-name "themes/" data-directory))
      (add-to-list 'custom-theme-load-path dir))))

(provide 'gruvbox-themes)
;;; gruvbox-themes.el ends here
