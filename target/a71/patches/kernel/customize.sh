KERNEL_REPO="https://github.com/pascua28/android_kernel_samsung_sm7150/releases/latest/download"

LOG "- Downloading Prime kernel"
if [ -f "$WORK_DIR/kernel/boot.img" ]; then
    EVAL "rm -f \"$WORK_DIR/kernel/boot.img\""
fi
if [ -f "$WORK_DIR/kernel/dtbo.img" ]; then
    EVAL "rm -f \"$WORK_DIR/kernel/dtbo.img\""
fi

DOWNLOAD_FILE "$KERNEL_REPO/boot-a71.img" "$WORK_DIR/kernel/boot.img"
DOWNLOAD_FILE "$KERNEL_REPO/dtbo-a71.img" "$WORK_DIR/kernel/dtbo.img"

unset KERNEL_REPO
