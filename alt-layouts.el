;;; alt-layouts.el --- Alternative English keyboard layouts for Emacs Quail -*- lexical-binding: t; -*-

;; Copyright (C) 2026 Tim Lee <hwiorn@gmail.com>

;; Author: Tim Lee <hwiorn@gmail.com>
;; Maintainer: Tim Lee <hwiorn@gmail.com>
;; URL: https://github.com/hwiorn/emacs-alt-layouts
;; Version: 1.0.0
;; Package-Requires: ((emacs "28.1"))
;; Keywords: i18n, keyboard, input-method, quail
;; SPDX-License-Identifier: GPL-3.0-or-later

;;; Commentary:
;; Unified registry and lazy loader for 13 alternative English keyboard layouts
;; implemented as Emacs Quail input methods:
;; - Capewell-Dvorak (`english-capewell-dvorak')
;; - Colemak & variants (`english-colemak', `english-colemak-prog',
;;   `english-colemak-d-mod', `english-colemak-h-mod', `english-colemak-dh-mod')
;; - Halmak (`english-halmak', `english-halmak-prog')
;; - Keymacs (`english-keymacs')
;; - Minimak (`english-minimak-4key', `english-minimak-8key', `english-minimak-12key')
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
    ("english-norman"          "English" "NRMN" "Norman layout" "norman-layout"))
  "List of (NAME LANGUAGE TITLE DOC LIBRARY) entries for alternative layouts.")

;;;###autoload
(defun alt-layouts-register-all ()
  "Register all alternative keyboard layouts with Emacs `input-method-alist'.
Layouts are loaded lazily via `quail-use-package' when first activated."
  (interactive)
  (dolist (entry alt-layouts-alist)
    (pcase-let ((`(,name ,lang ,title ,doc ,lib) entry))
      (register-input-method name lang #'quail-use-package title doc lib))))

;;;###autoload
(defun alt-layouts-load-all ()
  "Eagerly load all 6 alternative layout libraries."
  (interactive)
  (dolist (lib '(capewell-dvorak-layout
                 colemak-layout
                 halmak-layout
                 keymacs-layout
                 minimak-layout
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
