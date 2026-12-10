"""API chào bằng tiếng Việt, chạy trên Modal: GET /chao?ten=Nam"""

import modal

app = modal.App("mediax-greeting")

# Image chỉ cần FastAPI; cố định Python 3.12 để không phụ thuộc máy deploy
image = modal.Image.debian_slim(python_version="3.12").pip_install("fastapi[standard]")


def create_api():
    from fastapi import FastAPI, Query
    from fastapi.responses import PlainTextResponse

    api = FastAPI()

    # Thiếu tên hoặc tên quá dài thì FastAPI tự trả lỗi 422
    @api.get("/chao", response_class=PlainTextResponse)
    def greet(name: str = Query(alias="ten", min_length=1, max_length=100)) -> str:
        return f"Xin chào, {name}"

    return api


@app.function(image=image)
@modal.asgi_app()
def web():
    return create_api()
