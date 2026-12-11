# emacs-alt-layouts

A unified Emacs Quail package providing **13 alternative English keyboard layouts** (Colemak, Colemak-DH, Halmak, Capewell-Dvorak, Keymacs, Minimak, Norman) with lazy registration and zero startup overhead.

## Included Layouts

| Library | Input Method Names | Indicator |
|---|---|---|
| `capewell-dvorak-layout.el` | `english-capewell-dvorak` | `CDV@` |
| `colemak-layout.el` | `english-colemak`, `english-colemak-prog`, `english-colemak-d-mod`, `english-colemak-h-mod`, `english-colemak-dh-mod` | `CLMK`, `CLMKP`, `CMK/D`, `CMK/H`, `CMK/DH` |
| `halmak-layout.el` | `english-halmak`, `english-halmak-prog` | `HLMK`, `HLMKP` |
| `keymacs-layout.el` | `english-keymacs` | `KMCS` |
| `minimak-layout.el` | `english-minimak-4key`, `english-minimak-8key`, `english-minimak-12key` | `MNMK/4`, `MNMK/8`, `MNMK/12` |
| `norman-layout.el` | `english-norman` | `NRMN` |

## Installation

### Elpaca + `use-package`

```elisp
(use-package alt-layouts
  :ensure (:host github :repo "hwiorn/emacs-alt-layouts" :files ("*.el"))
  :defer t
  :init
  (with-eval-after-load 'elpaca
    (add-hook 'elpaca-after-init-hook (lambda () (require 'alt-layouts nil t)))))
```

### Pairing with [`emacs-rofime`](https://github.com/hwiorn/emacs-rofime)

```elisp
(use-package rofime
  :ensure (:host github :repo "hwiorn/emacs-rofime" :files ("rofime.el"))
  :hook (elpaca-after-init . rofime-mode)
  :custom
  (rofime-favorite-input-methods
   '(((vtermrs-mode vterm-mode eat-mode eshell-mode term-mode shell-mode)
      nil "korean-hangul")
     (t "english-colemak-dh-mod" "korean-hangul"))))
```

## Author

Tim Lee (`hwiorn@gmail.com`)

## License

GPL-3.0-or-later (see [LICENSE.md](LICENSE.md))
