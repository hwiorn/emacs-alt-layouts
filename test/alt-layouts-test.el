;;; alt-layouts-test.el --- ERT tests for emacs-alt-layouts -*- lexical-binding: t; -*-

;; Copyright (C) 2026 Tim Lee <hwiorn@gmail.com>
;; Author: Tim Lee <hwiorn@gmail.com>

(require 'ert)
(require 'alt-layouts)

(ert-deftest alt-layouts-test-all-13-registered ()
  (should (= (length (alt-layouts-list)) 13))
  (dolist (name (alt-layouts-list))
    (should (assoc name input-method-alist))))

(ert-deftest alt-layouts-test-all-6-libraries-load ()
  (alt-layouts-load-all)
  (dolist (feat '(capewell-dvorak-layout
                  colemak-layout
                  halmak-layout
                  keymacs-layout
                  minimak-layout
                  norman-layout))
    (should (featurep feat))))

(ert-deftest alt-layouts-test-activate-colemak-and-halmak ()
  (with-temp-buffer
    (set-input-method "english-colemak-dh-mod")
    (should (equal current-input-method "english-colemak-dh-mod"))
    (set-input-method "english-halmak")
    (should (equal current-input-method "english-halmak"))
    (deactivate-input-method)
    (should (null current-input-method))))

(provide 'alt-layouts-test)
;;; alt-layouts-test.el ends here
