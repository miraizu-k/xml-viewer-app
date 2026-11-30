#!/usr/bin/env bash
# Microsoft Store に出す MSIX を作る。CI（ci.yml）とリリース（release.yml）から、Windows の Git Bash で呼ぶ。
#
# 使い方: bash packaging/msix.sh <出力先のフォルダ> [並べるフォルダ]
#   先に `cargo build --release --locked -p xml-viewer` で exe を作っておく。別の場所の exe を使うときは XMLV_EXE で渡す。
#   並べるフォルダ（既定は target/msix）に、パッケージに入れるファイルを並べる。
#   MakeAppx（Windows SDK）が見つかれば、出力先に xml-viewer-v<バージョン>.msix を作る。
#   見つからなければ並べるだけにする。手元では、並べたフォルダを Add-AppxPackage -Register で登録して確かめる。
#
# パッケージの中身:
#   xml-viewer.exe
#   AppxManifest.xml           packaging/msix/AppxManifest.xml の Version を、Cargo.toml の番号の後ろに .0 を付けたものにする
#   Assets/                    packaging/msix/Assets/ の画像（packaging/msix/assets.sh で作る）
#   LICENSE.txt
#   THIRD-PARTY-LICENSES.txt   exe に含まれるクレートのライセンス（cargo-about）
set -euo pipefail

out=${1:?出力先のフォルダを指定してください}
stage=${2:-target/msix}
exe=${XMLV_EXE:-target/release/xml-viewer.exe}

version=$(sed -n 's/^version = "\(.*\)"$/\1/p' Cargo.toml | head -n 1)
if ! [[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "Cargo.toml のバージョン（$version）を MSIX の番号にできません" >&2
  exit 1
fi
# Store は 4 つ目を自分で使うので 0 にする。1 つ目が 0 の番号は Store に出せない（作ることはできる）。
msix_version="$version.0"
if [[ $version == 0.* ]]; then
  echo "注意: $msix_version は 1 つ目が 0 なので、Store には出せません" >&2
fi

rm -rf "$stage"
mkdir -p "$stage/Assets" "$out"
cp "$exe" "$stage/xml-viewer.exe"
sed "s/Version=\"0\.0\.0\.0\"/Version=\"$msix_version\"/" packaging/msix/AppxManifest.xml > "$stage/AppxManifest.xml"
if ! grep -q "Version=\"$msix_version\"" "$stage/AppxManifest.xml"; then
  echo "マニフェストにバージョンを入れられません" >&2
  exit 1
fi
cp packaging/msix/Assets/*.png "$stage/Assets/"
cp LICENSE "$stage/LICENSE.txt"
cargo about generate --workspace --locked --fail about.hbs -o "$stage/THIRD-PARTY-LICENSES.txt"

# Windows SDK の MakeAppx のうち、一番新しい版を使う。
makeappx=$(ls -d "/c/Program Files (x86)/Windows Kits/10/bin/"*/x64/makeappx.exe 2>/dev/null | sort -V | tail -n 1 || true)
if [ -z "$makeappx" ]; then
  echo "MakeAppx が見つからないので、$stage に並べるだけにしました"
  exit 0
fi
name="xml-viewer-v$version.msix"
rm -f "$out/$name"
# Git Bash は / で始まる引数をパスとみなして書き換える（/d が D:/ になる）ので、この呼び出しでは止める。
# パスは cygpath で Windows の形にしてから渡す。
MSYS_NO_PATHCONV=1 MSYS2_ARG_CONV_EXCL='*' \
  "$makeappx" pack /d "$(cygpath -w "$stage")" /p "$(cygpath -w "$out/$name")" /o
echo "$out/$name"
