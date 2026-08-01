#!/bin/bash

set -u

main() {
    cd "$(git rev-parse --show-toplevel)" || return 1

    printf '\n===== STATO REPOSITORY =====\n'
    git status --short || return 1

    printf '\n===== PULIZIA OUTPUT WINDOWS PRECEDENTI =====\n'

    rm -rf \
        dist/win-unpacked \
        dist/win-ia32-unpacked \
        dist/win-arm64-unpacked \
        || return 1

    find dist \
        -maxdepth 1 \
        -type f \
        \( \
        -name 'Barbagia-Live-*.exe' \
        -o -name 'Barbagia-Live-*.exe.blockmap' \
        -o -name 'latest.yml' \
        -o -name 'alpha.yml' \
        -o -name 'beta.yml' \
        \) \
        -delete \
        2>/dev/null || return 1

    printf '\n===== BUILD WINDOWS X64 / NSIS =====\n'
    npm run build || return 1

    npx electron-builder \
        --win nsis \
        --x64 \
        --publish never || return 1

    printf '\n===== ARTEFATTI WINDOWS =====\n'
    find dist \
        -maxdepth 2 \
        -type f \
        \( \
        -iname '*.exe' \
        -o -iname '*.exe.blockmap' \
        -o -iname '*win*.yml' \
        -o -name 'latest.yml' \
        -o -name 'alpha.yml' \
        -o -name 'beta.yml' \
        \) \
        -print \
        | sort

    printf '\n===== DIRECTORY UNPACKED =====\n'
    find dist \
        -maxdepth 1 \
        -type d \
        -name 'win*unpacked' \
        -print \
        | sort

    printf '\n===== DIMENSIONI =====\n'
    find dist \
        -maxdepth 2 \
        -type f \
        -iname '*.exe' \
        -exec ls -lh {} \;
}

main "$@"
