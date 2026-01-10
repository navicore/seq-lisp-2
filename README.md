# SeqLisp 2

A minimal Lisp implementation in [Seq](https://github.com/navicore/patch-seq), designed for correctness and simplicity.

## Philosophy

Rather than porting a complex codebase, SeqLisp 2 takes a bootstrapping approach inspired by McCarthy's original Lisp (1960):

1. **Minimal Kernel in Seq** - Implement only the primitives that *must* be in the host language
2. **Self-Hosting Core** - Implement everything else in Lisp itself
3. **Correctness First** - Every primitive has verified stack effects; no shortcuts

## The Minimal Kernel

The Seq layer provides only what cannot be written in Lisp:

### Data Types
- **Numbers** (Int, Float)
- **Symbols** (interned strings)
- **Cons cells** (pairs)
- **Strings**

### Primitive Operations (in Seq)
```
car, cdr, cons     -- list structure
eq, atom           -- predicates
+, -, *, /, mod    -- arithmetic
<, >, =            -- comparison
```

### Special Forms (in Seq)
```
quote              -- prevent evaluation
if                 -- conditional
lambda             -- function creation
define             -- binding
```

### I/O (in Seq)
```
read               -- parse s-expression
print              -- output s-expression
```

### The Evaluator

Once the kernel exists, `eval` and `apply` can be written in Lisp:

```lisp
(define (eval expr env)
  (if (atom expr)
      (if (symbol? expr)
          (lookup expr env)
          expr)
      (apply (car expr) (cdr expr) env)))
```

Then higher-level forms are implemented in Lisp:
- `let`, `let*`, `letrec`
- `cond`, `and`, `or`
- `map`, `filter`, `fold`
- `defmacro`, `quasiquote`

## Project Structure

```
seq-lisp-2/
├── src/
│   ├── types.seq      # Data type definitions
│   ├── primitives.seq # Core operations
│   ├── reader.seq     # S-expression parser
│   ├── eval.seq       # Minimal evaluator
│   └── main.seq       # Entry point
├── lib/
│   └── core.slisp     # Standard library (in Lisp)
├── tests/
│   ├── seq/           # Seq-level unit tests
│   └── lisp/          # Lisp-level tests
└── justfile
```

## Design Principles

### 1. Explicit Stack Effects
Every Seq word has a clear, verified signature:
```seq
: cons ( Sexpr Sexpr -- SexprList )
  Make-SCons ;
```

### 2. Small Primitives
Each primitive does one thing. Complex behavior is composed in Lisp.

### 3. No Hidden State
The evaluator threads environment explicitly. No global mutation.

### 4. Test-Driven
Each primitive has tests before implementation.

## Building

```bash
# Create isolated Seq environment (pins compiler version)
just venv

# Build
just build

# Test
just test

# REPL
just repl
```

## Status

🚧 **Early Development** - Building the minimal kernel.

## References

- [The Roots of Lisp](http://www.paulgraham.com/rootsoflisp.html) - Paul Graham
- [LISP 1.5 Programmer's Manual](http://www.softwarepreservation.org/projects/LISP/book/LISP%201.5%20Programmers%20Manual.pdf) - McCarthy et al.
- [Structure and Interpretation of Computer Programs](https://mitpress.mit.edu/sites/default/files/sicp/index.html) - Abelson & Sussman
