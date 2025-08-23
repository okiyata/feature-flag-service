# Feature Flag & Remote Config (Java + React + Cloud)

Monorepo gồm:
- backend/: Spring Boot 3 (Evaluation + Admin API)
- frontend/: React Admin (quản trị flag)
- sdk-java/: Thư viện Java client (cache + SSE)
- infra/: Docker Compose, k6, Terraform (tùy chọn)
- docs/: Sơ đồ kiến trúc, ADR

## Chạy nhanh
\`\`\`bash
docker compose up -d
\`\`\`