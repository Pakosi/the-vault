FROM node:24-alpine
WORKDIR /app
COPY vault-release.tar.gz.part* vault-release.sha256 /tmp/vault-release/
RUN cd /tmp/vault-release && cat vault-release.tar.gz.part* > vault-release.tar.gz && sha256sum -c vault-release.sha256 && tar -xzf vault-release.tar.gz -C /app && cd /app && rm -rf /tmp/vault-release && npm ci --omit=dev && mkdir /data && chown node:node /data
USER node
ENV PORT=5173 VAULT_DATA=/data
EXPOSE 5173
CMD ["node", "server.js"]
