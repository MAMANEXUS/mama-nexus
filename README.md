# MAMA NEXUS — plataforma comercial

Marca principal MAMA NEXUS. Nome e identidade cromática do logótipo original preservados: azul-marinho, vermelho, dourado e branco.

## Funcionalidades
- Catálogo com pesquisa e filtros SPORT, TECH, FASHION, BUSINESS e MARKET.
- Pedido de cotação com produtos seleccionados.
- Sourcing internacional e fornecimento B2B.
- PostgreSQL para produtos, fornecedores, leads e auditoria.
- Área administrativa com autenticação e controlo de funções.

## Segurança base
Helmet/CSP, sessões PostgreSQL, cookies HttpOnly/SameSite e Secure em produção, bcrypt, regeneração de sessão, RBAC, CSRF e verificação de Origin em mutações administrativas, validação Zod, rate limiting, queries parametrizadas, auditoria e segredos via ambiente.

## Instalação
1. Node.js 20+ e PostgreSQL.
2. npm install
3. Copiar .env.example para .env e definir valores fortes.
4. Executar psql "$DATABASE_URL" -f db/schema.sql
5. Definir temporariamente ADMIN_EMAIL e ADMIN_PASSWORD (14+ caracteres), executar npm run admin:create e remover essas variáveis.
6. npm start

GitHub Pages sozinho não executa a API. Publicar frontend e API num alojamento Node com HTTPS e PostgreSQL privado/TLS. Configurar backups encriptados, monitorização, MFA, recuperação de palavra-passe, gestão de segredos, integrações oficiais e auditoria independente antes de processar dados reais.

A estratégia institucional combina personalização, compra e revenda, fornecimento institucional e canais digitais. China, Índia, Emirados Árabes Unidos e outros mercados são origens de sourcing a avaliar. Priorizar SPORT, TECH e BUSINESS; expandir FASHION e MARKET após validação de procura e margens. Verificar documentação, amostras, autenticidade, garantias, prazos, custo total posto em Angola, stock e fluxo de caixa.

Os artigos e imagens do catálogo são demonstrativos e não confirmam stock, preço ou fornecedor. Validar requisitos legais, fiscais, aduaneiros, garantias e protecção de dados em Angola antes do lançamento.

Nenhum sistema é 100% seguro. Esta é uma base técnica que ainda requer configuração, revisão e operação profissional.

## Marketplace multivendedor
Aplicar depois do schema inicial: `psql "$DATABASE_URL" -f db/migrations/002_marketplace.sql`.
- Clientes, fornecedores e afiliados têm contas separadas por função.
- Contas de fornecedor e afiliado ficam pendentes de aprovação.
- Fornecedores aprovados submetem produtos para revisão; a administração publica produtos.
- Catálogo público permite pesquisa, categorias e ordenação.
- Afiliados aprovados têm código/link, cliques e cálculo preliminar de comissão.
- Encomendas ficam em `pending_payment`; o stock é reservado durante 30 minutos e libertado automaticamente quando a encomenda expira sem pagamento. Não existe gateway de pagamento ligado.
- O modo claro/escuro guarda a preferência no navegador.
- As áreas de cliente, fornecedor e afiliado partilham navegação, rodapé e estilos responsivos em `portal.css`.
- Comissão inicial de afiliado: 5%, sujeita a termos comerciais aprovados.

Antes de produção: implementar pagamentos e webhooks assinados, estornos, liquidação de comissões, cálculo de frete/impostos, notificações, recuperação de palavra-passe, MFA, KYC, contratos e políticas, antifraude e auditoria de segurança. Encomendas pendentes não são vendas pagas.

### Marketplace API endpoints added
- `POST /api/auth/register`, `POST /api/auth/login`, `GET /api/auth/me`, `POST /api/auth/logout`.
- `GET /api/products`, `GET /api/seller/summary`, `POST /api/seller/products`.
- `GET /api/affiliate/summary`, `GET /r/:code` and `POST /api/orders`.
- Admin partner approvals: `GET /api/admin/seller-applications`, `GET /api/admin/affiliate-applications` and corresponding PATCH endpoints.
- Product moderation: `GET /api/admin/product-applications`, `PATCH /api/admin/products/:id/status`.

Apply database setup in order: `psql "$DATABASE_URL" -f db/schema.sql`, then `psql "$DATABASE_URL" -f db/migrations/002_marketplace.sql`, `psql "$DATABASE_URL" -f db/migrations/003_advertising.sql`, `psql "$DATABASE_URL" -f db/migrations/004_order_expiry.sql`, `psql "$DATABASE_URL" -f db/migrations/005_sales_automation.sql` and `psql "$DATABASE_URL" -f db/migrations/006_whatsapp_cloud_api.sql` and `psql "$DATABASE_URL" -f db/migrations/007_call_center_goals.sql`, then `psql "$DATABASE_URL" -f db/migrations/008_call_center_followups.sql`. Execute each migration only once, in this order, after making a verified database backup.


## Contactos institucionais
- **Marca:** MAMA NEXUS
- **Telefone:** +244 976 228 886 / +244 942 702 400
- **Morada:** Luanda, Av. Deolinda Rodrigues, Bairro Palanca, Rua O, Edifício Cavalo Branco, 2.º andar.
- **E-mail:** mamanexus636@gmail.com

## Gestor de publicidade e banners
- O painel `/admin.html` permite carregar imagens JPG, PNG e WebP até 4 MB, pré-visualizar, criar campanhas, escolher posição, definir destino, datas e activar/pausar/eliminar.
- Formatos recomendados: banner principal 1200×400 px; horizontal 1200×200 px; quadrado 600×600 px.
- Aplicar `db/migrations/003_advertising.sql` depois das migrações anteriores.
- Os ficheiros são guardados na pasta local `uploads/`. Em produção, usar volume persistente ou armazenamento de objectos (S3 compatível) com backup; o disco efémero de algumas plataformas de alojamento não preserva uploads após reinícios/redeploys.
- A API pública só apresenta campanhas activas dentro do período definido. Upload e gestão exigem sessão administrativa, função owner/admin e token CSRF.


### Automação comercial e Call Center
- Aplicar `db/migrations/005_sales_automation.sql` depois de `db/migrations/004_order_expiry.sql`, e depois `db/migrations/006_whatsapp_cloud_api.sql`.
- O assistente pode apresentar produtos encontrados no catálogo com a imagem registada, preço e ligação à ficha. A conversa é orientada pelo contexto de cada produto; só comunica características existentes no catálogo.
- O botão **Quero ser contactado** abre um formulário para nome, telefone/WhatsApp, endereço opcional e horário preferido. O pedido só é registado com consentimento explícito.
- O back office apresenta a fila do Call Center, com estado da chamada, horário preferido e ligação para abrir WhatsApp quando o contacto é um número válido.
- Número de atendimento indicado: +244 935 728 000. A ligação abre uma conversa manual; o envio automático depende da configuração e validação da WhatsApp Business Platform / Cloud API.
- A conta WhatsApp normal não suporta a automação oficial. Para mensagens automáticas, templates e webhooks será necessário configurar WhatsApp Business Platform / Cloud API, conta Meta Business, número elegível, aplicação, token e URL de webhook. Guardar credenciais apenas como secrets no alojamento, nunca no repositório.
- Não recolher número de Bilhete de Identidade no primeiro contacto. Só recolher documentos numa fase posterior se houver necessidade legal/operacional validada e canal seguro.
- Fotografias, vídeos e testemunhos de compradores só podem ser publicados com consentimento verificável. Não usar imagens de catálogo como prova social nem gerar depoimentos falsos.
- Vídeos automáticos de produto ainda não estão integrados: o assistente pode usar imagens e descrições reais do catálogo, mas não deve prometer vídeos inexistentes.
- Os pedidos são guardados na base de dados. As migrações 005 e 006 são obrigatórias antes de activar o novo formulário, fila do Call Center e integração WhatsApp.

### Expiração de encomendas e reserva de stock
- Aplicar `db/migrations/004_order_expiry.sql` depois da migração 003. A migração `005_sales_automation.sql` deve ser aplicada em seguida.
- Cada encomenda pendente reserva stock por 30 minutos. O servidor verifica periodicamente encomendas expiradas, marca-as como canceladas e devolve as quantidades ao stock dentro de uma transacção PostgreSQL.
- Antes de ligar um gateway, implementar confirmação de pagamento idempotente e reconciliar pagamentos recebidos perto do prazo de expiração.


## Assistente de compras e apoio ao cliente
- O botão de conversa está disponível na página inicial e permite procurar ofertas no catálogo publicado e esclarecer dúvidas sobre a plataforma.
- A API pública `POST /api/assistant/chat` tem limite de 30 mensagens por hora e limita cada mensagem a 1.200 caracteres.
- Sem `OPENAI_API_KEY`, funciona em modo básico com pesquisa no catálogo e respostas a perguntas frequentes. Para respostas conversacionais com IA, definir `OPENAI_API_KEY` no ambiente privado do servidor e, opcionalmente, `OPENAI_MODEL` (predefinição: `gpt-6.3-astra`).
- A integração usa a Responses API do servidor (`https://api.openai.com/v1/responses`), com `store:false`. Nunca colocar a chave no JavaScript do navegador, no HTML ou no repositório.
- O assistente só pode afirmar preços e disponibilidade que constem do catálogo activo. A integração de IA requer chave válida e saldo/limites de API configurados na conta OpenAI.

### Metas e relatórios do Call Center
- O painel permite exportar o desempenho por operador em CSV para os períodos disponíveis.
- A administração pode definir metas mensais por operador para contactos atendidos e conversões; cada operador de vendas consulta apenas as próprias metas.
- Aplicar `db/migrations/007_call_center_goals.sql` depois das migrações 002 a 006 e após backup verificado.
- As metas e os indicadores são operacionais. “Conversão” significa lead marcado como ganho (`won`), não prova de pagamento recebido.


### Qualidade de atendimento e retornos
- O Call Center permite registar notas internas de até 500 caracteres por chamada, marcar chamadas sem resposta e agendar data/hora de retorno.
- Os retornos ficam associados ao pedido e ao histórico de alterações; a equipa deve consultar a fila e contactar o cliente no horário combinado.
- Aplicar `db/migrations/008_call_center_followups.sql` depois da migração 007. A migração adiciona `callback_at` e `call_notes`; fazer backup verificado antes de executar.
