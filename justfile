# Used only if Blood isn't installed.
export PATH := env("PATH") + ":" + justfile_directory() + "/.tools"
# If yours is older than bledout needs, Blood downloads the right one.
export BLOOD_TOOLCHAIN_AUTO := "1"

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
