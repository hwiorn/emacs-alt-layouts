;;; minimak-layout.el --- Input method for English Minimak.
;;
;; Copyright © 2022 Tim Lee
;;
;; Author: Tim Lee <hwiorn@gmail.com>
;; URL: https://github.com/hwiorn/minimak-emacs
;; Version: 0.0.1
;; Keywords: minimak input-method

;; This file is not part of GNU Emacs.

;; This program is free software; you can redistribute it and/or
;; modify it under the terms of the GNU General Public License
;; as published by the Free Software Foundation; either version 3 of the License, or (at your option) any later version.
;;
;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.
;;
;; You should have received a copy of the GNU General Public License
;; along with GNU Emacs; see the file COPYING.  If not, write to the
;; Free Software Foundation, Inc., 51 Franklin Street, Fifth Floor,
;; Boston, MA 02110-1301, USA.

;;; Code:
;;;###(autoload
(progn
  (require 'quail)

  (quail-define-package
   "english-minimak-4key" "English" "MNMK/4" t
   "English (ASCII) input method simulating The Minimak Keyboard 4-key Layout.

This layout only modifies the self-insert keys, the combined
commands (C-f etc.) are not changed."
   nil t t t t nil nil nil nil nil t)

  ;; 1!  2@  3#  4$  5%  6^  7&  8*  9(  0)  -_  =+
  ;;  qQ  wW  dD  rR  kK  yY  uU  iI  oO  pP  [{  ]}  \|
  ;;   aA  sS  tT  fF  gG  hH  jJ  eE  lL  ;:  '"
  ;;    zZ  xX  cC  vV  bB  nN  mM  ,<  .>  /?

  (quail-define-rules
   ("e" ?d)
   ("t" ?k)
   ("d" ?t)
   ("k" ?e)

   ("E" ?D)
   ("T" ?K)
   ("D" ?T)
   ("K" ?E))

  (quail-define-package
   "english-minimak-8key" "English" "MNMK/8" t
   "English (ASCII) input method simulating The Minimak Keyboard 8-key Layout.

This layout only modifies the self-insert keys, the combined
commands (C-f etc.) are not changed."
   nil t t t t nil nil nil nil nil t)

  ;; 1!  2@  3#  4$  5%  6^  7&  8*  9(  0)  -_  =+
  ;;  qQ  wW  dD  rR  kK  yY  uU  iI  oO  lL  [{  ]}  \|
  ;;   aA  sS  tT  fF  gG  hH  nN  eE  oO  ;:  '"
  ;;    zZ  xX  cC  vV  bB  jJ  mM  ,<  .>  /?

  (quail-define-rules
   ("e" ?d)
   ("t" ?k)
   ("o" ?l)
   ("d" ?t)
   ("j" ?n)
   ("k" ?e)
   ("l" ?o)
   ("n" ?j)

   ("E" ?D)
   ("T" ?K)
   ("O" ?L)
   ("D" ?T)
   ("J" ?N)
   ("K" ?E)
   ("L" ?O)
   ("N" ?J))

  (quail-define-package
   "english-minimak-12key" "English" "MNMK/12" t
   "English (ASCII) input method simulating The Minimak Keyboard 8-key Layout.

This layout only modifies the self-insert keys, the combined
commands (C-f etc.) are not changed."
   nil t t t t nil nil nil nil nil t)

  ;; 1!  2@  3#  4$  5%  6^  7&  8*  9(  0)  -_  =+
  ;;  qQ  wW  dD  fF  kK  yY  uU  iI  oO  lL  ;:  ]}  \|
  ;;   aA  sS  tT  rR  gG  hH  nN  eE  oO  pP  '"
  ;;    zZ  xX  cC  vV  bB  jJ  mM  ,<  .>  /?

  (quail-define-rules
   ("e" ?d)
   ("r" ?f)
   ("t" ?k)
   ("o" ?l)
   ("p" ?\;)
   ("d" ?t)
   ("f" ?r)
   ("j" ?n)
   ("k" ?e)
   ("l" ?o)
   (";" ?p)
   ("n" ?j)

   ("E" ?D)
   ("R" ?F)
   ("T" ?K)
   ("O" ?L)
   ("P" ?:)
   ("D" ?T)
   ("F" ?R)
   ("J" ?N)
   ("K" ?E)
   ("L" ?O)
   (":" ?P)
   ("N" ?J))
)

(provide 'minimak-layout)
;;; minimak-layout.el ends here
