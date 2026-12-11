;;; halmak-layout.el --- Input method for English Halmak
;;
;; Copyright © 2022 Tim Lee
;;
;; Author: Tim Lee <hwiorn@gmail.com>
;; URL: https://github.com/hwiorn/halmak-emacs
;; Version: 0.0.1
;; Keywords: halmak input-method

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
   "english-halmak" "English" "HLMK" t
   "English (ASCII) input method simulating The Halmak Keyboard Layout.

This layout only modifies the self-insert keys, the combined
commands (C-f etc.) are not changed."
   nil t t t t nil nil nil nil nil t)

  ;; 1!  2@  3#  4$  5%  6^  7&  8*  9(  0)  -_  =+
  ;;  wW  lL  rR  bB  zZ  ;:  qQ  uU  dD  jJ  [{  ]}  \|
  ;;   sS  hH  nN  tT  ,<  .>  aA  eE  oO  iI  '"
  ;;    fF  mM  vV  cC  /?  gG  pP  xX  kK  yY

  (quail-define-rules
   ("q" ?w)
   ("w" ?l)
   ("e" ?r)
   ("r" ?b)
   ("t" ?z)
   ("y" ?\;)
   ("u" ?q)
   ("i" ?u)
   ("o" ?d)
   ("p" ?j)

   ("a" ?s)
   ("s" ?h)
   ("d" ?n)
   ("f" ?t)
   ("g" ?,)
   ("h" ?.)
   ("j" ?a)
   ("k" ?e)
   ("l" ?o)
   (";" ?i)

   ("z" ?f)
   ("x" ?m)
   ("c" ?v)
   ("v" ?c)
   ("b" ?/)
   ("n" ?g)
   ("m" ?p)
   ("," ?x)
   ("." ?k)
   ("/" ?y)

   ("Q" ?W)
   ("W" ?L)
   ("E" ?R)
   ("R" ?B)
   ("T" ?Z)
   ("Y" ?\:)
   ("U" ?Q)
   ("I" ?U)
   ("O" ?D)
   ("P" ?J)

   ("A" ?S)
   ("S" ?H)
   ("D" ?N)
   ("F" ?T)
   ("G" ?<)
   ("H" ?>)
   ("J" ?A)
   ("K" ?E)
   ("L" ?O)
   (":" ?I)

   ("Z" ?F)
   ("X" ?M)
   ("C" ?V)
   ("V" ?C)
   ("B" ?/)
   ("N" ?G)
   ("M" ?P)
   ("<" ?X)
   (">" ?K)
   ("?" ?Y))

  (quail-define-package
   "english-halmak-prog" "English" "HLMKP" t
   "English (ASCII) input method simulating The Halmak Keyboard Layout,
programmer's variant.

This layout only modifies the self-insert keys, the combined
commands (C-f etc.) are not changed."
   nil t t t t nil nil nil nil nil t)

  ;; 1!  2@  3#  4$  5%  6^  7&  8*  9(  0)  -_  =+
  ;;  wW  lL  rR  bB  zZ  ;:  qQ  uU  dD  jJ  [{  ]}  \|
  ;;   sS  hH  nN  tT  ,<  .>  aA  eE  oO  iI  '"
  ;;    fF  mM  vV  cC  /?  gG  pP  xX  kK  yY
  ;;
  (quail-define-rules
   ("!" ?1)
   ("@" ?2)
   ("#" ?3)
   ("$" ?4)
   ("%" ?5)
   ("^" ?6)
   ("&" ?7)
   ("*" ?8)
   ("(" ?9)
   (")" ?0)
   ("1" ?!)
   ("2" ?@)
   ("3" ?#)
   ("4" ?$)
   ("5" ?%)
   ("6" ?^)
   ("7" ?&)
   ("8" ?*)
   ("9" ?\()
   ("0" ?\))

   ("q" ?w)
   ("w" ?l)
   ("e" ?r)
   ("r" ?b)
   ("t" ?z)
   ("y" ?\;)
   ("u" ?q)
   ("i" ?u)
   ("o" ?d)
   ("p" ?j)

   ("a" ?s)
   ("s" ?h)
   ("d" ?n)
   ("f" ?t)
   ("g" ?,)
   ("h" ?.)
   ("j" ?a)
   ("k" ?e)
   ("l" ?o)
   (";" ?i)

   ("z" ?f)
   ("x" ?m)
   ("c" ?v)
   ("v" ?c)
   ("b" ?/)
   ("n" ?g)
   ("m" ?p)
   ("," ?x)
   ("." ?k)
   ("/" ?y)

   ("Q" ?W)
   ("W" ?L)
   ("E" ?R)
   ("R" ?B)
   ("T" ?Z)
   ("Y" ?\:)
   ("U" ?Q)
   ("I" ?U)
   ("O" ?D)
   ("P" ?J)

   ("A" ?S)
   ("S" ?H)
   ("D" ?N)
   ("F" ?T)
   ("G" ?<)
   ("H" ?>)
   ("J" ?A)
   ("K" ?E)
   ("L" ?O)
   (":" ?I)

   ("Z" ?F)
   ("X" ?M)
   ("C" ?V)
   ("V" ?C)
   ("B" ?/)
   ("N" ?G)
   ("M" ?P)
   ("<" ?X)
   (">" ?K)
   ("?" ?Y)))

(provide 'halmak-layout)
;;; halmak-layout.el ends here
