# ---- base image
FROM python:3.11-slim

# ---- workdir
WORKDIR /app

# ---- install deps
# 먼저 requirements만 복사 → 의존성 캐시 활용
COPY backend/requirements.txt ./backend/requirements.txt
RUN pip install --no-cache-dir -r backend/requirements.txt \
 && pip install --no-cache-dir gunicorn eventlet

# ---- copy source
COPY backend ./backend

# ---- env
ENV FLASK_ENV=production

# ---- run (Railway가 주는 PORT 사용)
# main.py가 backend 폴더에 있으므로 backend.main:app 을 엔트리로 지정
CMD ["bash","-lc","gunicorn -k eventlet -w 1 -b 0.0.0.0:${PORT} backend.main:app"]
