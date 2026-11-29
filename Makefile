.PHONY: diagrams

# Renders all schemas/diagrams/src/**/*.puml into schemas/diagrams/out/**/*.svg.
# --user keeps generated SVG owned by the current user instead of root.
diagrams:
	docker compose run --rm --build --user "$$(id -u):$$(id -g)" plantuml
