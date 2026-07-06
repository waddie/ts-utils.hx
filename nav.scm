;; nav.scm — generic structural navigation over the tree-sitter tree.
;;
;; Sibling navigation with no language assumptions. The `/climb` variants walk
;; up to the parent when there is no sibling at the current level, matching
;; Helix's built-in select_next_sibling / select_prev_sibling.

(require "ts.scm") ; tsnode-parent, tsnode-named-children (re-exported by ts.scm)

(provide named-siblings
  node-index
  next-named-sibling
  prev-named-sibling
  next-named-sibling/climb
  prev-named-sibling/climb)

;;@doc
;; The named children of `node`'s parent (i.e. `node`'s sibling cohort), or '()
;; if it has no parent.
(define (named-siblings node)
  (let ([parent (tsnode-parent node)])
    (if parent (tsnode-named-children parent) '())))

;;@doc
;; Zero-based index of `node` within `siblings` (compared by `equal?`), or #f.
(define (node-index node siblings)
  (let loop ([i 0] [xs siblings])
    (cond
      [(null? xs) #f]
      [(equal? node (car xs)) i]
      [else (loop (+ i 1) (cdr xs))])))

;;@doc
;; The next named sibling of `node`, or #f.
(define (next-named-sibling node)
  (let* ([siblings (named-siblings node)]
         [idx (node-index node siblings)])
    (if (and idx (< (+ idx 1) (length siblings)))
      (list-ref siblings (+ idx 1))
      #f)))

;;@doc
;; The previous named sibling of `node`, or #f.
(define (prev-named-sibling node)
  (let* ([siblings (named-siblings node)]
         [idx (node-index node siblings)])
    (if (and idx (> idx 0))
      (list-ref siblings (- idx 1))
      #f)))

;;@doc
;; The next named sibling of `node`; if there is none, climb to the parent and
;; take its next named sibling, and so on. #f once the root is reached with no
;; sibling in that direction. Mirrors the built-in `while !goto_next_sibling {
;; goto_parent }` loop.
(define (next-named-sibling/climb node)
  (let loop ([n node])
    (and n
      (let ([s (next-named-sibling n)])
        (or s (loop (tsnode-parent n)))))))

;;@doc
;; The previous named sibling of `node`, climbing to the parent when there is
;; none, or #f. Mirror of `next-named-sibling/climb`.
(define (prev-named-sibling/climb node)
  (let loop ([n node])
    (and n
      (let ([s (prev-named-sibling n)])
        (or s (loop (tsnode-parent n)))))))
