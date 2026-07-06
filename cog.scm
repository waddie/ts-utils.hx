;;; cog.scm - Forge package manifest for ts-utils.hx
;;;
;;; A shared tree-sitter helper library for Steel plugins on Helix. Not a plugin
;;; itself: nothing to require from init.scm. Plugins depend on it in their own
;;; cog.scm:
;;;
;;;   (define dependencies
;;;     '((#:name "ts-utils.hx"
;;;        #:git-url "https://github.com/waddie/ts-utils.hx")))
;;;
;;; and require modules as e.g. (require "ts-utils.hx/nav.scm"). Forge copies
;;; this directory to ~/.steel/cogs/ts-utils.hx/.

(define package-name 'ts-utils.hx)
(define version "0.1.0")
(define dependencies '())
