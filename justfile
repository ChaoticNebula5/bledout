# Used only if Blood isn't installed.
export PATH := env("PATH") + ":" + justfile_directory() + "/.tools"

[private]
blood:
    @command -v blood > /dev/null || tools/get-blood

build: blood
    blood build -o bledout

check: blood
    blood check
    blood lint
    blood test

run: build
    ./bledout

install: build
    install -Dm755 bledout "$HOME/.local/bin/bledout"
