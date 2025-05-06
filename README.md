# API de Gerenciamento de Tarefas

Uma API REST versionada desenvolvida em Ruby on Rails 7 para gerenciamento de projetos e tarefas.

## Tecnologias Utilizadas

- Ruby on Rails 7
- PostgreSQL
- JWT (JSON Web Token) para autenticação
- Active Model Serializers
- Dotenv Rails
- API Versionamento (URL e header-based)

## Estrutura do Banco de Dados

### Usuário (User)

- email: string
- password: string (armazenado como digest)
- has_many: projects
- has_many: tasks (através de projects)

### Projeto (Project)

- name: string (obrigatório, único)
- description: string
- start_date: datetime
- end_date: datetime
- status: string
- user_id: references
- has_many: tasks
- belongs_to: user

### Tarefa (Task)

- name: string
- percentage: float
- project_id: references
- user_id: references
- belongs_to: project
- belongs_to: user (opcional)

## Versionamento da API

Esta API utiliza versionamento para garantir a compatibilidade com diferentes clientes. Atualmente, temos a versão:

- **v1**: Versão inicial da API

### Formas de Versionamento

1. **Por URL** (Padrão):

   - Todas as rotas começam com `/api/v1/`
   - Exemplo: `GET /api/v1/projects`

2. **Por Header** (Opcional):
   - Use o cabeçalho `Accept` para especificar a versão
   - Exemplo: `Accept: application/vnd.taskmanagement.v1+json`

## Autenticação

A API utiliza JWT (JSON Web Token) para autenticação. Tokens são gerados durante o login e expiram após 1 hora.

Para acessar rotas protegidas, é necessário incluir o token no cabeçalho da requisição:

```
Authorization: Bearer [seu_token]
```

## Endpoints

### Autenticação

#### Registrar novo usuário

```
POST /api/v1/users/sign_up
```

Parâmetros:

- email: string
- password: string

#### Login

```
POST /api/v1/users/auth
```

Parâmetros:

- email: string
- password: string

Retorno:

- token: string (JWT)

### Projetos

#### Listar todos os projetos

```
GET /api/v1/projects
```

#### Obter detalhes de um projeto

```
GET /api/v1/projects/:id
```

#### Criar um novo projeto

```
POST /api/v1/projects
```

Parâmetros:

- name: string (obrigatório)
- description: string
- start_date: datetime
- end_date: datetime
- status: string

#### Atualizar um projeto

```
PATCH/PUT /api/v1/projects/:id
```

Parâmetros: (mesmos do criar)

#### Remover um projeto

```
DELETE /api/v1/projects/:id
```

### Tarefas

#### Listar todas as tarefas de um projeto

```
GET /api/v1/projects/:project_id/tasks
```

#### Obter detalhes de uma tarefa

```
GET /api/v1/projects/:project_id/tasks/:id
```

#### Criar uma nova tarefa

```
POST /api/v1/projects/:project_id/tasks
```

Parâmetros:

- name: string
- percentage: float
- user_id: integer

#### Atualizar uma tarefa

```
PATCH/PUT /api/v1/projects/:project_id/tasks/:id
```

Parâmetros: (mesmos do criar)

#### Remover uma tarefa

```
DELETE /api/v1/projects/:project_id/tasks/:id
```

## Serialização

### ProjectSerializer (V1)

Retorna:

- id
- name
- description
- start_date
- end_date
- status

### TaskSerializer (V1)

Retorna:

- id
- name (convertido para maiúsculas)
- percentage (como float)
- status (calculado com base no percentual de conclusão)
  - 0%: "pending"
  - 1-99%: "in_progress"
  - 100%: "done"
- user (objeto com id e email, se disponível)

## Versionamento da API

Esta API utiliza versionamento para garantir a compatibilidade com diferentes clientes. Atualmente, temos a versão:

- **v1**: Versão inicial da API

### Formas de Versionamento

1. **Por URL** (Padrão):

   - Todas as rotas começam com `/api/v1/`
   - Exemplo: `GET /api/v1/projects`

2. **Por Header** (Opcional):
   - Use o cabeçalho `Accept` para especificar a versão
   - Exemplo: `Accept: application/vnd.taskmanagement.v1+json`

### Benefícios do Versionamento

- Compatibilidade retroativa com clientes existentes
- Possibilidade de evolução da API sem quebrar integrações
- Organização clara da estrutura do código

### Como Lidar com Múltiplas Versões

Ao implementar novas versões da API:

1. Crie novos controllers e serializers no namespace adequado (ex: `Api::V2`)
2. Adicione as rotas correspondentes em `config/routes.rb`
3. Implemente as diferenças mantendo compatibilidade com versões anteriores
4. Atualize a documentação incluindo as mudanças entre versões

## Configuração do Ambiente

1. Clone o repositório
2. Execute `bundle install` para instalar as dependências
3. Configure o arquivo `.env` com sua chave secreta JWT:
   ```
   JWT_SECRET_KEY=sua_chave_secreta
   ```
4. Configure o banco de dados PostgreSQL no arquivo `config/database.yml`
5. Execute `rails db:create db:migrate` para criar o banco de dados
6. Inicie o servidor com `rails s`

## Exemplos de Uso

### Criando um usuário

```bash
curl -X POST http://localhost:3000/api/v1/users/sign_up \
  -H "Content-Type: application/json" \
  -d '{"email": "usuario@exemplo.com", "password": "senha123"}'
```

### Fazendo login

```bash
curl -X POST http://localhost:3000/api/v1/users/auth \
  -H "Content-Type: application/json" \
  -d '{"email": "usuario@exemplo.com", "password": "senha123"}'
```

### Criando um projeto (autenticado)

```bash
curl -X POST http://localhost:3000/api/v1/projects \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer seu_token_jwt" \
  -d '{"project": {"name": "Novo Projeto", "description": "Descrição do projeto"}}'
```

### Usando o versionamento por header

```bash
curl -X GET http://localhost:3000/api/projects \
  -H "Accept: application/vnd.taskmanagement.v1+json" \
  -H "Authorization: Bearer seu_token_jwt"
```

### Adicionando uma tarefa a um projeto

```bash
curl -X POST http://localhost:3000/api/v1/projects/1/tasks \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer seu_token_jwt" \
  -d '{"task": {"name": "Nova Tarefa", "percentage": 0}}'
```

## 📄 Licença

Este projeto está licenciado sob a [MIT License](LICENSE).

## 📬 Contato

Para dúvidas ou sugestões, abra uma issue neste repositório ou entre em contato através de vulcanorjbr@gmail.com.
