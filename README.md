# mfa (privacyIDEA in Docker)
# Structure
- docker-compose.yml
- Dockerfile (adds curl to base image)
- scripts/tg_send.sh (ScriptSMSProvider sender)
- /opt/vpn-mfa/persistent (bind-mounted, NOT in git)

# Run
1) Copy `.env.example` -> `.env` and fill secrets
2) `docker compose up -d`
