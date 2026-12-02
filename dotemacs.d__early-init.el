;;; early-init.el --- Pre-init tuning -*- lexical-binding: t; -*-

(setq gc-cons-threshold (* 128 1024 1024)
      gc-cons-percentage 0.6)
(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold (* 32 1024 1024)
                  gc-cons-percentage 0.1)))

(push '(tool-bar-lines . 0)   default-frame-alist)
(push '(menu-bar-lines . 0)   default-frame-alist)
(push '(vertical-scroll-bars) default-frame-alist)

(setq inhibit-startup-screen t
      inhibit-startup-message t
      initial-scratch-message nil
      frame-inhibit-implied-resize t
      frame-resize-pixelwise t
      ring-bell-function 'ignore
      package-enable-at-startup nil)

(when (featurep 'native-compile)
  (setq native-comp-async-report-warnings-errors 'silent
        native-comp-jit-compilation t))

(provide 'early-init)
;;; early-init.el ends here
