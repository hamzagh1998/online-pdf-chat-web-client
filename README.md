# online-pdf-chat-web-client

Vite/React frontend for the online PDF chat app.

## Local development

```bash
npm ci
npm run dev
```

## Production endpoint config

The production frontend is built with:

- `VITE_REACT_APP_API_BASE_PROD_URL=http://vps-23dedd20.vps.ovh.net:4000`
- `VITE_REACT_APP_WS_BASE_PROD_URL=ws://vps-23dedd20.vps.ovh.net:4000/conversation/messages`

## Docker

This repo builds into a static Nginx image for the VPS deployment stack.

```bash
docker build \
  --build-arg VITE_REACT_APP_API_BASE_PROD_URL=http://vps-23dedd20.vps.ovh.net:4000 \
  --build-arg VITE_REACT_APP_WS_BASE_PROD_URL=ws://vps-23dedd20.vps.ovh.net:4000/conversation/messages \
  -t online-pdf-chat-web-client .
```

## GitHub Actions deployment

This repo deploys the client service on pushes to `main`.

Required GitHub repository secrets:

- `VPS_HOST`
- `VPS_USER`
- `VPS_SSH_KEY`
- `VPS_PORT` (optional, defaults to `22`)
- `SERVER_REPO_DIR` (example: `/home/anby/apps/online-pdf-chat-web-server`)
- `CLIENT_REPO_DIR` (example: `/home/anby/apps/online-pdf-chat-web-client`)
