.PHONY: help install dev test run docker-build docker-run clean

help: ## 显示帮助信息
	@echo "可用命令："
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'

install: ## 安装依赖
	uv sync

dev: ## 启动开发服务器
	uv run uvicorn app.main:app --reload --host 0.0.0.0 --port 8000

test: ## 运行测试
	uv run pytest tests/ -v

test-cov: ## 运行测试并生成覆盖率报告
	uv run pytest tests/ --cov=app --cov-report=html --cov-report=term

run: ## 运行生产服务器
	uv run uvicorn app.main:app --host 0.0.0.0 --port 8000

docker-build: ## 构建 Docker 镜像
	docker build -t fastapi-starter:latest .

docker-run: ## 运行 Docker 容器
	docker run -d -p 8000:8000 --name fastapi-starter fastapi-starter:latest

docker-stop: ## 停止并删除容器
	docker stop fastapi-starter || true
	docker rm fastapi-starter || true

clean: ## 清理缓存文件
	find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
	find . -type d -name ".pytest_cache" -exec rm -rf {} + 2>/dev/null || true
	find . -type d -name ".mypy_cache" -exec rm -rf {} + 2>/dev/null || true
	rm -rf htmlcov/ .coverage
