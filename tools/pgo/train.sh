#!/bin/bash
# tools/pgo/train.sh QSIM DATA_DIR : make the counter files in src/duke3d/pgo again (see README.txt there).
#   QSIM      app simulator (openfpgaSDK/tools/qsim with additions, see README.txt)
#   DATA_DIR  folder with duke3d.grp and bank.ofsf
set -euo pipefail
QSIM=$(realpath "$1") DATA=$(realpath "$2")
cd "$(dirname "$0")/../.."
APP=$PWD/tools/pgo/duke3d.app OUT=$PWD/.obj/duke3d-train NEW=$PWD/.obj/duke3d-profile.$$ JOBS=${JOBS:-4}
DEMOS=${DEMOS:-"2 3"} PAGES=${PAGES:-2500}

make -C src/duke3d -j"$JOBS" PGO_TRAIN=1 "$OUT/app.elf"
play() {    # the game runs by the clock: the simulator's 200 ms step would skip most pictures
    QSIM_Q=8000 "$QSIM" "$OUT/app.elf" --app "$APP" --data-dir "$DATA" --out "$OUT/run-$1" --quiet --max-insns 40e9 \
        --frames $((PAGES * 2)) --end-on PGO_END --args "DEMO$1.DMO $PAGES" > "$OUT/run-$1.txt" 2>&1
    python3 tools/pgo/gcda.py stream "$OUT/run-$1/console.log" "$OUT/$1.stream" "$NEW" > "$OUT/$1.units"
}
export -f play; export QSIM APP DATA OUT NEW PAGES
printf '%s\n' $DEMOS | xargs -P "$JOBS" -I{} bash -c 'play {}'
for d in $DEMOS; do
    bash tools/sdk-container.sh riscv64-unknown-elf-gcov-tool merge-stream "$OUT/$d.stream"
done
read -r units < "$OUT/${DEMOS%% *}.units"
python3 tools/pgo/gcda.py finish "$NEW" "$(wc -w <<< "$DEMOS")" "$units"
echo "New counter files: $NEW"
echo "Replace src/duke3d/pgo/duke3d-profile by this folder, then: make -C src/duke3d"
