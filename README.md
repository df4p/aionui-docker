# aionui-docker

Configuracao de deploy do AionUi WebUI (binario web-cli oficial, sem Electron) no Dokploy s0.df4p.com.

- Imagem: build a partir do tarball oficial pinado em `v2.1.47-final` (com verificacao sha256)
- Dados: bind `/opt/volumes/aion` -> `/data`
- Workspaces: bind `/opt/shared/workspaces` (rw)
- Porta interna: 3000 (expose, roteada pelo Traefik via dokploy-network)
- Auth: senha admin inicial gerada no primeiro boot (log do container); trocar apos o primeiro login
