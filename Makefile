@'
.PHONY: help backend-run backend-test mobile-run mobile-test

help:
	@echo "backend-run   Run Go API locally"
	@echo "backend-test  Run Go tests"
	@echo "mobile-run    Run Flutter app"
	@echo "mobile-test   Run Flutter tests"

backend-run:
	cd backend && go run ./cmd/api

backend-test:
	cd backend && go test ./...

mobile-run:
	cd mobile && flutter run

mobile-test:
	cd mobile && flutter test
'@ | Set-Content -Path "Makefile" -Encoding UTF8

Write-Host "`n=== All baseline files written ===" -ForegroundColor Green