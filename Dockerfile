
# IA 462 midterm app


FROM python:3.13-slim@sha256:168d3a5d10f2152f8e8d77b6843ac82c22a846cfefeef7afdf9aa630404e82a7 AS builder

WORKDIR /build


COPY requirements.lock ./requirements.txt

RUN pip install --no-cache-dir --require-hashes \
    --prefix=/install -r requirements.txt



FROM python:3.13-slim@sha256:168d3a5d10f2152f8e8d77b6843ac82c22a846cfefeef7afdf9aa630404e82a7

LABEL maintainer="astrizic@emich.edu"
LABEL description="IA 462 Midterm"




RUN groupadd --system appgroup && \
    useradd --system --gid appgroup \
    --home /app --shell /usr/sbin/nologin appuser

WORKDIR /app

COPY --from=builder /install /usr/local

COPY --chown=appuser:appgroup app/ ./app/

USER appuser

EXPOSE 5000

CMD ["python3", "app/app.py"]
