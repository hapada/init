# Shared run-script and update-* targets live in one global copy, installed to
# ~/.splendidcube/makefile.mk by `dev-env`. This repo only wires it in; thin
# per-repo wrappers (run, build, …) are added later.
SCMF := $(HOME)/.splendidcube/makefile.mk
ifeq ($(wildcard $(SCMF)),)
$(error $(SCMF) not found — run `dev-env` to install the shared makefile targets)
endif
include $(SCMF)

.PHONY: update
update: update-project-files
