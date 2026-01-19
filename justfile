# SeqLisp 2 - Minimal Lisp in Seq

# Default recipe
default: build

# Create virtual environment with pinned Seq version
venv:
    seqc venv .venv
    @echo "Created .venv - activate with: source .venv/bin/activate"

# Build the interpreter
build:
    @echo "Building SeqLisp 2..."
    seqc build src/main.seq -o target/seqlisp2

# Run tests
test: build
    @echo "Running tests..."
    just test-seq
    just test-lisp

# Run Seq-level unit tests
test-seq:
    @echo "Running Seq tests..."
    seqc build tests/seq/run_tests.seq -o target/test-types
    ./target/test-types
    seqc build tests/seq/eval_test.seq -o target/test-eval
    ./target/test-eval

# Run Lisp-level tests
test-lisp: build
    @echo "Running Lisp tests..."
    @for f in tests/lisp/*.slisp; do \
        echo "  $f..."; \
        ./target/seqlisp2 "$f" || exit 1; \
    done
    @echo "All Lisp tests passed!"

# Interactive REPL
repl: build
    ./target/seqlisp2

# Run a Lisp file
run file: build
    ./target/seqlisp2 {{file}}

# Clean build artifacts
clean:
    rm -rf target/
    @echo "Cleaned."

# Format check (when available)
lint:
    seqc lint src/

# Show project stats
stats:
    @echo "Seq source:"
    @wc -l src/*.seq 2>/dev/null || echo "  (no files yet)"
    @echo "Lisp library:"
    @wc -l lib/*.slisp 2>/dev/null || echo "  (no files yet)"
    @echo "Tests:"
    @wc -l tests/**/*.slisp 2>/dev/null || echo "  (no files yet)"
