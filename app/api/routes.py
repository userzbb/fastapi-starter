from fastapi import APIRouter

router = APIRouter()


@router.get("/hello/{name}")
async def hello(name: str):
    """示例路由"""
    return {"message": f"你好, {name}!"}
