# Project Structure

```
employee-management-app/
├── backend/              # .NET 9.0 Backend API
├── src/                  # Angular Frontend Source
├── docker/               # Docker configuration files
│   ├── frontend.Dockerfile
│   ├── backend.Dockerfile
│   └── nginx.conf
├── scripts/              # Utility scripts
│   └── test-local.sh
├── config/               # Configuration files (optional)
├── public/               # Static assets
├── docker-compose.yml    # Docker Compose orchestration
├── package.json          # Node.js dependencies (required in root)
├── angular.json          # Angular CLI config (required in root)
├── tsconfig.json         # TypeScript config (required in root)
└── README.md             # Project documentation
```

## Configuration Files Location

**Root Level (Required by tools):**
- `package.json` - npm/Node.js requires this in root
- `angular.json` - Angular CLI requires this in root
- `tsconfig.json` - TypeScript compiler requires this in root
- `docker-compose.yml` - Standard location for Docker Compose

**Organized Directories:**
- `docker/` - All Docker-related files (Dockerfiles, nginx config)
- `scripts/` - Utility and helper scripts
- `config/` - Additional configuration files (if needed)

