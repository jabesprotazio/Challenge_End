# 🎬 Cinema QA Automation

## 📖 Sobre

Automação de testes para o Cinema App usando Robot Framework. 
Combina **testes de interface** (login, filmes) com **validações de API** 
para garantir qualidade tanto no front-end quanto no back-end.

## 🚀 Abordagem

- **🌐 UI Tests** - Experiência do usuário final
- **🔌 API Tests** - Consumo e validação de endpoints  
- **🏗️ Híbrido** - Integração entre front-end e back-end

## 🚀 Como Executar

### Pré-requisitos
- Python 3.8+
- Node.js
- Google Chrome/Firefox

### Passos
1. Clone o repositório
2. Instale dependências: `pip install -r requirements.txt`
3. Execute back-end: `cd cinema-challenge-end && npm run dev`
4. Execute front-end: `cd cinema-challenge-front && npm run dev`  
5. Execute testes: `robot tests/ui/`

## 📁 Estrutura do Projeto

### 🏗️ Page Object Pattern

**Cada página da aplicação tem seu "especialista" (Page Object) que contém:**
- **📍 Seletores** dos elementos (campos, botões)
- **🔧 Keywords** com ações específicas da página  
- **✅ Validações** do comportamento esperado

**Vantagens:**
Se a interface mudar:
Antes: ❌ Alterar em 10 testes diferentes
Agora: ✅ Alterar em 1 Page Object apenas

Separação de Responsabilidades:
Testes: O "QUE" testar (cenários de negócio)
Page Objects: O "COMO" testar (implementação técnica)

text

**Fluxo:**
🧪 TESTE (user_login.robot) 🛠️ PAGE OBJECT (LoginPage.resource)
│ │
├── "Faça login" ├── Sabe ONDE estão os campos
├── "Verifique erro" ├── Sabe COMO preencher dados
└── "Valide sucesso" └── Sabe O QUE verificar

text

## 🧪 Testes Implementados

### ✅ Funcionando
- **Autenticação** - Login (sucesso e falha)
- **Gerenciamento de Filmes** - Listagem e validação

### ❌ Bloqueados por Issues
- **Sessões** - Issue #007 (API retorna 400)
- **Reservas** - Issue #008 (Depende de sessões)

## 🐞 Issues Identificadas

[#007] - Erro 400 ao cadastrar sessão  
[#008] - Falha ao criar reserva (sem sessões)
[#006] - Atualização de senha indisponível
