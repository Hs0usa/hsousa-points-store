# HSOUSA Points Store — fase 3

## O que já está preparado
- Front-end responsivo em `index.html` (demonstração visual).
- Política inicial de créditos em `POINTS-POLICY.md`.
- Esquema SQL para utilizadores, carteira, movimentos, catálogo e resgates em `database/schema.sql`.
- Modelo de variáveis de ambiente em `.env.example`.
- Plano de integração Twitch/Streamer.bot em `INTEGRATION.md`.

## Importante
Este pacote ainda NÃO é uma loja online publicada nem uma integração ativa. O login Twitch, os saldos e os resgates só ficam reais depois de configurar um backend, uma base de dados e credenciais OAuth. Nunca coloques `TWITCH_CLIENT_SECRET` no HTML ou num repositório público.

## Próximos passos técnicos
1. Criar uma aplicação em https://dev.twitch.tv/console/apps e configurar o redirect URI do domínio final.
2. Criar projeto Supabase e executar `database/schema.sql` no SQL Editor.
3. Configurar as variáveis de ambiente do backend a partir de `.env.example`.
4. Implementar OAuth no servidor e validar tokens no backend.
5. Ligar Streamer.bot via WebSocket/EventSub para receber eventos autorizados. Não atribuir créditos apenas por abrir o site; a presença/atividade deve ser confirmada por uma fonte fiável.
6. Publicar frontend e backend num alojamento com HTTPS.

## Política proposta
- 10 créditos por cada bloco de 5 minutos de visualização confirmada (120/h), como regra própria inspirada na progressão da Twitch; não é uma cópia nem saldo oficial de Channel Points.
- Bónus de 50 créditos por sessão de 15 minutos de atividade elegível, com limite e prevenção de abuso definidos no backend.
- Seguir/raid/subscrição não dão créditos automaticamente nesta versão; podem ser adicionados depois, com regras explícitas e eventos validados.
- Todos os movimentos são registados no ledger; o saldo nunca é editado diretamente pelo browser.
