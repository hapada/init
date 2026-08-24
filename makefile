# Shared run-script and update-* targets live in one global copy, installed to
# ~/.hapada/makefile.mk by `dev-env`. This repo only wires it in; thin
# per-repo wrappers (run, build, …) are added later.
HPDMF := $(HOME)/.hapada/makefile.mk
ifeq ($(wildcard $(HPDMF)),)
$(error $(HPDMF) not found — run `dev-env` to install the shared makefile targets)
endif
include $(HPDMF)

.PHONY: update
update: update-project-files
