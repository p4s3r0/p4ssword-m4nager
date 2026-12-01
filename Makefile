REGISTRY := registry.p4s3r0.it

FRONTEND_IMAGE := registry.p4s3r0.it/p4ssword-m4nager-v2-frontend:latest
BACKEND_IMAGE := registry.p4s3r0.it/p4ssword-m4nager-v2-backend:latest

.PHONY: deploy

deploy:
	docker buildx build --platform linux/amd64 -t $(FRONTEND_IMAGE) --push ./frontend
	docker buildx build --platform linux/amd64 -t $(BACKEND_IMAGE) --push ./backend