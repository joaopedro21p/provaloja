# Loja Web — E-commerce com PostgreSQL, Filters, Listeners e Codespaces

**Aluno:** João Pedro
**Disciplina:** Programação para Web I — IFTO

## Descrição

Loja virtual em Java Web (Servlets, JSP/JSTL, MVC) com persistência em PostgreSQL via JDBC/DAO.
O usuário faz login, navega pelos produtos, monta o carrinho (na sessão) e fecha o pedido, que é gravado
em uma única transação (`pedido` + `pedido_item`).

- **Filters:** `EncodingFilter` (UTF-8) → `AutenticacaoFilter` (protege as rotas) → Servlet, com a ordem definida no `web.xml`.
- **Listeners:** `AplicacaoListener` (registra `inicioAplicacao` e testa a conexão com o banco) e
  `SessaoListener` (mantém `sessoesAtivas` com `AtomicInteger`, seguro para concorrência).
- **Sessão:** `usuarioLogado` e `carrinho`.

## Executar no GitHub Codespaces

1. No repositório, clique em **Code → Codespaces → Create codespace on main**.
2. Aguarde o ambiente subir: o PostgreSQL inicia junto (as tabelas e os dados são criados pelo `db/init.sql`)
   e o script `scripts/run.sh` compila o projeto, instala o Tomcat 11 e inicia a aplicação.
   Acompanhe com `tail -f /tmp/loja.log` (na primeira vez demora alguns minutos).
3. Caso queira compilar manualmente ou der não iniciar automaticamente `bash scripts/run.sh`
4. Abra a aba **PORTAS**, localize a porta **8080** e abra o endereço no navegador.
5. Para o professor acessar: na aba **PORTAS**, clique com o botão direito na porta 8080 →
   **Visibilidade da porta → Public**.

Se precisar reiniciar a aplicação manualmente: `bash scripts/run.sh`.

### Executar localmente (opcional)

```bash
docker compose up -d          # PostgreSQL em localhost:5432
```

Depois, publique o projeto em um Tomcat 11 (por exemplo, pelo IntelliJ). Para recriar o banco do zero:
`docker compose down -v && docker compose up -d`.

## Credenciais de teste

| E-mail | Senha | Situação |
|---|---|---|
| carlos@email.com | 123456 | ativo |
| ana@email.com | 123456 | ativo |
| inativo@email.com | 123456 | inativo (login deve falhar) |

## Endpoints principais

| Rota | Método | Acesso | Descrição |
|---|---|---|---|
| `/` | GET | público | Página inicial |
| `/login` | GET / POST | público | Formulário e autenticação |
| `/logout` | POST | logado | Invalida a sessão |
| `/assets/*` | GET | público | CSS e recursos estáticos |
| `/produtos` | GET | protegido | Lista de produtos do banco (com busca) |
| `/carrinho` | GET / POST | protegido | Ver carrinho; adicionar, aumentar, diminuir, remover e esvaziar |
| `/checkout` | GET | protegido | Revisão do pedido |
| `/pedidos` | GET / POST | protegido | GET: meus pedidos; POST: confirma o pedido |

## Como testar o fechamento do pedido

1. Acesse `/login` e entre com `carlos@email.com` / `123456`.
2. Em **Produtos**, clique em **Adicionar ao carrinho** em um ou mais itens.
3. Em **Carrinho**, clique em **Finalizar compra** (`GET /checkout`).
4. Confira cliente, itens, quantidades, subtotais e total e clique em **Confirmar pedido** (`POST /pedidos`).
5. A tela **Meus pedidos** mostra a confirmação e o carrinho fica vazio.
6. Para conferir no banco (no terminal do Codespaces):


Instalar  pacote cliente do PostgreSQL para consultar: 
```sudo apt-get update && sudo apt-get install -y postgresql-client```

```bash
psql -h localhost -U loja -d loja -c "SELECT * FROM pedido;" -c "SELECT * FROM pedido_item;"
```

(senha: `loja123`; se o `psql` não estiver instalado, use `docker exec -it loja-postgres psql -U loja -d loja` no ambiente local.)

### Teste de proteção

Sem estar logado (ou em janela anônima), acesse `/produtos`, `/carrinho`, `/checkout` ou `/pedidos`:
a aplicação redireciona para `/login`. Já `/`, `/login` e `/assets/css/style.css` continuam acessíveis.
