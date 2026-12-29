# Integração Twitch e Streamer.bot

## Arquitetura
- O browser apresenta o catálogo e chama apenas endpoints do backend.
- OAuth Twitch acontece no servidor; o client secret nunca chega ao browser.
- O backend valida a identidade Twitch e cria/atualiza `profiles` e `wallets`.
- O backend é a única camada autorizada a creditar ou debitar saldo.
- Streamer.bot/EventSub envia eventos ao backend por ligação autenticada.

## Visualização elegível
A Twitch não oferece um endpoint público simples que devolva uma lista universal de espectadores e minutos vistos para qualquer site externo. Para evitar créditos falsos, o sistema só deve creditar quando existir um evento de presença/atividade validado e suportado pela integração instalada. A regra sugerida é 10 créditos por 5 minutos elegíveis; o contador e os limites ficam no servidor.

## Antes de ativar
- Definir URL pública HTTPS e redirect URI.
- Criar app Twitch e guardar segredo apenas no servidor.
- Criar projeto Supabase e executar `database/schema.sql`.
- Configurar Streamer.bot no PC do streamer e confirmar que os eventos recebidos identificam utilizadores de forma fiável.
- Testar duplicados, reconexões, contas falsas e limites antes de atribuir créditos reais.

## Estado
A demonstração atual ainda não autentica, não atribui créditos, não guarda encomendas e não está publicada. Este documento descreve a integração necessária; não afirma que já está ligada.
