from fastapi import FastAPI

app = FastAPI(
    title="FastAPI Starter",
    description="FastAPI + pytest + Docker + GitHub Actions 模板项目",
    version="0.1.0"
)


@app.get("/")
async def root():
    """根路径"""
    return {
        "message": "欢迎使用 FastAPI Starter",
        "docs": "/docs"
    }


@app.get("/health")
async def health():
    """健康检查"""
    return {"status": "ok"}
