(require "helix/commands.scm")
(require (only-in "helix/configuration.scm" get-keybindings keybindings))
(require "helix/editor.scm")
(require-builtin helix/core/keymaps as helix.keymaps.)
(provide switcheroo)

;; Extensions that come in pairs. The first existing counterpart wins, so the
;; order also decides the fallback when neither file exists.
(define extension-pairs
  '((".cpp" ".h")
    (".cpp" ".hpp")
    (".c" ".h")
    (".cc" ".hh")
    (".cc" ".h")
    (".cxx" ".hxx")
    (".cxx" ".h")
    (".hpp" ".h")
    (".cu" ".cuh")
    (".cu" ".h")
    (".cuh" ".h")
    (".m" ".h")
    (".mm" ".h")
    (".ino" ".h")
    (".ml" ".mli")
    (".ts" ".d.ts")
    (".mts" ".d.mts")
    (".cts" ".d.cts")
    (".py" ".pyi")
    (".pyx" ".pxd")
    (".rb" ".rbi")
    (".d" ".di")
    (".adb" ".ads")
    (".erl" ".hrl")
    (".re" ".rei")
    (".res" ".resi")
    (".fs" ".fsi")
    (".sml" ".sig")
    (".hs" ".hs-boot")
    (".hs" ".lhs")))

(define (get-doc-path) (editor-document->path (editor->doc-id (editor-focus))))

(define (replace-suffix path suffix replacement)
  (string-append (substring path 0 (- (string-length path) (string-length suffix))) replacement))

;; Returns the swapped path for a pair, or #f when the pair does not match.
;; The longer suffix is checked first so that compound extensions such as
;; ".d.ts" are not mistaken for ".ts".
(define (swap-extension path pair)
  (let* ([a (car pair)]
         [b (cadr pair)]
         [longer (if (>= (string-length a) (string-length b)) a b)]
         [shorter (if (equal? longer a) b a)])
    (cond
      [(ends-with? path longer) (replace-suffix path longer shorter)]
      [(ends-with? path shorter) (replace-suffix path shorter longer)]
      [else #f])))

(define (candidate-paths path)
  (filter
    (lambda (candidate) (and candidate (not (equal? candidate path))))
    (map (lambda (pair) (swap-extension path pair)) extension-pairs)))

(define (first-existing paths)
  (cond
    [(null? paths) #f]
    [(path-exists? (car paths)) (car paths)]
    [else (first-existing (cdr paths))]))

;;@doc
;; Switches between paired files with the same base name.
;; Supports pairs such as .cpp/.h, .ml/.mli, and .ts/.d.ts.
(define (switcheroo)
  (let ([doc-path (get-doc-path)])
    (when doc-path
      (let ([candidates (candidate-paths doc-path)])
        (unless (null? candidates)
          (open (or (first-existing candidates) (car candidates))))))))

;; Bindings from config.toml are parsed before plugins load, so Helix cannot
;; attach this command's doc there. Copy it into the loaded keymap instead.
(define (register-command-doc!)
  (define doc (#%function-ptr-table-get #%function-ptr-table switcheroo))
  (when (string? doc)
    (let ([bindings (get-keybindings)])
      (helix.keymaps.keymap-update-documentation!
        bindings
        (hash "switcheroo" doc))
      (keybindings bindings))))

(register-command-doc!)
