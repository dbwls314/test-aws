# FROM python:3.10-slim
FROM ghcr.io/astral-sh/uv:python3.10-bookworm-slim

WORKDIR /app

EXPOSE 8002

COPY pyproject.toml ./pyproject.toml
# 애플리케이션 코드 복사
COPY main.py ./

# RUN pip install -r requirements.txt
RUN uv sync

ENV PATH="/app/.venv/bin:${PATH}"


# CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
CMD ["python", "-m", "main"]
