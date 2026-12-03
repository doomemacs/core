;;; modules/doom/packages.el -*- lexical-binding: t; no-byte-compile: t; -*-

;; doom.el
(package! compat
  :recipe (:host github :repo "emacs-compat/compat")
  :pin "90880f81419577e1d3f68424d2a3adf31e6d663e")  ; 31.1.0.0
(unless (fboundp 'igc-info)
  (package! gcmh
    :pin "0089f9c3a6d4e9a310d0791cf6fa8f35642ecfd9"))

;; doom-packages.el
(package! straight
  :type 'core
  :recipe `(:host github
            :repo "radian-software/straight.el"
            :branch "develop"
            :local-repo "straight.el"
            :files ("straight*.el"))
  :pin "1a6b4b29815ffa95d3545f65d32e5b3820e4e563"
  :freeze t)

;; doom-ui.el
(package! nerd-icons :pin "760ea462e5edd431ec530e4d3a6abb7a4e05f95b")

;; doom-projects.el
(package! project :pin "ffb38d7798d86c7fa6623db0f64b461abb6572c2")

;; doom-keybinds.el
(package! which-key
  :recipe (:host github :repo "emacs-straight/which-key")
  :pin "ba9d887f1fdbb95b0cfb62e9ef42d6a62395567a"
  :built-in 'prefer)
