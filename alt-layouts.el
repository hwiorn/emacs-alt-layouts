;;; alt-layouts.el --- Alternative English keyboard layouts for Emacs Quail -*- lexical-binding: t; -*-

;; Copyright (C) 2026 Tim Lee <hwiorn@gmail.com>

;; Author: Tim Lee <hwiorn@gmail.com>
;; Maintainer: Tim Lee <hwiorn@gmail.com>
;; URL: https://github.com/hwiorn/emacs-alt-layouts
;; Version: 1.1.0
;; Package-Requires: ((emacs "28.1"))
;; Keywords: i18n, keyboard, input-method, quail
;; SPDX-License-Identifier: GPL-3.0-or-later

;;; Commentary:
;; Unified registry and lazy loader for 15 alternative English input methods
;; (13 Quail keyboard layouts + 2 pure-Elisp Morse code input methods):
;; - Capewell-Dvorak (`english-capewell-dvorak')
;; - Colemak & variants (`english-colemak', `english-colemak-prog',
;;   `english-colemak-d-mod', `english-colemak-h-mod', `english-colemak-dh-mod')
;; - Halmak (`english-halmak', `english-halmak-prog')
;; - Keymacs (`english-keymacs')
;; - Minimak (`english-minimak-4key', `english-minimak-8key', `english-minimak-12key')
;; - Morse (`english-morse', `english-morse-mouse')
;; - Norman (`english-norman')
;;
;; Pairs seamlessly with `emacs-rofime' (https://github.com/hwiorn/emacs-rofime).

;;; Code:

(defgroup alt-layouts nil
  "Alternative English keyboard layouts for Emacs Quail."
  :group 'leim
  :prefix "alt-layouts-")

(defconst alt-layouts-alist
  '(("english-capewell-dvorak" "English" "CDV@" "Capewell-Dvorak layout" "capewell-dvorak-layout")
    ("english-colemak"         "English" "CLMK" "Colemak layout" "colemak-layout")
    ("english-colemak-prog"    "English" "CLMKP" "Programmer Colemak layout" "colemak-layout")
    ("english-colemak-d-mod"   "English" "CMK/D" "Colemak-D mod layout" "colemak-layout")
    ("english-colemak-h-mod"   "English" "CMK/H" "Colemak-H mod layout" "colemak-layout")
    ("english-colemak-dh-mod"  "English" "CMK/DH" "Colemak-DH mod layout" "colemak-layout")
    ("english-halmak"          "English" "HLMK" "Halmak layout" "halmak-layout")
    ("english-halmak-prog"     "English" "HLMKP" "Programmer Halmak layout" "halmak-layout")
    ("english-keymacs"         "English" "KMCS" "Keymacs layout" "keymacs-layout")
    ("english-minimak-4key"    "English" "MNMK/4" "Minimak 4-key layout" "minimak-layout")
    ("english-minimak-8key"    "English" "MNMK/8" "Minimak 8-key layout" "minimak-layout")
    ("english-minimak-12key"   "English" "MNMK/12" "Minimak 12-key layout" "minimak-layout")
    ("english-morse"           "English" "MRS" "Morse code 2-key paddle input method" "morse-layout" alt-layouts--activate-morse)
    ("english-morse-mouse"     "English" "MRSM" "Morse code 1-key mouse hold-duration input method" "morse-layout" alt-layouts--activate-morse)
    ("english-norman"          "English" "NRMN" "Norman layout" "norman-layout"))
  "List of (NAME LANGUAGE TITLE DOC LIBRARY [USE-FUNC]) layout entries.")

(declare-function morse-layout-activate "morse-layout" (input-method &rest args))

(defun alt-layouts--activate-morse (name &rest args)
  "Lazily load `morse-layout' and activate Morse input method NAME."
  (require 'morse-layout)
  (apply #'morse-layout-activate name args))

;;;###autoload
(defun alt-layouts-register-all ()
  "Register all alternative keyboard layouts with Emacs `input-method-alist'.
Layouts are loaded lazily when first activated."
  (interactive)
  (dolist (entry alt-layouts-alist)
    (pcase-let ((`(,name ,lang ,title ,doc ,lib . ,rest) entry))
      (let ((use-func (or (car rest) #'quail-use-package)))
        (register-input-method name lang use-func title doc lib)))))

;;;###autoload
(defun alt-layouts-load-all ()
  "Eagerly load all 7 alternative layout libraries."
  (interactive)
  (dolist (lib '(capewell-dvorak-layout
                 colemak-layout
                 halmak-layout
                 keymacs-layout
                 minimak-layout
                 morse-layout
                 norman-layout))
    (require lib)))

;;;###autoload
(defun alt-layouts-list ()
  "Return the list of registered alternative layout input method names."
  (mapcar #'car alt-layouts-alist))

;; Register lazily on load (zero Quail table parsing until a layout is activated)
(alt-layouts-register-all)

(provide 'alt-layouts)

;;; alt-layouts.el ends here
