build:
    blood build -o bledout

check:
    blood check
    blood lint
    blood test

run: build
    ./bledout

install: build
    install -Dm755 bledout "$HOME/.local/bin/bledout"
