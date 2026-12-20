# SHORTLOOP

Short-form video and creator rewards platform. The application source is in `SHORTLOOP_source_clean.zip` and is extracted by the root Dockerfile during the Railway build.

## Deployment

Railway builds the root `Dockerfile`. At container startup it runs `alembic upgrade head` before starting FastAPI. Configure production variables in the hosting dashboard; never commit `.env` or credentials.

Required variables:
- `APP_ENV=production`
- `DATABASE_URL` (PostgreSQL URL)
- `SESSION_SIGNING_SECRET` (unique random value, at least 40 characters)
- `SECURE_COOKIES=true`
- `SHORTLOOP_BOOTSTRAP_ADMIN_EMAIL` and `SHORTLOOP_BOOTSTRAP_ADMIN_PASSWORD` (set securely in hosting dashboard)

Media uploads require private S3-compatible storage for production. Configure `S3_BUCKET`, `AWS_REGION`, `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, and `S3_ENDPOINT_URL` as provider secrets. Payment, email, Google OAuth, phone OTP and payout integrations remain disabled until approved providers are implemented and configured.

## Source contents

Extract `SHORTLOOP_source_clean.zip` and follow `shortloop/README.md`. The release archive excludes local databases, environment files, test caches, and generated media.
