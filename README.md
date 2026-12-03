# MonolitoFinanceiro

Sistema financeiro desktop em **Delphi (VCL)** com banco **MySQL**, organizado em camadas (Model / View). Possui login com senha criptografada, cadastro de usuários, controle de caixa (entradas e saídas) e relatórios.

> Projeto de estudo e portfólio.

## Funcionalidades

- **Login** com validação de senha por hash **BCrypt** (a senha nunca é guardada em texto puro)
- **Bloqueio de usuários**: apenas usuários com status ativo (`A`) entram no sistema
- **Senha temporária**: usuários marcados com senha temporária são obrigados a definir uma nova senha no primeiro acesso
- **Cadastro de usuários** com pesquisa, inclusão, alteração e redefinição de senha
- **Caixa**: lançamento de entradas (`R`) e saídas (`D`), com filtro por tipo e pesquisa livre
- **Resumo do Caixa**: saldo inicial, total de entradas, total de saídas, saldo parcial e saldo final em um período escolhido
- **Relatórios** de usuários e de caixa (Fortes Report)
- Tela de **splash** e registro do último acesso (data e usuário) em arquivo de configuração

## Tecnologias

| Item | Uso |
|---|---|
| Delphi (VCL, Win32) | Aplicação desktop |
| FireDAC | Acesso ao MySQL |
| TClientDataSet + TDataSetProvider | Manipulação dos dados nas telas de cadastro |
| MySQL 8.0 | Banco de dados (`mydb`) |
| BCrypt (biblioteca Delphi) | Hash e verificação de senhas |
| [Fortes Report CE](https://github.com/fortesinformatica/fortesreport-ce) | Relatórios |
| Docker | Servidor MySQL local (opcional, recomendado) |

## Estrutura do projeto

```
MonolitoFinanceiro/
├── MonolitoFinanceiro.dpr          # Arquivo principal do projeto
├── bin/
│   └── MonolitoFinanceiro.cfg.txt  # Configuração local (NÃO versionar)
└── src/
    ├── Model/                      # Data modules e regras de acesso a dados
    │   ├── ...Model.Conexao        # Conexão FireDAC (lê o arquivo de configuração)
    │   ├── ...Model.Usuarios       # Login, senha, cadastro de usuários
    │   ├── ...Model.Caixa          # Lançamentos e totais do caixa
    │   ├── ...Model.Sistema        # Leitura/gravação do .cfg.txt (último acesso)
    │   └── Entidades/              # Classes de domínio (Usuario, CaixaResumo)
    ├── View/                       # Telas (Login, Principal, Usuarios, Caixa...)
    │   └── Relatorios/             # Relatórios de usuários e de caixa
    └── Util/                       # Funções utilitárias
```

## Banco de dados

O sistema usa o schema **`mydb`** com duas tabelas:

### `usuarios`

| Coluna | Tipo | Descrição |
|---|---|---|
| `id_usuario` | `INT`, PK, auto incremento | Identificador |
| `nome_usuario` | `VARCHAR(20)` | Nome |
| `login` | `VARCHAR(20)` | Login de acesso |
| `status` | `CHAR(1)` | `A` = ativo; qualquer outro valor bloqueia o acesso |
| `data_cadastro_usuario` | `DATE` | Data de cadastro |
| `senha` | `VARCHAR(65)` | Hash BCrypt da senha |
| `senha_temporaria` | `CHAR(1)` | `S` = precisa redefinir a senha no próximo login |

### `caixa`

| Coluna | Tipo | Descrição |
|---|---|---|
| `id_caixa` | `INT`, PK, auto incremento | Identificador |
| `numero_doc` | `VARCHAR(20)` | Número do documento |
| `descricao` | `VARCHAR(200)` | Descrição do lançamento |
| `valor` | `DECIMAL(18,5)` | Valor |
| `tipo` | `CHAR(1)` | `R` = entrada, `D` = saída |
| `data_cadastro_caixa` | `DATE` | Data do lançamento |

### Script de criação

```sql
CREATE DATABASE IF NOT EXISTS mydb CHARACTER SET utf8 COLLATE utf8_general_ci;
USE mydb;

CREATE TABLE usuarios (
  id_usuario int NOT NULL AUTO_INCREMENT,
  nome_usuario varchar(20) NOT NULL,
  login varchar(20) NOT NULL,
  status char(1) NOT NULL,
  data_cadastro_usuario date NOT NULL,
  senha varchar(65) DEFAULT NULL,
  senha_temporaria char(1) DEFAULT NULL,
  PRIMARY KEY (id_usuario)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

CREATE TABLE caixa (
  id_caixa int NOT NULL AUTO_INCREMENT,
  numero_doc varchar(20) NOT NULL,
  descricao varchar(200) NOT NULL,
  valor decimal(18,5) NOT NULL,
  tipo char(1) NOT NULL,
  data_cadastro_caixa date NOT NULL,
  PRIMARY KEY (id_caixa)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
```

### Primeiro usuário

Com o banco vazio não existe ninguém para fazer login. Crie um usuário inicial com **senha temporária**, assim o sistema obriga você a trocá-la no primeiro acesso:

```sql
INSERT INTO usuarios
  (nome_usuario, login, status, data_cadastro_usuario, senha, senha_temporaria)
VALUES
  ('admin', 'admin', 'A', CURDATE(),
   '$2b$12$H96Gg5xoQ9CI3Q.dpdVkhuVWjJHvNwjqqWaeFgmEFEfSCLpCYcVMq', 'S');
```

Login: `admin` · Senha inicial: `Trocar@123` (troque imediatamente).

## Como executar

### 1. Subir o MySQL com Docker

```bash
docker run --name mysql-monolito \
  -e MYSQL_ROOT_PASSWORD=SUA_SENHA \
  -e MYSQL_DATABASE=mydb \
  -p 3307:3306 \
  -v monolito_dados:/var/lib/mysql \
  -d mysql:8.0
```

- A porta **3307** do computador aponta para a 3306 do container, para não conflitar com um MySQL já instalado.
- O volume `monolito_dados` mantém os dados mesmo se o container for apagado.
- Depois, rode o script de criação das tabelas (e o do primeiro usuário) em uma ferramenta como o DBeaver, conectando em `127.0.0.1:3307`.

### 2. Configurar a conexão

A aplicação lê os parâmetros do banco do arquivo **`MonolitoFinanceiro.cfg.txt`**, que fica ao lado do executável (pasta `bin`). Crie o arquivo com este conteúdo:

```ini
[Banco de Dados]
DriverID=MySQL
Server=127.0.0.1
Port=3307
Database=mydb
User_Name=root
Password=SUA_SENHA
```

> **Importante:** os parâmetros definidos no componente `TFDConnection` do `.dfm` são apagados na inicialização (`Params.Clear`). Valem **somente** os do arquivo `.cfg.txt`. Se ele não existir, a aplicação para com o erro "Arquivo de configuração não encontrado".

O arquivo também guarda a seção `[ACESSO]` (data e usuário do último acesso), gravada automaticamente.

### 3. Dependências do Delphi

Baixe e adicione ao *Library Path* (ou ao *Unit Search Path* do projeto):

- a biblioteca **BCrypt** para Delphi
- o **Fortes Report CE**

> O `.dproj` traz caminhos absolutos da máquina de desenvolvimento nessas duas dependências. Ajuste-os para os caminhos da sua máquina em **Project → Options → Building → Delphi Compiler → Search path**.

### 4. Compilar e rodar
Abra `MonolitoFinanceiro.dproj`, compile (plataforma **Win32**) e execute. O driver do FireDAC precisa de uma `libmysql.dll` compatível com o MySQL 8 e com a **mesma arquitetura** (32 ou 64 bits) do executável.


## Segurança

- Senhas são armazenadas com **BCrypt** (custo 12). Nunca em texto puro.
- Não versione o `MonolitoFinanceiro.cfg.txt`: ele contém a senha do banco. Adicione ao `.gitignore`:
  ```
  *.cfg.txt
  ```
- O exemplo acima usa `root` por simplicidade em ambiente local. Em um ambiente real, crie um usuário do MySQL com permissões restritas ao `mydb`.

## Autor

**Vinícius** — [GitHub](https://github.com/vinicincosta)
