;;; keymacs-layout.el --- Input method for English Keymacs.
;;
;; Copyright © 2022 Tim Lee
;;
;; Author: Tim Lee <hwiorn@gmail.com>
;; URL: https://github.com/hwiorn/keymacs-emacs
;; Version: 0.0.1
;; Keywords: keymacs input-method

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
   "english-keymacs" "English" "KMCS" t
   "English (ASCII) input method simulating The Keymacs Keyboard Layout.

This layout only modifies the self-insert keys, the combined
commands (C-f etc.) are not changed."
   nil t t t t nil nil nil nil nil t)

  ;; 1!  2@  3#  4$  5%  6^  7&  8*  9(  0)  -_  =+
  ;;  qQ  bB  pP  fF  gG  vV  wW  lL  yY  ;:  [{  ]}  \|
  ;;   rR  aA  eE  nN  sS  dD  oO  tT  iI  hH  '"
  ;;    zZ  ,<  uU  kK  jJ  mM  cC  xX  .>  /?

  (quail-define-rules
   ("w" ?b)
   ("e" ?p)
   ("r" ?f)
   ("t" ?g)
   ("y" ?v)
   ("u" ?w)
   ("i" ?l)
   ("o" ?y)
   ("p" ?\;)

   ("a" ?r)
   ("s" ?a)
   ("d" ?e)
   ("f" ?n)
   ("g" ?s)
   ("h" ?d)
   ("j" ?o)
   ("k" ?t)
   ("l" ?i)
   (";" ?h)

   ("x" ?,)
   ("c" ?u)
   ("v" ?k)
   ("b" ?j)
   ("n" ?m)
   ("m" ?c)
   ("," ?x)

   ("W" ?B)
   ("E" ?P)
   ("R" ?F)
   ("T" ?G)
   ("Y" ?V)
   ("U" ?W)
   ("I" ?L)
   ("O" ?Y)
   ("P" ?\:)

   ("A" ?R)
   ("S" ?A)
   ("D" ?E)
   ("F" ?N)
   ("G" ?S)
   ("H" ?D)
   ("J" ?O)
   ("K" ?T)
   ("L" ?I)
   (":" ?H)

   ("X" ?,)
   ("C" ?U)
   ("V" ?K)
   ("B" ?J)
   ("N" ?M)
   ("M" ?C)
   ("<" ?X)))

(provide 'keymacs-layout)
;;; keymacs-layout.el ends here
