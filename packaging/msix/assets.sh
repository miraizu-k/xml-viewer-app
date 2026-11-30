#!/usr/bin/env bash
# MSIX の画像（packaging/msix/Assets/）を icon.svg から作り直す。アイコンを変えたときに手元で実行し、できた PNG をコミットする。
# resvg が要る（ワークスペースの mise.toml で入れる）。
#
# 使い方: bash packaging/msix/assets.sh
#
# 作るもの:
#   Square44x44Logo.png    44×44   タスクバーやスタートの一覧
#   StoreLogo.png          50×50   Store とインストールの画面
#   Square150x150Logo.png  150×150 スタートのタイル。周りに余白を取り、アイコンを 96×96 で真ん中に置く
set -euo pipefail

dir=$(cd "$(dirname "$0")" && pwd)
svg="$dir/icon.svg"
assets="$dir/Assets"
mkdir -p "$assets"

resvg -w 44 -h 44 "$svg" "$assets/Square44x44Logo.png"
resvg -w 50 -h 50 "$svg" "$assets/StoreLogo.png"

# 256 単位の図を 150 の枠に 96 で置く: 枠は 256 × 150 / 96 = 400 単位、余白は (400 - 256) / 2 = 72 単位。
tile=$(mktemp --suffix=.svg)
trap 'rm -f "$tile"' EXIT
sed 's/viewBox="0 0 256 256"/viewBox="-72 -72 400 400"/' "$svg" > "$tile"
resvg -w 150 -h 150 "$tile" "$assets/Square150x150Logo.png"

ls -l "$assets"
