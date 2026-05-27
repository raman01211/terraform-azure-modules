MODULES := modules/aks modules/networking modules/postgresql modules/monitoring modules/keyvault
EXAMPLE := examples/complete-platform

.PHONY: init validate plan apply destroy lint docs test clean

init:
	@for mod in $(MODULES); do \
		echo ">>> Initializing $$mod..."; \
		terraform -chdir=$$mod init -backend=false; \
	done
	terraform -chdir=$(EXAMPLE) init

validate: init
	@for mod in $(MODULES); do \
		echo ">>> Validating $$mod..."; \
		terraform -chdir=$$mod validate; \
	done
	terraform -chdir=$(EXAMPLE) validate

plan: init
	terraform -chdir=$(EXAMPLE) plan

apply: init
	terraform -chdir=$(EXAMPLE) apply -auto-approve

destroy:
	terraform -chdir=$(EXAMPLE) destroy -auto-approve

lint:
	terraform fmt -recursive
	@echo ">>> All files formatted."

docs:
	@if command -v terraform-docs > /dev/null; then \
		for mod in $(MODULES); do \
			echo ">>> Generating docs for $$mod..."; \
			terraform-docs markdown $$mod > $$mod/README.md; \
		done; \
	else \
		echo "terraform-docs not found. Install from https://terraform-docs.io"; \
		exit 1; \
	fi

test: validate lint
	@echo ">>> All checks passed."

clean:
	@for mod in $(MODULES); do \
		rm -rf $$mod/.terraform $$mod/.terraform.lock.hcl; \
	done
	rm -rf $(EXAMPLE)/.terraform $(EXAMPLE)/.terraform.lock.hcl
	@echo ">>> Clean complete."
