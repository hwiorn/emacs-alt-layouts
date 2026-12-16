# emacs-alt-layouts

A unified Emacs input-method package providing **13 alternative English Quail keyboard layouts** (Colemak, Colemak-DH, Halmak, Capewell-Dvorak, Keymacs, Minimak, Norman) and **2 pure-Elisp Morse code input methods** (`english-morse`, `english-morse-mouse`) with lazy registration and zero startup overhead.

## Included Layouts

| Library | Input Method Names | Indicator |
|---|---|---|
| `capewell-dvorak-layout.el` | `english-capewell-dvorak` | `CDV@` |
| `colemak-layout.el` | `english-colemak`, `english-colemak-prog`, `english-colemak-d-mod`, `english-colemak-h-mod`, `english-colemak-dh-mod` | `CLMK`, `CLMKP`, `CMK/D`, `CMK/H`, `CMK/DH` |
| `halmak-layout.el` | `english-halmak`, `english-halmak-prog` | `HLMK`, `HLMKP` |
| `keymacs-layout.el` | `english-keymacs` | `KMCS` |
| `minimak-layout.el` | `english-minimak-4key`, `english-minimak-8key`, `english-minimak-12key` | `MNMK/4`, `MNMK/8`, `MNMK/12` |
| `morse-layout.el` | `english-morse`, `english-morse-mouse` | `MRS`, `MRSM` |
| `norman-layout.el` | `english-norman` | `NRMN` |

## Morse Code Input Methods

Because GNU Emacs does not expose physical keyboard key-up (`key-release`) events to Emacs Lisp, `morse-layout.el` provides two pure-Elisp Morse input methods with a live inline preedit overlay (`[·- → a]`, inspired by `Emacs-Hangul-IM-Ext` Ahnmatae and `emacs-plover`):

### 1. `english-morse` (2-Key Paddle / Iambic)
- **Dit (`·`)**: `f` or `.` (uppercase `F` capitalizes the decoded letter)
- **Dah (`-`)**: `j` or `-` (uppercase `J` capitalizes the decoded letter)
- **Commit**: Automatically commits after `morse-layout-char-delay` (default `0.35s`), or immediately on `SPC`
- **Edit / Cancel**: `DEL` deletes the last dit/dah; `ESC` or `C-g` cancels composition
- Non-Morse keys pass through normally (and Evil `normal`/`visual`/`motion`/`operator` states are bypassed).

### 2. `english-morse-mouse` (1-Key Mouse Hold-Duration)
- Uses Emacs's native `down-mouse-N` and `mouse-N` / `drag-mouse-N` events (including `double-` and `triple-` events for rapid tapping) to measure real press-to-release duration.
- **Dit (`·`)**: Press duration `< morse-layout-dah-threshold` (default `0.18s`)
- **Dah (`-`)**: Press duration `>= morse-layout-dah-threshold`
- **Commit**: Automatically commits after `morse-layout-char-delay` (default `0.35s`), or immediately on `SPC` while composing (`DEL` deletes last symbol, `ESC` cancels).

### Morse Customization

```elisp
(setq morse-layout-dit-keys '(?f ?F ?.)      ; 2-key paddle dit keys
      morse-layout-dah-keys '(?j ?J ?-)      ; 2-key paddle dah keys
      morse-layout-char-delay 0.35           ; auto-commit delay (seconds)
      morse-layout-dah-threshold 0.18        ; mouse dit/dah split (seconds)
      morse-layout-mouse-button 1            ; 1=left, 2=middle, 3=right
      morse-layout-word-gap nil              ; set e.g. 1.0 for auto word space in mouse mode
      morse-layout-show-overlay t)           ; inline preedit overlay at point
```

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
