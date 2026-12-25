cmd_scripts/module-lto.lds := gcc -E -Wp,-MD,scripts/.module-lto.lds.d -nostdinc -isystem /data/data/com.termux/files/usr/lib/clang/21/include -I../arch/arm64/include -I./arch/arm64/include/generated  -I../include -I./include -I../arch/arm64/include/uapi -I./arch/arm64/include/generated/uapi -I../include/uapi -I./include/generated/uapi -include ../include/linux/kconfig.h -D__KERNEL__ -Qunused-arguments -mlittle-endian -DKASAN_SHADOW_SCALE_SHIFT=3 -P -Uarm64 -D__ASSEMBLY__ -DLINKER_SCRIPT -o scripts/module-lto.lds ../scripts/module-lto.lds.S

source_scripts/module-lto.lds := ../scripts/module-lto.lds.S

deps_scripts/module-lto.lds := \
    $(wildcard include/config/lto/clang.h) \
    $(wildcard include/config/cfi/clang.h) \
  ../include/linux/compiler_types.h \
    $(wildcard include/config/have/arch/compiler/h.h) \
    $(wildcard include/config/enable/must/check.h) \
    $(wildcard include/config/enable/warn/deprecated.h) \
  ../arch/arm64/include/asm/page.h \
    $(wildcard include/config/have/arch/pfn/valid.h) \
  ../arch/arm64/include/asm/page-def.h \
    $(wildcard include/config/arm64/page/shift.h) \
    $(wildcard include/config/arm64/cont/shift.h) \
  ../include/linux/const.h \
  ../include/uapi/linux/const.h \
  ../include/asm-generic/getorder.h \

scripts/module-lto.lds: $(deps_scripts/module-lto.lds)

$(deps_scripts/module-lto.lds):
