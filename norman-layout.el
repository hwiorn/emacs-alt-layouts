;;; norman-layout.el --- Input method for English Norman
;;
;; Copyright © 2022 Tim Lee
;;
;; Author: Tim Lee <hwiorn@gmail.com>
;; URL: https://github.com/hwiorn/norman-emacs
;; Version: 0.0.1
;; Keywords: norman input-method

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
;;;###autoload
(progn
  (require 'quail)

  (quail-define-package
   "english-norman" "English" "NRMN" t
   "English (ASCII) input method simulating The Norman Keyboard Layout.

This layout only modifies the self-insert keys, the combined
commands (C-f etc.) are not changed."
   nil t t t t nil nil nil nil nil t)

  ;; 1!  2@  3#  4$  5%  6^  7&  8*  9(  0)  -_  =+
  ;;  qQ  wW  dD  fF  kK  jJ  uU  rR  lL  ;:  [{  ]}  \|
  ;;   aA  sS  eE  tT  gG  yY  nN  iI  oO  hH  '"
  ;;    zZ  xX  cC  vV  bB  pP  mM  ,<  .>  /?

  (quail-define-rules
   ("e" ?d)
   ("r" ?f)
   ("t" ?k)
   ("t" ?j)
   ("y" ?d)
   ("i" ?r)
   ("o" ?l)
   ("p" ?\;)

   ("d" ?e)
   ("f" ?t)
   ("h" ?y)
   ("j" ?n)
   ("k" ?i)
   ("l" ?o)
   (";" ?h)

   ("n" ?p)

   ("E" ?D)
   ("R" ?F)
   ("T" ?K)
   ("T" ?J)
   ("Y" ?D)
   ("I" ?R)
   ("O" ?L)
   ("P" ?:)

   ("D" ?E)
   ("F" ?T)
   ("H" ?Y)
   ("J" ?N)
   ("K" ?I)
   ("L" ?O)
   (":" ?H)

   ("N" ?P)))

(provide 'norman-layout)
;;; norman-layout.el ends here
