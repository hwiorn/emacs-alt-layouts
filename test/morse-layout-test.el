;;; morse-layout-test.el --- ERT tests for morse-layout -*- lexical-binding: t; -*-

;; Copyright (C) 2026 Tim Lee <hwiorn@gmail.com>
;; Author: Tim Lee <hwiorn@gmail.com>

(require 'ert)
(require 'cl-lib)
(require 'alt-layouts)
(require 'morse-layout)

(ert-deftest morse-layout-test-decode-table ()
  (should (equal (morse-layout-decode ".-") "a"))
  (should (equal (morse-layout-decode "-...") "b"))
  (should (equal (morse-layout-decode "...") "s"))
  (should (equal (morse-layout-decode "---") "o"))
  (should (equal (morse-layout-decode ".----") "1"))
  (should (equal (morse-layout-decode "-----") "0"))
  (should (equal (morse-layout-decode ".-.-.-") "."))
  (should (equal (morse-layout-decode "..--..") "?"))
  (should (equal (morse-layout-decode ".-" t) "A"))
  (should (null (morse-layout-decode "........"))))

(ert-deftest morse-layout-test-overlay-lifecycle ()
  (with-temp-buffer
    (let ((ov (make-overlay (point) (point))))
      (morse-layout--update-overlay ov ".-" nil)
      (let ((str (overlay-get ov 'after-string)))
        (should (stringp str))
        (should (string-match-p "a" str)))
      (morse-layout--update-overlay ov "........" nil)
      (should (string-match-p "\\?" (overlay-get ov 'after-string)))
      (delete-overlay ov)
      (should (null (overlays-in (point-min) (point-max)))))))

(ert-deftest morse-layout-test-paddle-2key-timeout-commit ()
  (with-temp-buffer
    (set-input-method "english-morse")
    (let ((queued (list ?j))
          (seen-overlays nil))
      (cl-letf (((symbol-function 'sit-for)
                 (lambda (_sec &rest _)
                   (null queued)))
                ((symbol-function 'read-event)
                 (lambda (&rest _)
                   (pop queued)))
                ((symbol-function 'morse-layout--update-overlay)
                 (let ((orig (symbol-function 'morse-layout--update-overlay)))
                   (lambda (ov code upcase-p &optional pressing)
                     (funcall orig ov code upcase-p pressing)
                     (push (overlay-get ov 'after-string) seen-overlays)))))
        (let ((result (morse-layout-input-method-function ?f)))
          (should (equal result (list ?a)))
          (should (= (length seen-overlays) 2))
          (should (string-match-p "a" (car seen-overlays)))
          (should (null (overlays-in (point-min) (point-max)))))))
    (deactivate-input-method)))

(ert-deftest morse-layout-test-paddle-2key-space-backspace-cancel-and-upcase ()
  (with-temp-buffer
    (set-input-method "english-morse")
    ;; Space commits immediately: f f f SPC -> ?s
    (let ((queued (list ?f ?f ?\s)))
      (cl-letf (((symbol-function 'sit-for) (lambda (_sec &rest _) (null queued)))
                ((symbol-function 'read-event) (lambda (&rest _) (pop queued))))
        (should (equal (morse-layout-input-method-function ?f) (list ?s)))))
    ;; Backspace deletes last symbol: f j DEL -> ?e
    (let ((queued (list ?j ?\d)))
      (cl-letf (((symbol-function 'sit-for) (lambda (_sec &rest _) (null queued)))
                ((symbol-function 'read-event) (lambda (&rest _) (pop queued))))
        (should (equal (morse-layout-input-method-function ?f) (list ?e)))))
    ;; Escape cancels composition: f j ESC -> nil
    (let ((queued (list ?j ?\e)))
      (cl-letf (((symbol-function 'sit-for) (lambda (_sec &rest _) (null queued)))
                ((symbol-function 'read-event) (lambda (&rest _) (pop queued))))
        (should (null (morse-layout-input-method-function ?f)))
        (should (null (overlays-in (point-min) (point-max))))))
    ;; Uppercase dit/dah capitalizes output: F j -> ?A
    (let ((queued (list ?j)))
      (cl-letf (((symbol-function 'sit-for) (lambda (_sec &rest _) (null queued)))
                ((symbol-function 'read-event) (lambda (&rest _) (pop queued))))
        (should (equal (morse-layout-input-method-function ?F) (list ?A)))))
    ;; Non-morse key during composition commits and re-queues key
    (let ((queued (list ?x))
          (unread-command-events nil))
      (cl-letf (((symbol-function 'sit-for) (lambda (_sec &rest _) (null queued)))
                ((symbol-function 'read-event) (lambda (&rest _) (pop queued))))
        (should (equal (morse-layout-input-method-function ?f) (list ?e)))
        (should (equal unread-command-events (list ?x)))))
    ;; Non-morse key outside composition passes through
    (should (equal (morse-layout-input-method-function ?x) (list ?x)))
    (deactivate-input-method)))

(ert-deftest morse-layout-test-mouse-1key-hold-duration ()
  (with-temp-buffer
    (set-input-method "english-morse-mouse")
    (should (bound-and-true-p morse-layout-mouse-mode))
    ;; Verify single, double, triple down/up/drag events are bound
    (dolist (ev '([down-mouse-1] [mouse-1] [drag-mouse-1]
                  [double-down-mouse-1] [double-mouse-1] [double-drag-mouse-1]
                  [triple-down-mouse-1] [triple-mouse-1] [triple-drag-mouse-1]))
      (should (lookup-key morse-layout-mouse-mode-map ev)))
    ;; Simulate short press (0.05s -> dit) then long press (0.30s -> dah) => "a"
    (let ((now 100.0))
      (cl-letf (((symbol-function 'float-time) (lambda (&rest _) now)))
        (morse-layout-mouse-down nil)
        (should (= (length (overlays-in (point-min) (point-max))) 1))
        (setq now 100.05)
        (morse-layout-mouse-up nil)
        (should (equal morse-layout--mouse-code "."))
        (setq now 100.15)
        (morse-layout-mouse-down nil)
        (setq now 100.45)
        (morse-layout-mouse-up nil)
        (should (equal morse-layout--mouse-code ".-"))
        ;; Overlay should show live preview before commit
        (let ((ov (car (overlays-in (point-min) (point-max)))))
          (should ov)
          (should (string-match-p "a" (overlay-get ov 'after-string))))
        ;; Commit buffer
        (morse-layout--mouse-commit (current-buffer))
        (should (equal (buffer-string) "a"))
        (should (null (overlays-in (point-min) (point-max))))))
    (deactivate-input-method)
    (should-not (bound-and-true-p morse-layout-mouse-mode))))

(ert-deftest morse-layout-test-mouse-backspace-and-cancel ()
  (with-temp-buffer
    (set-input-method "english-morse-mouse")
    (let ((now 200.0))
      (cl-letf (((symbol-function 'float-time) (lambda (&rest _) now)))
        (morse-layout-mouse-down nil)
        (setq now 200.05)
        (morse-layout-mouse-up nil)
        (setq now 200.15)
        (morse-layout-mouse-down nil)
        (setq now 200.45)
        (morse-layout-mouse-up nil)
        (should (equal morse-layout--mouse-code ".-"))
        (morse-layout-mouse-backspace)
        (should (equal morse-layout--mouse-code "."))
        (morse-layout-mouse-cancel)
        (should (equal morse-layout--mouse-code ""))
        (should (null (overlays-in (point-min) (point-max))))))
    (deactivate-input-method)))

(provide 'morse-layout-test)
;;; morse-layout-test.el ends here
