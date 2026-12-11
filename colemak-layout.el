;;; colemak-layout.el --- Input method for English Colemak
;;
;; Copyright © 2022 Tim Lee
;;
;; Author: Tim Lee <hwiorn@gmail.com>
;; URL: https://github.com/hwiorn/colemak-emacs
;; Version: 0.0.1
;; Keywords: colemak input-method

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
   "english-colemak" "English" "CLMK" t
   "English (ASCII) input method simulating The Colemak Keyboard Layout.

This layout only modifies the self-insert keys, the combined
commands (C-f etc.) are not changed."
   nil t t t t nil nil nil nil nil t)

  ;; 1!  2@  3#  4$  5%  6^  7&  8*  9(  0)  -_  =+
  ;;  qQ  wW  fF  pP  gG  jJ  lL  uU  yY  ;:  [{  ]}  \|
  ;;   aA  rR  sS  tT  dD  hH  nN  eE  iI  oO  '"
  ;;    zZ  xX  cC  vV  bB  kK  mM  ,<  .>  /?

  (quail-define-rules
   ("e" ?f)
   ("r" ?p)
   ("t" ?g)
   ("y" ?j)
   ("u" ?l)
   ("i" ?u)
   ("o" ?y)
   ("p" ?\;)

   ("s" ?r)
   ("d" ?s)
   ("f" ?t)
   ("g" ?d)
   ("j" ?n)
   ("k" ?e)
   ("l" ?i)
   (";" ?o)

   ("n" ?k)

   ("E" ?F)
   ("R" ?P)
   ("T" ?G)
   ("Y" ?J)
   ("U" ?L)
   ("I" ?U)
   ("O" ?Y)
   ("P" ?\:)

   ("S" ?R)
   ("D" ?S)
   ("F" ?T)
   ("G" ?D)
   ("J" ?N)
   ("K" ?E)
   ("L" ?I)
   (":" ?O)

   ("N" ?K))

  (quail-define-package
   "english-colemak-prog" "English" "CLMKP" t
   "English (ASCII) input method simulating The Colemak Keyboard Layout,
programmer's variant.

This layout only modifies the self-insert keys, the combined
commands (C-f etc.) are not changed."
   nil t t t t nil nil nil nil nil t)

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

   ("e" ?f)
   ("r" ?p)
   ("t" ?g)
   ("y" ?j)
   ("u" ?l)
   ("i" ?u)
   ("o" ?y)
   ("p" ?\;)

   ("s" ?r)
   ("d" ?s)
   ("f" ?t)
   ("g" ?d)
   ("j" ?n)
   ("k" ?e)
   ("l" ?i)
   (";" ?o)

   ("n" ?k)

   ("E" ?F)
   ("R" ?P)
   ("T" ?G)
   ("Y" ?J)
   ("U" ?L)
   ("I" ?U)
   ("O" ?Y)
   ("P" ?\:)

   ("S" ?R)
   ("D" ?S)
   ("F" ?T)
   ("G" ?D)
   ("J" ?N)
   ("K" ?E)
   ("L" ?I)
   (":" ?O)

   ("N" ?K))


  (quail-define-package
   "english-colemak-d-mod" "English" "CMK/D" t
   "English (ASCII) input method simulating The Colemak Mod D(Left hand only) Keyboard Layout.

This layout only modifies the self-insert keys, the combined
commands (C-f etc.) are not changed."
   nil t t t t nil nil nil nil nil t)

  ;; 1!  2@  3#  4$  5%  6^  7&  8*  9(  0)  -_  =+
  ;;  qQ  wW  fF  pP  bB  jJ  lL  uU  yY  ;:  [{  ]}  \|
  ;;   aA  rR  sS  tT  gG  hH  nN  eE  iI  oO  '"
  ;;    zZ  xX  cC  dD vV  kK  mM  ,<  .>  /?

  (quail-define-rules
   ("e" ?f)
   ("r" ?p)
   ("t" ?b)
   ("y" ?j)
   ("u" ?l)
   ("i" ?u)
   ("o" ?y)
   ("p" ?\;)

   ("s" ?r)
   ("d" ?s)
   ("f" ?t)
   ("j" ?n)
   ("k" ?e)
   ("l" ?i)
   (";" ?o)

   ("v" ?d)
   ("b" ?v)
   ("n" ?k)

   ("E" ?F)
   ("R" ?P)
   ("T" ?B)
   ("Y" ?J)
   ("U" ?L)
   ("I" ?U)
   ("O" ?Y)
   ("P" ?\:)

   ("S" ?R)
   ("D" ?S)
   ("F" ?T)
   ("J" ?N)
   ("K" ?E)
   ("L" ?I)
   (":" ?O)

   ("V" ?D)
   ("B" ?V)
   ("N" ?K))

  (quail-define-package
   "english-colemak-h-mod" "English" "CMK/H" t
   "English (ASCII) input method simulating The Colemak Mod H(Right hand only) Keyboard Layout.

This layout only modifies the self-insert keys, the combined
commands (C-f etc.) are not changed."
   nil t t t t nil nil nil nil nil t)

  ;; 1!  2@  3#  4$  5%  6^  7&  8*  9(  0)  -_  =+
  ;;  qQ  wW  fF  pP  gG  jJ  lL  uU  yY  ;:  [{  ]}  \|
  ;;   aA  rR  sS  tT  dD  mM  nN  eE  iI  oO  '"
  ;;    zZ  xX  cC  vV  bB  kK  hH  ,<  .>  /?

  (quail-define-rules
   ("e" ?f)
   ("r" ?p)
   ("t" ?g)
   ("y" ?j)
   ("u" ?l)
   ("i" ?u)
   ("o" ?y)
   ("p" ?\;)

   ("s" ?r)
   ("d" ?s)
   ("f" ?t)
   ("g" ?d)
   ("h" ?m)
   ("j" ?n)
   ("k" ?e)
   ("l" ?i)
   (";" ?o)

   ("n" ?k)
   ("m" ?h)

   ("E" ?F)
   ("R" ?P)
   ("T" ?G)
   ("Y" ?J)
   ("U" ?L)
   ("I" ?U)
   ("O" ?Y)
   ("P" ?\:)

   ("S" ?R)
   ("D" ?S)
   ("F" ?T)
   ("G" ?D)
   ("H" ?M)
   ("J" ?N)
   ("K" ?E)
   ("L" ?I)
   (":" ?O)

   ("N" ?K)
   ("M" ?H))



  (quail-define-package
   "english-colemak-dh-mod" "English" "CMK/DH" t
   "English (ASCII) input method simulating The Colemak Mod DH Keyboard Layout.

This layout only modifies the self-insert keys, the combined
commands (C-f etc.) are not changed."
   nil t t t t nil nil nil nil nil t)

  ;; 1!  2@  3#  4$  5%  6^  7&  8*  9(  0)  -_  =+
  ;;  qQ  wW  fF  pP  bB  jJ  lL  uU  yY  ;:  [{  ]}  \|
  ;;   aA  rR  sS  tT  gG  mM  nN  eE  iI  oO  '"
  ;;    zZ  xX  cC  dD vV  kK  hH  ,<  .>  /?

  (quail-define-rules
   ("e" ?f)
   ("r" ?p)
   ("t" ?b)
   ("y" ?j)
   ("u" ?l)
   ("i" ?u)
   ("o" ?y)
   ("p" ?\;)

   ("s" ?r)
   ("d" ?s)
   ("f" ?t)
   ("h" ?m)
   ("j" ?n)
   ("k" ?e)
   ("l" ?i)
   (";" ?o)

   ("v" ?d)
   ("b" ?v)
   ("n" ?k)
   ("m" ?h)

   ("E" ?F)
   ("R" ?P)
   ("T" ?B)
   ("Y" ?J)
   ("U" ?L)
   ("I" ?U)
   ("O" ?Y)
   ("P" ?\:)

   ("S" ?R)
   ("D" ?S)
   ("F" ?T)
   ("H" ?M)
   ("J" ?N)
   ("K" ?E)
   ("L" ?I)
   (":" ?O)

   ("V" ?D)
   ("B" ?V)
   ("N" ?K)
   ("M" ?H))
  )

(provide 'colemak-layout)
;;; colemak-layout.el ends here
