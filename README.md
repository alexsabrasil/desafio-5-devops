# Desafio 5 - Treinamento DevOps - Aponti Academy | FAP 2026

Laboratório prático de DevOps utilizando Node.js, Docker, Terraform e LocalStack.

O objetivo deste desafio foi executar e validar uma API Node.js, realizar testes automatizados, containerizar a aplicação e provisionar uma infraestrutura AWS simulada utilizando Terraform e LocalStack.

## Tecnologias utilizadas

- Node.js
- Express
- Jest
- ESLint
- Docker
- Terraform
- LocalStack
- Git
- GitHub

## Estrutura do projeto

```text
desafio-5-devops/
├── src/
│   ├── controllers/
│   ├── routes/
│   ├── app.js
│   └── server.js
├── tests/
├── terraform/
│   └── main.tf
├── Dockerfile
├── .dockerignore
├── .gitignore
├── package.json
└── package-lock.json
```

## 1. Instalação das dependências
```text
npm install
```
### Resultado
- 443 pacotes instalados
- 0 vulnerabilidades encontradas

## 2. Testes automatizados
```text
npm test
```
### Resultado obtido:
```text
Test Suites: 2 passed, 2 total
Tests:       8 passed, 8 total
```

## 3. Análise com ESLint
```text
npm testrun lint
```

### Resultado:
- 0 erros
- 1 warning relacionado ao uso de ```console```

## 4. Execução local da API
```text
$env:PORT=3006
npm start
```
### Endpoint de status:
```text
http://localhost:3006/api/status
```
### Resposta:
```text
{
  "status": "ok",
  "message": "API is running"
}
```
## 5. Testes da API
### Consultar usuários
```text
Invoke-RestMethod http://localhost:3006/api/users
```
### Criar usuário
```text
$body = @{
  name  = "Teste DevOps"
  email = "teste@devops.local"
} | ConvertTo-Json

Invoke-RestMethod `
  -Uri http://localhost:3006/api/users `
  -Method Post `
  -ContentType "application/json" `
  -Body $body
```

### Atualizar usuário
```text
$body = @{
  name  = "Teste DevOps Atualizado"
  email = "teste@devops.local"
} | ConvertTo-Json

Invoke-RestMethod `
  -Uri http://localhost:3006/api/users/1 `
  -Method Put `
  -ContentType "application/json" `
  -Body $body
```

### Remover usuário
```text
Invoke-RestMethod `
  -Uri http://localhost:3006/api/users/1 `
  -Method Delete
```

## 6. Docker
### Foi criado um ```Dockerfile``` para containerização da API.

### Build da imagem
```text
docker build -t desafio5-api:latest .
```

### Executar o container
```text
docker run -d 
  --name desafio5-api-container 
  -p 3006:3000 
  desafio5-api:latest
```
### Verificar o container
 ```text
docker ps
 ```
## 7. Terraform e LocalStack
### O LocalStack foi utilizado para simular serviços AWS localmente, evitando a necessidade de provisionar recursos em uma conta AWS real.

### O Terraform foi configurado para utilizar o endpoint local do serviço EC2.

### Inicialização
```text
cd terraform
terraform init
```

### Formatação
```text
terraform fmt
```

### Validação
```text
terraform validate
```

### Planejamento
```text
terraform plan
```

### Provisionamento
```text
terraform aplly
```

## 8. Automação com User Data

### O recurso EC2 recebeu um user_data para representar a automação executada durante a inicialização do servidor.

### A automação contempla:
1. Atualização dos pacotes Linux.
2. Instalação do Node.js e npm.
3. Criação dos diretórios da aplicação.
4. Injeção dos arquivos locais utilizando a função file() do Terraform.
5. Instalação das dependências.
6. Inicialização da aplicação em segundo plano.

### Foi configrado hcl
```text
user_data_replace_on_change = true
```

## 9. Verificação do estado do Terraform

### Os recursos gerenciados foram consultados com:
```text
terraform state list
terraform plan
```
## Resultado do treinamento

### O desafio permitiu praticar um fluxo DevOps envolvendo:

- Execução e validação de uma API Node.js;
- Testes automatizados;
- Análise estática com ESLint;
- Operações CRUD;
- Criação de imagem e container Docker;
- Configuração de infraestrutura como código;
- Provisionamento de recursos AWS simulados no LocalStack;
- Gerenciamento de estado com Terraform;
- Automação de inicialização utilizando user_data;
- Versionamento com Git e publicação no GitHub.

### Observação:
- O LocalStack foi utilizado como ambiente de simulação dos serviços AWS. A instância EC2 representa um recurso AWS emulado e não uma máquina virtual Linux real executada na AWS.

### Autora
Alê Tavares

### Professor
Bruno Álexy 
