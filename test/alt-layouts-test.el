;;; alt-layouts-test.el --- ERT tests for emacs-alt-layouts -*- lexical-binding: t; -*-

;; Copyright (C) 2026 Tim Lee <hwiorn@gmail.com>
;; Author: Tim Lee <hwiorn@gmail.com>

(require 'ert)
(require 'alt-layouts)

(ert-deftest alt-layouts-test-all-registered ()
  (should (= (length (alt-layouts-list)) 15))
  (dolist (name (alt-layouts-list))
    (should (assoc name input-method-alist))))

(ert-deftest alt-layouts-test-all-libraries-load ()
  (alt-layouts-load-all)
  (dolist (feat '(capewell-dvorak-layout
                  colemak-layout
                  halmak-layout
                  keymacs-layout
                  minimak-layout
                  morse-layout
                  norman-layout))
    (should (featurep feat))))

(ert-deftest alt-layouts-test-activate-colemak-halmak-and-morse ()
  (with-temp-buffer
    (set-input-method "english-colemak-dh-mod")
    (should (equal current-input-method "english-colemak-dh-mod"))
    (set-input-method "english-halmak")
    (should (equal current-input-method "english-halmak"))
    (set-input-method "english-morse")
    (should (equal current-input-method "english-morse"))
    (set-input-method "english-morse-mouse")
    (should (equal current-input-method "english-morse-mouse"))
    (deactivate-input-method)
    (should (null current-input-method))))

(provide 'alt-layouts-test)
;;; alt-layouts-test.el ends here
