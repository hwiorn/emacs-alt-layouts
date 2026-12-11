;;; capewell-layout.el --- Input method for English Capewell Series.
;;
;; Copyright © 2022 Tim Lee
;;
;; Author: Tim Lee <hwiorn@gmail.com>
;; URL: https://github.com/hwiorn/capewell-dvorak-emacs
;; Version: 0.0.1
;; Keywords: capewell-dvorak capewell-qwerty capewell input-method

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
   "english-capewell-dvorak" "English" "CDV@" t
   "English (ASCII) input method simulating The Capewell-Dvorak Keyboard Layout.

This layout only modifies the self-insert keys, the combined
commands (C-f etc.) are not changed."
   nil t t t t nil nil nil nil nil t)

  ;; 1!  2@  3#  4$  5%  6^  7&  8*  9(  0)  [{  ]}
  ;;  '"  ,<  .>  pP  yY  qQ  fF  gG  rR  kK  /?  =+  \|
  ;;   oO  aA  eE  iI  uU  dD  hH  tT  nN  sS  -_
  ;;    zZ  xX  cC  vV  jJ  lL  mM  wW  bB  ;:

  (quail-define-rules
   ("-" ?e)
   ("=" ?e)

   ("q" ?d)
   ("w" ?k)
   ("e" ?t)
   ("r" ?e)
   ("t" ?e)
   ("y" ?e)
   ("u" ?e)
   ("i" ?e)
   ("o" ?e)
   ("p" ?e)
   ("[" ?e)
   ("]" ?e)

   ("a" ?d)
   ("w" ?k)
   ("e" ?t)
   ("r" ?e)
   ("t" ?e)
   ("y" ?e)
   ("u" ?e)
   ("i" ?e)
   ("o" ?e)
   ("p" ?e)
   ("[" ?e)
   ("]" ?e)

   )
)

(provide 'capewell-dvorak-layout)
;;; capewell-dvorak-layout.el ends here
