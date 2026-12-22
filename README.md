# Show da Soja 2027 — V5
Protótipo Three.js + Vite + Supabase. Planta e 3D usam os mesmos dados. Layout esquemático baseado na V4; não é levantamento técnico. A vista 2D é uma câmera superior em perspectiva. Não inclui publicação separada, modelos agrícolas realistas, exportação gráfica ou presença de usuários. A colaboração usa controle otimista de revisão global: alterações concorrentes são rejeitadas e devem ser reaplicadas. Atualizações remotas podem substituir campos ainda não salvos no editor. O mapa online é público e mostra os dados salvos imediatamente; não inserir informações comerciais confidenciais.

## Local
Node 20+; `npm install`, `npm run dev`. Sem variáveis de ambiente funciona em demonstração local.

## Supabase
1. Crie projeto. Execute `supabase.sql` uma única vez no SQL Editor.
2. Authentication > Users: crie usuários com e-mail e senha. Desative cadastro público se desejado. Copie UUID e execute `insert into public.map_editors(user_id) values ('UUID');` para cada editor.
3. Copie URL e chave pública anon (nunca service_role) para `.env.local` usando `.env.example`.
4. Teste dois navegadores com contas autorizadas, salvamento, união, separação e conflito. O backup V4 pode ser importado no painel. Logotipos PNG/JPEG são guardados no JSON, até 300 KB por upload; para produção recomenda-se Storage.

## Vercel
1. Envie os arquivos desta pasta ao GitHub (incluindo .gitignore, sem .env.local).
2. Importe o repositório na Vercel, preset Vite, build `npm run build`, output `dist`.
3. Adicione as duas variáveis VITE_ no painel Environment Variables e faça deploy. Use plano adequado a uso comercial.
4. Configure domínio em Settings > Domains. Configure DNS conforme instruções da Vercel.

## Validação antes de publicar
Conferir geometria e nomes, permissões RLS, acesso anônimo somente leitura, concorrência, desempenho móvel, backups e restauração. Não há deploy ou teste de integração realizado nesta entrega.
