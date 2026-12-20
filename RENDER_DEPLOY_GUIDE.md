# SHORTLOOP — Render preview deployment

This bundle creates a **temporary preview** using Render Free web service + Free Postgres in Singapore. Registration is disabled, video uploads are disabled, and it is for smoke testing only—not production or real user data.

## Files to add to the GitHub repository root

- `Dockerfile.render`
- `render.yaml`
- `SHORTLOOP_source_render_ready_v3.zip`

Do not upload this outer bundle ZIP. Extract it first, then upload the three files above. The original `Dockerfile` and old ZIP can remain; the Blueprint explicitly uses `Dockerfile.render` and the v3 archive.

## Deploy on Render

1. Open https://dashboard.render.com/blueprints.
2. Choose **New Blueprint Instance** (or **New + Blueprint**, depending on the dashboard layout).
3. Connect GitHub and select `rhaiden13/shortloop-platform`, branch `main`.
4. Render should detect `render.yaml` and show a web service and PostgreSQL database. Confirm both regions are Singapore and both plans are Free for this preview.
5. Render will prompt for `SHORTLOOP_BOOTSTRAP_ADMIN_EMAIL` and `SHORTLOOP_BOOTSTRAP_ADMIN_PASSWORD`. These are administrator credentials: have the responsible adult/project administrator set and manage them. Do not share them in chat or commit them to GitHub.
6. Review the plan and any billing notice, then apply/deploy.
7. Open the web service's **Events/Logs** and wait for the deployment to show Live. Check `https://<service>.onrender.com/api/health`; it should report database `connected`.

## Known preview limitations

- Free web services sleep after 15 minutes of inactivity and can take about a minute to wake.
- Free Render Postgres is time-limited (30 days, followed by a 14-day grace period before deletion). Do not store important data.
- Registration is disabled by `REGISTRATION_ENABLED=false`; keep it disabled until the platform is reviewed and ready for an adult-only launch.
- This preview deliberately has no S3-compatible media bucket configured. The production app returns HTTP 503 for video uploads until private S3-compatible storage is configured. Do not invite public creators or rely on uploaded media yet.
- Google login, OTP/email delivery, payments, KYC, and payouts remain unavailable. No real rewards or money transfers occur.
- Public launch, any paid resources, collection of real users' data, and financial/rewards operations need responsible adult oversight and appropriate legal/provider review.
