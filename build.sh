#!/bin/bash
set -euo pipefail
export LC_ALL=C

if [[ $(uname -s) != Linux || $(uname -m) != x86_64 || $# -gt 1 ]]; then
    printf '%s\n' 'Usage on Linux x86-64: bash build.sh [new-output.o]' >&2
    exit 2
fi

root=$(cd -- "$(dirname -- "$0")" && pwd -P)
core="$root/src"
output=${1:-awig-seed.o}
if [[ -e "$output" || -L "$output" ]]; then
    printf '%s\n' 'Output already exists.' >&2
    exit 2
fi

# Build next to the output so the final link can publish it without replacing a file.
scratch=$(mktemp -d -- "$(dirname -- "$output")/.awig-seed-build.XXXXXXXX")
cleanup() {
    rm -f -- "$scratch"/*.o
    rmdir -- "$scratch"
}
trap cleanup EXIT

units=(
    call append piece_text gate_loop index_chain reader_details
    reader_definition reader_inputs value reader_dimension reader_in_force
    reader_member reader_exists reader_walk reader_count reader_rules reader_stream
)
flags=(
    -m64 -mno-red-zone -mno-mmx -mno-sse -mno-sse2 -ffreestanding
    -fno-pie -fno-stack-protector -fno-asynchronous-unwind-tables
    -fno-unwind-tables -nostdlib -Wall -Wextra -O2 -std=gnu11
)
objects=()
for unit in "${units[@]}"; do
    object="$scratch/$unit.o"
    gcc "${flags[@]}" -I"$core" "-Wa,-I$core" -c "$core/$unit.S" -o "$object"
    objects+=("$object")
done
ld -r -o "$scratch/awig-seed.o" "${objects[@]}"
unresolved=$(nm -u "$scratch/awig-seed.o")
if [[ -n "$unresolved" ]]; then
    printf 'Unresolved symbols:\n%s\n' "$unresolved" >&2
    exit 1
fi
ln -T -- "$scratch/awig-seed.o" "$output"
printf 'Built %s from %d assembly units with no unresolved symbols.\n' "$output" "${#objects[@]}"
