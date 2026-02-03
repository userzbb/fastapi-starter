# CLAUDE.md

本文档为 Claude Code (claude.ai/code) 在本代码库中工作时提供指导。

## 项目概述

这是一个 FastAPI 启动模板项目，包含完整的开发环境设置：
- **FastAPI** web 框架
- **uv** 作为 Python 包管理器（替代 pip）
- **pytest** 用于测试，支持异步
- **Docker** 容器化
- **GitHub Actions** CI/CD 管道

## 开发命令

### 使用 uv 进行包管理
- 安装依赖：`uv sync`
- 添加运行时依赖：`uv add <package>`
- 添加开发依赖：`uv add --dev <package>`

### 使用 Makefile（推荐）
- `make help` - 显示所有可用命令
- `make install` - 安装依赖
- `make dev` - 启动开发服务器（支持热重载）
- `make test` - 运行测试
- `make test-cov` - 运行测试并生成覆盖率报告
- `make run` - 运行生产服务器
- `make docker-build` - 构建 Docker 镜像
- `make docker-run` - 运行 Docker 容器
- `make docker-stop` - 停止并删除容器
- `make clean` - 清理缓存文件

### 直接命令
- 开发服务器：`uv run uvicorn app.main:app --reload`
- 生产服务器：`uv run uvicorn app.main:app --host 0.0.0.0 --port 8000`
- 运行测试：`uv run pytest tests/ -v`
- 运行测试并生成覆盖率：`uv run pytest tests/ --cov=app --cov-report=html`

### Docker 命令
- 构建：`docker build -t fastapi-starter:latest .`
- 运行：`docker run -d -p 8000:8000 fastapi-starter:latest`

## 项目架构

### 目录结构
```
app/
├── main.py              # FastAPI 应用实例和核心路由
├── api/
│   ├── routes.py        # 使用 APIRouter 定义的 API 路由
│   └── __init__.py
└── __init__.py

tests/
├── test_main.py         # 使用 httpx AsyncClient 的异步测试
└── __init__.py
```

### 关键文件
- `app/main.py`：创建 FastAPI 应用实例，包含 `/` 和 `/health` 端点
- `app/api/routes.py`：使用 APIRouter 模式的示例 API 路由
- `tests/test_main.py`：使用 `httpx.AsyncClient` 和 `ASGITransport` 的异步测试
- `pyproject.toml`：项目配置和依赖（uv 格式）
- `uv.lock`：依赖锁文件
- `Dockerfile`：使用 uv 的多阶段 Docker 构建
- `.github/workflows/ci.yml`：GitHub Actions CI 管道

### 架构说明
1. **FastAPI 应用结构**：主应用在 `app/main.py` 中创建，包含基本端点。其他路由应使用 `APIRouter` 在 `app/api/` 目录中组织。
2. **异步测试**：测试使用 `pytest-asyncio` 和 `httpx.AsyncClient` 配合 `ASGITransport` 进行正确的异步测试。
3. **包管理**：使用 `uv` 替代传统的 pip/venv。依赖在 `pyproject.toml` 中管理。
4. **Docker**：使用官方 uv 镜像进行依赖安装的多阶段构建，然后使用 slim Python 镜像作为运行时。
5. **CI/CD**：GitHub Actions 工作流运行测试，使用 ruff 检查代码格式，并构建/运行 Docker 镜像。

## 开发工作流程

1. **设置**：运行 `uv sync` 安装依赖（自动创建 `.venv`）
2. **开发**：使用 `make dev` 启动支持热重载的开发服务器
3. **测试**：使用 `make test` 或 `make test-cov` 进行覆盖率测试
4. **Docker**：使用 `make docker-build` 和 `make docker-run` 进行容器测试
5. **CI**：推送到 main/develop 分支会触发 GitHub Actions 工作流

## 重要注意事项

- 需要 Python 3.14+（在 `.python-version` 和 `pyproject.toml` 中指定）
- 项目使用中文注释和文档（README、Makefile 帮助）
- 测试是异步的，使用现代 httpx 测试模式
- Docker 构建使用 uv 进行高效的依赖安装
- GitHub Actions CI 包含测试运行和 Docker 验证