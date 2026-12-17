;;; "Compiled" snippets and support files for `emacs-lisp-mode'  -*- lexical-binding:t -*-
;;; Snippet definitions:
;;;
(yas-define-snippets 'emacs-lisp-mode
                     '(("conda-path-dir-local_"
                        ";; Put it into .dir-locals.el file in your python-project directory.\n(\n (python-mode . ((eval . (conda-env-activate-path (concat (projectile-project-root) \"${1:src/env/}\")))))\n )\n"
                        "conda-path-dir-local" nil nil nil
                        "/home/vadim/.config/emacs-vanilla/snippets/emacs-lisp-mode/conda-path.org"
                        nil nil)))


;;; Do not edit! File generated at Thu Dec 17 10:18:45 2026
