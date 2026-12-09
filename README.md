# Mini Project 7: Docker to Amazon ECR Pipeline

A production-grade, multi-stage containerized Flask API built with a non-root runtime user and pushed to a private Amazon ECR repository, followed by immediate cloud teardown to maintain a $0 AWS footprint.

## Architecture & Size Optimization

| Build Strategy | Base Image | Runtime User | Local Image Size | ECR Compressed Size |
| :--- | :--- | :--- | :--- | :--- |
| Single-Stage (Baseline) | `python:3.12` | `root` | `1.14 GB` | N/A |
| **Multi-Stage (Production)** | `python:3.12` -> `python:3.12-slim` | `appuser` (non-root) | **`134 MB` (-88%)** | **`50.01 MB`** |

## Key Features
- **2-Stage Dockerfile:** Stage 1 compiles dependency wheels (`flask`, `gunicorn`); Stage 2 copies only built wheels into `python:3.12-slim` and removes temporary build artifacts.
- **Least-Privilege Runtime:** Creates and switches to non-root user `appuser` (`USER appuser`) before exposing port `5000`.
- **Private Amazon ECR:** Configured with `MUTABLE` tags, `scanOnPush=true`, and IAM-authenticated `docker push` (`:v1.0.0`).
- **Zero-Cost Teardown:** Deleted repository immediately after verification.

## Verification Evidence
1. **Local Multi-Stage Size Reduction:** `screenshots/01-image-size-comparison.png`
2. **ECR Authentication & Push Digest:** `screenshots/02-ecr-docker-push.png`
3. **AWS ECR Console Registry View:** `screenshots/03-ecr-console-scan.png`
