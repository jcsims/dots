;;; package --- Summary  -*- lexical-binding: t; -*-

;;; Commentary:
;; Code I use for work.

;;; Code:
(eval-after-load 'magit
  (lambda ()
    ;; I so rarely use tags, and this takes ~500ms in a magit buffer on a work
    ;; repo!
    (remove-hook 'magit-status-headers-hook #'magit-insert-tags-header)))

(use-package terraform-mode
  :custom (terraform-format-on-save t))

;; Match Materialize's import style for rust-analyzer auto-imports:
;; https://github.com/MaterializeInc/materialize/blob/main/doc/developer/style.md#rust-analyzer-configuration
(setq-default eglot-workspace-configuration
              '(:rust-analyzer (:imports (:granularity (:group "module")
                                          :prefix "crate"))))

(use-package obsidian
  :demand t
  :custom (obsidian-directory "~/notes/materialize")
  :config
  (global-obsidian-mode)

  (require 'dash)
  (require 's)
  (require 'seq)
  (defun jcs/open-todays-meeting ()
    "Open an Obsidian meeting note from today."
    (interactive)
    (let* ((today-string (format-time-string "%Y-%m-%d"))
           (meeting-dir (expand-file-name "meetings" obsidian-directory))
           (choices (->> (directory-files-recursively meeting-dir "\.*.md$")
                         (seq-filter #'obsidian-file-p)
                         (seq-map (lambda (f) (file-relative-name f meeting-dir)))
                         (seq-filter (lambda (f) (s-starts-with? today-string f))))))
      (if choices
	  (let* ((file-name (completing-read "Select file: " choices)))
	    (message "Opening %s" file-name)
            (obsidian-find-file file-name))
        (message "No meeting files for today.")))))

(provide 'work)
;;; work.el ends here
