include .env
export

export PROJECT_ROOT=${shell pwd}

env-up:
	docker compose up -d todoapp-postgres

env-down:
	docker compose down todoapp-postgres

env-cleanup:
	@printf "Clean up [y/N]: "; \
	read ans; \
	if [ "$$ans" = "y" ]; then \
		docker compose down todoapp-postgres && \
		rm -rf out/pgdata; \
		echo "Cleanup"; \
	else \
		echo "Error"; \
	fi