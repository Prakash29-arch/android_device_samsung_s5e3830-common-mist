#!/bin/bash
# applies the s5e3830 patches on top of a synced MistOS (lineage based) tree.
# skips the ones that are already applied.
#
#   apply.sh           apply everything with git am --3way
#   apply.sh --check   dry run, only reports which patches would apply cleanly
#
# put this folder anywhere, the tree root is taken from $ANDROID_BUILD_TOP
# or, failing that, found by walking up until build/envsetup.sh shows up.
set -e

check=0
[ "$1" = "--check" ] && check=1

dir=$(cd "$(dirname "$0")" && pwd)

top=${ANDROID_BUILD_TOP:-}
if [ -z "$top" ]; then
    top=$dir
    while [ "$top" != / ] && [ ! -e "$top/build/envsetup.sh" ]; do
        top=$(dirname "$top")
    done
fi
if [ ! -e "$top/build/envsetup.sh" ]; then
    echo "can't find the tree root, export ANDROID_BUILD_TOP" >&2
    exit 1
fi

# the crdroid pocket service touches frameworks/base and Settings, don't add it
# a second time if the rom already ships one
pocket_in_rom=0
if [ -e "$top/frameworks/base/core/java/android/pocket/PocketManager.java" ] &&
        ! git -C "$top/frameworks/base" log -100 --format=%s | grep -qxF "base: port the crdroid pocket lock"; then
    pocket_in_rom=1
fi

failed=0
for p in "$dir"/*/; do
    proj=$(basename "$p" | tr _ / | sed 's|samsung/slsi|samsung_slsi|; s|scsc/wifibt/wpa/supplicant/lib|scsc_wifibt/wpa_supplicant_lib|')
    if [ ! -d "$top/$proj/.git" ] && [ ! -e "$top/$proj/.git" ]; then
        echo "missing $proj, is it in the manifest?"
        failed=1
        continue
    fi
    for f in "$p"*.patch; do
        [ -e "$f" ] || continue
        name=$(basename "$f")
        subject=$(git mailinfo /dev/null /dev/null < "$f" | sed -n 's/^Subject: //p')

        if [ $pocket_in_rom = 1 ]; then
            case "$name" in
                *pocket*|0004-SystemUI-skip-face-auth-while-in-pocket*)
                    echo "skip $proj $name (rom already has a pocket service)"
                    continue ;;
            esac
        fi

        if git -C "$top/$proj" log -100 --format=%s | grep -qxF -- "$subject"; then
            echo "skip $proj $name"
            continue
        fi

        if [ $check = 1 ]; then
            if git -C "$top/$proj" apply --check --3way "$f" 2>/dev/null ||
                    git -C "$top/$proj" apply --check "$f" 2>/dev/null; then
                echo "ok    $proj $name"
            else
                echo "FAIL  $proj $name"
                failed=1
            fi
            continue
        fi

        echo "apply $proj $name"
        git -C "$top/$proj" -c user.name=Langsdorff -c user.email=131063968+clangsdorff@users.noreply.github.com am -q --3way "$f" || { git -C "$top/$proj" am --abort; exit 1; }
    done
done
exit $failed
