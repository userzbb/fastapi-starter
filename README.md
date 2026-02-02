# FastAPI Starter 模板

这是一个包含 **FastAPI + pytest + Docker + GitHub Actions** 的完整 Python 项目模板，使用 `uv` 作为包管理器。

## 🚀 快速开始

### 前置要求
- Python 3.11+
- [uv](https://github.com/astral-sh/uv) (推荐的 Python 包管理器)
- Docker (可选，用于容器化部署)

### 安装依赖

```bash
# 使用 uv 安装依赖（会自动创建虚拟环境）
uv sync
```

### 运行开发服务器

```bash
# 使用 uv run 启动 FastAPI 服务
uv run uvicorn app.main:app --reload

# 或者激活虚拟环境后运行
source .venv/bin/activate  # Linux/Mac
uvicorn app.main:app --reload
```

访问 http://localhost:8000 查看 API  
API 文档：http://localhost:8000/docs

### 运行测试

```bash
# 使用 uv run 运行 pytest
uv run pytest tests/ -v

# 查看覆盖率
uv run pytest tests/ --cov=app --cov-report=html
```

### 添加新依赖

```bash
# 添加运行时依赖
uv add <package-name>

# 添加开发依赖
uv add --dev <package-name>

# 示例：添加 SQLAlchemy
uv add sqlalchemy
```

## 🐳 Docker

### 构建镜像

```bash
docker build -t fastapi-starter:latest .
```

### 运行容器

```bash
docker run -d -p 8000:8000 fastapi-starter:latest
```

## 🔧 项目结构

```
fastapi-starter/
├── app/
│   ├── __init__.py
│   ├── main.py           # FastAPI 应用入口
│   └── api/
│       ├── __init__.py
│       └── routes.py     # API 路由
├── tests/
│   ├── __init__.py
│   └── test_main.py      # 测试文件
├── .github/
│   └── workflows/
│       └── ci.yml        # GitHub Actions CI/CD
├── Dockerfile            # Docker 镜像定义
├── .dockerignore
├── .gitignore
├── pyproject.toml        # uv 项目配置
├── uv.lock              # uv 锁文件
└── README.md
```

## 🧪 CI/CD

项目配置了 GitHub Actions 工作流，会自动：
- 运行测试
- 检查代码格式
- 构建 Docker 镜像
- 验证镜像运行

## 📚 学习计划

如果你是新手，建议按照以下计划学习：

1. **第 1-2 周**：熟悉 Python 基础和 FastAPI 框架
2. **第 3-4 周**：学习 pytest 测试和数据库集成
3. **第 5-8 周**：构建完整的 RESTful API
4. **第 9-12 周**：添加认证、部署和监控

详细的 12 周学习计划请参考 `issues/` 目录下的任务分解。

## 📝 创建 GitHub Issues

我们为你准备了 12 周的学习任务，每周一个 Issue。运行以下脚本创建：

```bash
# 方式 1：使用 gh CLI（推荐）
cd issues
./create_issues_gh.sh <owner> <repo>

# 方式 2：使用 curl + GitHub API
cd issues
./create_issues_curl.sh <owner> <repo> <your-github-token>
```

## 🛠️ 开发工具推荐

- **代码格式化**: `uv add --dev ruff black`
- **类型检查**: `uv add --dev mypy`
- **测试覆盖率**: `uv add --dev pytest-cov`

## 📖 相关资源

- [FastAPI 官方文档](https://fastapi.tiangolo.com/)
- [uv 文档](https://github.com/astral-sh/uv)
- [pytest 文档](https://docs.pytest.org/)

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

## 📄 License

MIT
