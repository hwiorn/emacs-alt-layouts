;;; morse-layout.el --- Morse code input methods with live overlay for Emacs -*- lexical-binding: t; -*-

;; Copyright (C) 2026 Tim Lee <hwiorn@gmail.com>

;; Author: Tim Lee <hwiorn@gmail.com>
;; Maintainer: Tim Lee <hwiorn@gmail.com>
;; URL: https://github.com/hwiorn/emacs-alt-layouts
;; Version: 1.1.0
;; Package-Requires: ((emacs "28.1"))
;; Keywords: i18n, keyboard, input-method, morse
;; SPDX-License-Identifier: GPL-3.0-or-later

;;; Commentary:
;; Pure Emacs Lisp Morse code input methods with live inline preedit overlay
;; (inspired by Emacs-Hangul-IM-Ext Ahnmatae and emacs-plover).
;;
;; Because GNU Emacs does not expose physical keyboard key-up (key-release)
;; events to Emacs Lisp, this library provides two pure-Elisp Morse input modes:
;;
;; 1. `english-morse' (2-key paddle / iambic style):
;;    Separate keys for dit (default `f' / `.') and dah (default `j' / `-').
;;    Uses `sit-for' with `morse-layout-char-delay' to compose symbols in an
;;    inline overlay and commits the decoded character on timeout or Space.
;;
;; 2. `english-morse-mouse' (1-key mouse button hold-duration style):
;;    Uses Emacs's native `down-mouse-N' and `mouse-N' / `drag-mouse-N' events
;;    (including double/triple click events for rapid tapping) to measure real
;;    press-to-release duration (`morse-layout-dah-threshold') and commits
;;    after `morse-layout-char-delay' while showing live composition in an
;;    inline overlay.

;;; Code:

(require 'cl-lib)

(defgroup morse-layout nil
  "Morse code input methods with inline overlay preedit."
  :group 'alt-layouts
  :prefix "morse-layout-")

(defface morse-layout-preedit-face
  '((t :underline t :weight bold))
  "Face used for the inline Morse code composition overlay."
  :group 'morse-layout)

(defface morse-layout-unknown-face
  '((t :underline t :inherit warning))
  "Face used in the overlay when the Morse sequence has no match."
  :group 'morse-layout)

(defcustom morse-layout-dit-keys '(?f ?F ?.)
  "Character events recognized as dit (short signal) in `english-morse'."
  :type '(repeat character)
  :group 'morse-layout)

(defcustom morse-layout-dah-keys '(?j ?J ?-)
  "Character events recognized as dah (long signal) in `english-morse'."
  :type '(repeat character)
  :group 'morse-layout)

(defcustom morse-layout-char-delay 0.35
  "Idle delay in seconds before committing the composed Morse character."
  :type 'number
  :group 'morse-layout)

(defcustom morse-layout-dah-threshold 0.18
  "Hold duration in seconds separating dit (< threshold) from dah (>= threshold).
Used by `english-morse-mouse'."
  :type 'number
  :group 'morse-layout)

(defcustom morse-layout-word-gap nil
  "Optional idle gap in seconds after a mouse commit to auto-insert a space.
When nil, spaces are entered manually with Space."
  :type '(choice (const :tag "Disabled (manual Space)" nil)
                 (number :tag "Gap in seconds"))
  :group 'morse-layout)

(defcustom morse-layout-show-overlay t
  "When non-nil, display the live Morse composition overlay at point."
  :type 'boolean
  :group 'morse-layout)

(defvar morse-layout-mouse-mode-map (make-sparse-keymap)
  "Keymap active when `morse-layout-mouse-mode' is enabled.")

(defun morse-layout--populate-mouse-keymap (keymap button)
  "Populate KEYMAP with press/release bindings for mouse BUTTON (1, 2, or 3)."
  (let ((btn (number-to-string button)))
    (dolist (prefix '("" "double-" "triple-"))
      (define-key keymap (vector (intern (format "%sdown-mouse-%s" prefix btn)))
                  #'morse-layout-mouse-down)
      (define-key keymap (vector (intern (format "%smouse-%s" prefix btn)))
                  #'morse-layout-mouse-up)
      (define-key keymap (vector (intern (format "%sdrag-mouse-%s" prefix btn)))
                  #'morse-layout-mouse-up)))
  (define-key keymap (kbd "DEL")
              '(menu-item "" morse-layout-mouse-backspace
                          :filter (lambda (cmd)
                                    (when (morse-layout--mouse-composing-p) cmd))))
  (define-key keymap [backspace]
              '(menu-item "" morse-layout-mouse-backspace
                          :filter (lambda (cmd)
                                    (when (morse-layout--mouse-composing-p) cmd))))
  (define-key keymap (kbd "ESC")
              '(menu-item "" morse-layout-mouse-cancel
                          :filter (lambda (cmd)
                                    (when (morse-layout--mouse-composing-p) cmd))))
  (define-key keymap (kbd "SPC")
              '(menu-item "" morse-layout-mouse-commit-now
                          :filter (lambda (cmd)
                                    (when (morse-layout--mouse-composing-p) cmd))))
  keymap)

(defcustom morse-layout-mouse-button 1
  "Mouse button number (1, 2, or 3) used in `english-morse-mouse'."
  :type '(choice (const :tag "Left button (mouse-1)" 1)
                 (const :tag "Middle button (mouse-2)" 2)
                 (const :tag "Right button (mouse-3)" 3))
  :set (lambda (sym val)
         (set-default sym val)
         (when (keymapp morse-layout-mouse-mode-map)
           (setcdr morse-layout-mouse-mode-map nil)
           (morse-layout--populate-mouse-keymap morse-layout-mouse-mode-map val)))
  :group 'morse-layout)

;; Ensure initial keymap is populated even when loaded without custom setter
(morse-layout--populate-mouse-keymap morse-layout-mouse-mode-map
                                     morse-layout-mouse-button)

(defconst morse-layout-table
  '(;; Letters
    (".-"    . "a")  ("-..."  . "b")  ("-.-."  . "c")  ("-.."   . "d")
    ("."     . "e")  ("..-."  . "f")  ("--."   . "g")  ("...."  . "h")
    (".."    . "i")  (".---"  . "j")  ("-.-"   . "k")  (".-.."  . "l")
    ("--"    . "m")  ("-."    . "n")  ("---"   . "o")  (".--."  . "p")
    ("--.-"  . "q")  (".-."   . "r")  ("..."   . "s")  ("-"     . "t")
    ("..-"   . "u")  ("...-"  . "v")  (".--"   . "w")  ("-..-"  . "x")
    ("-.--"  . "y")  ("--.."  . "z")
    ;; Digits
    ("-----" . "0")  (".----" . "1")  ("..---" . "2")  ("...--" . "3")
    ("....-" . "4")  ("....." . "5")  ("-...." . "6")  ("--..." . "7")
    ("---.." . "8")  ("----." . "9")
    ;; Punctuation
    (".-.-.-" . ".")  ("--..--" . ",")  ("..--.." . "?")  (".----." . "'")
    ("-.-.--" . "!")  ("-..-."  . "/")  ("-.--."  . "(")  ("-.--.-" . ")")
    (".-..."  . "&")  ("---..." . ":")  ("-.-.-." . ";")  ("-...-"  . "=")
    (".-.-."  . "+")  ("-....-" . "-")  ("..--.-" . "_")  (".-..-." . "\"")
    ("...-..-" . "$") (".--.-." . "@"))
  "ITU International Morse Code decoding table.")

(defvar morse-layout--evil-bypass-states '(normal visual motion operator)
  "Evil states where Morse keyboard input passes through untranslated.")

(defun morse-layout--evil-passthrough-p ()
  "Return non-nil if Evil is active in a non-inserting state."
  (and (bound-and-true-p evil-local-mode)
       (boundp 'evil-state)
       (memq evil-state morse-layout--evil-bypass-states)))

(defun morse-layout-decode (code &optional upcase-p)
  "Decode Morse string CODE (of `.' and `-') into a character string, or nil.
When UPCASE-P is non-nil, uppercase the decoded letter."
  (let ((ch (cdr (assoc code morse-layout-table))))
    (when ch
      (if upcase-p (upcase ch) ch))))

(defun morse-layout--format-visual (code)
  "Format Morse CODE using middle dots (`·') and hyphens (`-') for display."
  (replace-regexp-in-string "\\." "·" code))

(defun morse-layout--update-overlay (ov code upcase-p &optional pressing)
  "Update inline preedit overlay OV to display Morse CODE and decoded preview.
UPCASE-P controls preview casing.  When PRESSING is non-nil, append an active
key-down indicator."
  (when (and morse-layout-show-overlay (overlayp ov))
    (let* ((visual (morse-layout--format-visual code))
           (decoded (and (> (length code) 0)
                         (morse-layout-decode code upcase-p)))
           (face (if (or (string-empty-p code) decoded)
                     'morse-layout-preedit-face
                   'morse-layout-unknown-face))
           (label (cond
                   ((and (string-empty-p code) pressing) "[…]")
                   (pressing (format "[%s…]" visual))
                   (decoded (format "[%s → %s]" visual decoded))
                   (t (format "[%s → ?]" visual)))))
      (overlay-put ov 'after-string (propertize label 'face face)))))

(defun morse-layout--dit-key-p (ch)
  "Return non-nil if CH is configured as a dit key."
  (and (characterp ch) (memq ch morse-layout-dit-keys)))

(defun morse-layout--dah-key-p (ch)
  "Return non-nil if CH is configured as a dah key."
  (and (characterp ch) (memq ch morse-layout-dah-keys)))

(defun morse-layout--uppercase-letter-p (ch)
  "Return non-nil if CH is an uppercase ASCII letter."
  (and (characterp ch) (<= ?A ch) (<= ch ?Z)))

;;; Mode 1: 2-Key Paddle Input Method (`english-morse')

(defun morse-layout--collect-paddle (first-key ov)
  "Collect a Morse character starting with FIRST-KEY, updating overlay OV.
Returns a cons cell (CODE . UPCASE-P), or nil if cancelled."
  (let ((code (if (morse-layout--dit-key-p first-key) "." "-"))
        (upcase-p (morse-layout--uppercase-letter-p first-key))
        (done nil))
    (morse-layout--update-overlay ov code upcase-p)
    (while (and (not done)
                (not (sit-for morse-layout-char-delay)))
      (let ((ev (read-event)))
        (cond
         ((memq ev '(?\e escape ?\C-g))
          (setq code "" done t))
         ((memq ev '(backspace ?\d ?\b))
          (if (<= (length code) 1)
              (setq code "" done t)
            (setq code (substring code 0 -1))
            (morse-layout--update-overlay ov code upcase-p)))
         ((eq ev ?\s)
          (setq done t))
         ((morse-layout--dit-key-p ev)
          (setq code (concat code "."))
          (morse-layout--update-overlay ov code upcase-p))
         ((morse-layout--dah-key-p ev)
          (setq code (concat code "-"))
          (morse-layout--update-overlay ov code upcase-p))
         (t
          (push ev unread-command-events)
          (setq done t)))))
    (unless (string-empty-p code)
      (cons code upcase-p))))

(defun morse-layout-input-method-function (key)
  "Emacs `input-method-function' for `english-morse' (2-key paddle)."
  (if (or buffer-read-only
          overriding-terminal-local-map
          overriding-local-map
          (morse-layout--evil-passthrough-p)
          (not (or (morse-layout--dit-key-p key)
                   (morse-layout--dah-key-p key))))
      (list key)
    (let ((ov (when morse-layout-show-overlay
                (make-overlay (point) (point)))))
      (unwind-protect
          (let ((result (morse-layout--collect-paddle key ov)))
            (when (overlayp ov)
              (delete-overlay ov)
              (setq ov nil))
            (when result
              (let ((decoded (morse-layout-decode (car result) (cdr result))))
                (if decoded
                    (string-to-list decoded)
                  (message "Morse: unknown sequence %s" (car result))
                  nil))))
        (when (overlayp ov)
          (delete-overlay ov))))))

(defun morse-layout-paddle-inactivate ()
  "Deactivate `english-morse' input method in the current buffer."
  (setq input-method-function nil))

;;; Mode 2: 1-Key Mouse Hold-Duration Input Method (`english-morse-mouse')

(defvar-local morse-layout--mouse-code ""
  "Current Morse code sequence being composed in mouse mode.")

(defvar-local morse-layout--mouse-press-time nil
  "Timestamp (`float-time') of the current mouse button press, or nil.")

(defvar-local morse-layout--mouse-last-commit-time nil
  "Timestamp (`float-time') of the last committed character in mouse mode.")

(defvar-local morse-layout--mouse-overlay nil
  "Active inline preedit overlay for mouse Morse composition.")

(defvar-local morse-layout--mouse-timer nil
  "Pending auto-commit timer for mouse Morse composition.")

(defun morse-layout--mouse-composing-p ()
  "Return non-nil when a mouse Morse sequence is currently being composed."
  (or (> (length morse-layout--mouse-code) 0)
      (not (null morse-layout--mouse-press-time))))

(defun morse-layout--mouse-cancel-timer ()
  "Cancel any pending mouse Morse commit timer in the current buffer."
  (when (timerp morse-layout--mouse-timer)
    (cancel-timer morse-layout--mouse-timer))
  (setq morse-layout--mouse-timer nil))

(defun morse-layout--mouse-clear-overlay ()
  "Delete the active mouse Morse overlay in the current buffer."
  (when (overlayp morse-layout--mouse-overlay)
    (delete-overlay morse-layout--mouse-overlay))
  (setq morse-layout--mouse-overlay nil))

(defun morse-layout--mouse-ensure-overlay ()
  "Return the active mouse Morse overlay at point, creating it if needed."
  (when morse-layout-show-overlay
    (if (and (overlayp morse-layout--mouse-overlay)
             (eq (overlay-buffer morse-layout--mouse-overlay) (current-buffer)))
        (move-overlay morse-layout--mouse-overlay (point) (point))
      (morse-layout--mouse-clear-overlay)
      (setq morse-layout--mouse-overlay (make-overlay (point) (point))))
    morse-layout--mouse-overlay))

(defun morse-layout--mouse-reset ()
  "Cancel timers, delete overlay, and clear mouse Morse composition state."
  (morse-layout--mouse-cancel-timer)
  (morse-layout--mouse-clear-overlay)
  (setq morse-layout--mouse-code ""
        morse-layout--mouse-press-time nil))

(defun morse-layout--mouse-commit (buffer)
  "Commit the pending mouse Morse sequence in BUFFER."
  (when (buffer-live-p buffer)
    (with-current-buffer buffer
      (let ((code morse-layout--mouse-code))
        (morse-layout--mouse-reset)
        (when (and (> (length code) 0) (not buffer-read-only))
          (let ((decoded (morse-layout-decode code)))
            (if decoded
                (progn
                  (insert decoded)
                  (setq morse-layout--mouse-last-commit-time (float-time)))
              (message "Morse: unknown sequence %s" code))))))))

(defun morse-layout-mouse-down (_event)
  "Handle mouse button press for 1-key Morse input."
  (interactive "e")
  (unless buffer-read-only
    (morse-layout--mouse-cancel-timer)
    (let ((now (float-time)))
      (when (and morse-layout-word-gap
                 (string-empty-p morse-layout--mouse-code)
                 morse-layout--mouse-last-commit-time
                 (>= (- now morse-layout--mouse-last-commit-time)
                     morse-layout-word-gap))
        (insert " ")
        (setq morse-layout--mouse-last-commit-time nil))
      (setq morse-layout--mouse-press-time now)
      (let ((ov (morse-layout--mouse-ensure-overlay)))
        (morse-layout--update-overlay ov morse-layout--mouse-code nil t)))))

(defun morse-layout-mouse-up (_event)
  "Handle mouse button release for 1-key Morse input."
  (interactive "e")
  (when (and morse-layout--mouse-press-time (not buffer-read-only))
    (let* ((duration (- (float-time) morse-layout--mouse-press-time))
           (symbol (if (< duration morse-layout-dah-threshold) "." "-")))
      (setq morse-layout--mouse-press-time nil
            morse-layout--mouse-code (concat morse-layout--mouse-code symbol))
      (let ((ov (morse-layout--mouse-ensure-overlay)))
        (morse-layout--update-overlay ov morse-layout--mouse-code nil nil))
      (morse-layout--mouse-cancel-timer)
      (setq morse-layout--mouse-timer
            (run-with-timer morse-layout-char-delay nil
                            #'morse-layout--mouse-commit (current-buffer))))))

(defun morse-layout-mouse-backspace ()
  "Delete the last dit/dah from the active mouse Morse composition."
  (interactive)
  (morse-layout--mouse-cancel-timer)
  (if (<= (length morse-layout--mouse-code) 1)
      (morse-layout--mouse-reset)
    (setq morse-layout--mouse-code (substring morse-layout--mouse-code 0 -1))
    (let ((ov (morse-layout--mouse-ensure-overlay)))
      (morse-layout--update-overlay ov morse-layout--mouse-code nil nil))
    (setq morse-layout--mouse-timer
          (run-with-timer morse-layout-char-delay nil
                          #'morse-layout--mouse-commit (current-buffer)))))

(defun morse-layout-mouse-cancel ()
  "Cancel the active mouse Morse composition without inserting."
  (interactive)
  (morse-layout--mouse-reset))

(defun morse-layout-mouse-commit-now ()
  "Immediately commit the active mouse Morse composition."
  (interactive)
  (morse-layout--mouse-commit (current-buffer)))

(define-minor-mode morse-layout-mouse-mode
  "Buffer-local minor mode enabling 1-key mouse hold-duration Morse input."
  :init-value nil
  :lighter nil
  :keymap morse-layout-mouse-mode-map
  (if morse-layout-mouse-mode
      (add-hook 'kill-buffer-hook #'morse-layout--mouse-reset nil t)
    (remove-hook 'kill-buffer-hook #'morse-layout--mouse-reset t)
    (morse-layout--mouse-reset)
    (setq morse-layout--mouse-last-commit-time nil)))

(defun morse-layout-mouse-inactivate ()
  "Deactivate `english-morse-mouse' input method in the current buffer."
  (morse-layout-mouse-mode -1))

;;; Unified Activator & Registration

;;;###autoload
(defun morse-layout-activate (input-method &rest _args)
  "Activate Morse code INPUT-METHOD (`english-morse' or `english-morse-mouse')."
  (cond
   ((equal input-method "english-morse-mouse")
    (setq-local input-method-function nil)
    (setq-local deactivate-current-input-method-function
                #'morse-layout-mouse-inactivate)
    (morse-layout-mouse-mode 1))
   (t
    (morse-layout-mouse-mode -1)
    (setq-local input-method-function #'morse-layout-input-method-function)
    (setq-local deactivate-current-input-method-function
                #'morse-layout-paddle-inactivate))))

(register-input-method
 "english-morse" "English" #'morse-layout-activate "MRS"
 "English Morse code input method (2-key paddle with overlay & timeout).")

(register-input-method
 "english-morse-mouse" "English" #'morse-layout-activate "MRSM"
 "English Morse code input method (1-key mouse button hold-duration with overlay).")

(provide 'morse-layout)
;;; morse-layout.el ends here
