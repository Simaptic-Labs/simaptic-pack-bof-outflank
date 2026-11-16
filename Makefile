# Build all Outflank C2-Tool-Collection BOFs.
# Requires: x86_64-w64-mingw32-gcc, i686-w64-mingw32-gcc (MinGW-w64)
#
# Upstream: https://github.com/outflanknl/C2-Tool-Collection
# Each src/<Tool>/ carries its own headers (beacon.h, Syscalls.h, etc.).
# Tools with Syscalls.h build x64 only; the rest build both arches.

OUTBASE := pack/module_source/bof

CC_x64    := x86_64-w64-mingw32-gcc
CC_x86    := i686-w64-mingw32-gcc
STRIP_x64 := x86_64-w64-mingw32-strip
STRIP_x86 := i686-w64-mingw32-strip
CFLAGS    := -masm=intel

.PHONY: all clean list

all:
	@$(MAKE) --no-print-directory _build_both  SRC=Domaininfo       C=Domaininfo.c        CAT=situational_awareness MOD=domaininfo
	@$(MAKE) --no-print-directory _build_both  SRC=FindObjects      C=FindModule.c         CAT=situational_awareness MOD=findmodule
	@$(MAKE) --no-print-directory _build_both  SRC=FindObjects      C=FindProcHandle.c     CAT=situational_awareness MOD=findprochandle
	@$(MAKE) --no-print-directory _build_x64   SRC=Psc              C=Psc.c                CAT=situational_awareness MOD=psc
	@$(MAKE) --no-print-directory _build_x64   SRC=Psk              C=Psk.c                CAT=situational_awareness MOD=psk
	@$(MAKE) --no-print-directory _build_x64   SRC=Psm              C=Psm.c                CAT=situational_awareness MOD=psm
	@$(MAKE) --no-print-directory _build_x64   SRC=Psw              C=Psw.c                CAT=situational_awareness MOD=psw
	@$(MAKE) --no-print-directory _build_x64   SRC=Psx              C=Psx.c                CAT=situational_awareness MOD=psx
	@$(MAKE) --no-print-directory _build_both  SRC=ReconAD          C=ReconAD.c            CAT=situational_awareness MOD=reconad
	@$(MAKE) --no-print-directory _build_both  SRC=Smbinfo          C=Smbinfo.c            CAT=situational_awareness MOD=smbinfo
	@$(MAKE) --no-print-directory _build_x64   SRC=Winver           C=Winver.c             CAT=situational_awareness MOD=winver
	@$(MAKE) --no-print-directory _build_both  SRC=Lapsdump         C=Lapsdump.c           CAT=credentials           MOD=lapsdump
	@$(MAKE) --no-print-directory _build_both  SRC=SprayAD          C=SprayAD.c            CAT=credentials           MOD=sprayad
	@$(MAKE) --no-print-directory _build_x64   SRC=WdToggle         C=WdToggle.c           CAT=credentials           MOD=wdtoggle
	@$(MAKE) --no-print-directory _build_both  SRC=AddMachineAccount C=AddMachineAccount.c CAT=lateral_movement      MOD=addmachineaccount
	@$(MAKE) --no-print-directory _build_both  SRC=StartWebClient   C=StartWebClient.c     CAT=lateral_movement      MOD=startwebclient
	@echo "Done. 16 modules built (9 both arches, 7 x64-only)."

_build_both:
	@echo "Building $(SRC)/$(C) → $(OUTBASE)/$(CAT)/$(MOD) (x64+x86)"
	@mkdir -p $(OUTBASE)/$(CAT)/$(MOD)
	$(CC_x64) $(CFLAGS) -I src/$(SRC) -o $(OUTBASE)/$(CAT)/$(MOD)/$(MOD).x64.o -c src/$(SRC)/$(C) -DBOF
	$(STRIP_x64) --strip-unneeded $(OUTBASE)/$(CAT)/$(MOD)/$(MOD).x64.o
	$(CC_x86) $(CFLAGS) -I src/$(SRC) -o $(OUTBASE)/$(CAT)/$(MOD)/$(MOD).x86.o -DWOW64 -fno-leading-underscore -c src/$(SRC)/$(C) -DBOF
	$(STRIP_x86) --strip-unneeded $(OUTBASE)/$(CAT)/$(MOD)/$(MOD).x86.o

_build_x64:
	@echo "Building $(SRC)/$(C) → $(OUTBASE)/$(CAT)/$(MOD) (x64 only)"
	@mkdir -p $(OUTBASE)/$(CAT)/$(MOD)
	$(CC_x64) $(CFLAGS) -I src/$(SRC) -o $(OUTBASE)/$(CAT)/$(MOD)/$(MOD).x64.o -c src/$(SRC)/$(C) -DBOF
	$(STRIP_x64) --strip-unneeded $(OUTBASE)/$(CAT)/$(MOD)/$(MOD).x64.o

clean:
	@find $(OUTBASE) -name '*.o' -delete 2>/dev/null; true
	@echo "Cleaned."

list:
	@for d in src/*/; do echo $$(basename $$d); done
