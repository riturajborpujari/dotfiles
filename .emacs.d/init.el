;;; -*- lexical-binding: t; -*-
(require 'package)
(setq package-enable-at-startup nil)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/"))
(package-initialize)

(dolist (pkg '(multiple-cursors go-mode magit htmlize company))
  (unless (package-installed-p pkg)
    (package-refresh-contents t)
    (package-install pkg)))

;; Basic sanity binds binds
(global-set-key (kbd "C-h") #'delete-backward-char)
(global-set-key (kbd "C-M-h") #'backward-kill-word)
(define-key minibuffer-mode-map (kbd "C-p") #'previous-line-or-history-element)
(define-key minibuffer-mode-map (kbd "C-n") #'next-line-or-history-element)

;; Multiple Cursors binds
(global-set-key (kbd "C->") #'mc/mark-next-like-this)
(global-set-key (kbd "C-<") #'mc/mark-previous-like-this)
(global-set-key (kbd "C-c C-<") #'mc/mark-all-like-this)

;; Miscelleneous binds
(global-set-key (kbd "M-m") #'compile)
(global-set-key (kbd "M-n") #'recompile)
(global-set-key (kbd "M-/") #'company-complete)
(global-set-key (kbd "C-x a") #'describe-char)
(global-set-key (kbd "C-S-f") #'find-file-at-point)

;; Minor Modes and configs
(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)
(fringe-mode '(0 . 0))
(setq-default display-line-numbers-type 't)
(global-display-line-numbers-mode 't)
(column-number-mode)
(global-auto-revert-mode 1)
(global-company-mode t)
(setq-default company-idle-delay nil)
(setq-default fill-column 80)
(setq-default auto-fill-function 'do-auto-fill)
(setq whitespace-style '(face tabs tab-mark))
(global-whitespace-mode 0)
(setq-default auto-save-mode nil)
(setq-default indent-tabs-mode t)
(setq-default tab-width 4)
(setq c-basic-offset 4)

;; Sanity configs
(setopt use-short-answers t)
(setq split-width-threshold 40)
(setq exchange-point-and-mark-highlight-region nil)

;; Always use Iosevka
(set-face-attribute 'default nil
					:family "Iosevka"
					:height 190
					:weight 'extralight
					:width 'extra-condensed)
(set-face-attribute 'variable-pitch-text nil
                    :family "Iosevka"
                    :height 190
                    :weight 'extralight
                    :width 'extra-condensed)


(setq grep-command "grep -rn ")

(setq scroll-step 1)
(setq scroll-margin 0)
(setq doc-view-continuous 1)

;; Org Mode configs
(setq-default org-hide-emphasis-markers t)
(setq-default org-hide-leading-stars t)
(setq-default org-hide-macro-markers t)
(setq-default org-hide-block-startup t)
(setq-default org-hide-drawer-startup t)
(setq-default org-export-with-toc nil)
(setq-default org-export-with-section-numbers nil)
;;(add-hook 'org-mode-hook (lambda() (org-indent-mode)))

(defun open-in-zathura ()
  (interactive)
  (start-process "zathura" nil "zathura" (buffer-file-name)))
(add-to-list 'auto-mode-alist '("\\.pdf\\'" . (lambda ()
												(open-in-zathura)
												(kill-buffer))))
(add-to-list 'auto-mode-alist '("\\.ts\\'" . (lambda ()
											   (javascript-mode))))

(let ((backup-dir (expand-file-name "backups/" user-emacs-directory))
      (auto-dir   (expand-file-name "auto-save/" user-emacs-directory)))
  (make-directory backup-dir t)
  (make-directory auto-dir t)
  (setq backup-directory-alist `(("." . ,backup-dir))
        auto-save-file-name-transforms `((".*" ,auto-dir t))
        auto-save-list-file-prefix (concat auto-dir ".saves-")
        create-lockfiles nil))

(require 'newsticker)
(setq newsticker-url-list
      '(("riturajb.dev" "https://riturajb.dev/rss.xml")
		("archlinux" "https://archlinux.org/feeds/news")
		("HackerNews" "https://news.ycombinator.com/rss")
		("ElectroCredible" "https://electrocredible.com/feed")
		("lobste.rs" "https://lobste.rs/rss")
		("AndrewKelly" "https://andrewkelley.me/rss.xml")
		("JimNielsen" "https://blog.jim-nielsen.com/feed.xml")
		("RayMyers" "https://raymyers.org/rss.xml")
		("Daniel Stenberg" "https://daniel.haxx.se/blog/feed/")))

(add-to-list 'load-path "~/.emacs.d/lisp")
(require 'colors)
(require 'rxrj)
(require 'lsp)
(require 'simpc3-mode)
(my/set-theme 'dark)

(add-hook 'go-mode-hook (lambda ()
                          (setenv "GOPATH"
                                  (concat
                                   (getenv "HOME")
                                   "/.local/lib/go"))))
(font-lock-add-keywords 'c-mode
						'(("\\([A-Za-z_][A-Za-z0-9_]*\\)\\s-*(" 1 'font-lock-function-name-face))
						'append)
(put 'downcase-region 'disabled nil)
(put 'upcase-region 'disabled nil)
