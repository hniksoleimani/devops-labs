FROM python:3.12-slim

RUN groupadd --system app && useradd --system --gid app --no-create-home app
WORKDIR /app
COPY --chown=app:app app/server.py ./server.py

USER app
EXPOSE 8080
CMD ["python", "server.py"]
