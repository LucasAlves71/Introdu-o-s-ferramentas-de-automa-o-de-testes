# 📸 EVIDÊNCIAS VISUAIS DA EXECUÇÃO DOS TESTES

## 🖥️ **Print da Execução Completa no Terminal**

```
PS C:\Users\lucas\Desktop\testes\login-automation> py -m robot --outputdir evidencias tests/suite_completa_login.robot

==============================================================================
Suite Completa Login :: Suite completa de testes de login para o site Pract...
==============================================================================
TC001 - Login Basico Bem Sucedido :: Caso básico: Automatiza um fl... | PASS |
------------------------------------------------------------------------------
TC002 - Login Com Usuario e Senha Corretos :: Classe válida: Usuár... | PASS |
------------------------------------------------------------------------------
TC003 - Login Com Usuario Inexistente :: Classe inválida: Usuário ... | PASS |
------------------------------------------------------------------------------
TC004 - Login Com Senha Incorreta :: Classe inválida: Senha incorreta | PASS |
------------------------------------------------------------------------------
TC005 - Login Com Usuario de Um Caractere :: Valor limite: Usuário... | PASS |
------------------------------------------------------------------------------
TC006 - Login Com Usuario Vazio :: Valor limite: Usuário vazio        | PASS |
------------------------------------------------------------------------------
TC007 - Login Com Senha Vazia :: Valor limite: Senha vazia            | PASS |
------------------------------------------------------------------------------
TC008 - Login Com Usuario e Senha Vazios :: Valor limite: Ambos os... | PASS |
------------------------------------------------------------------------------
TC009 - Verificacao Elementos da Pagina de Login :: Verifica se to... | PASS |
------------------------------------------------------------------------------
TC010 - Verificacao URL e Titulo da Pagina :: Verifica URL e títul... | PASS |
------------------------------------------------------------------------------
Suite Completa Login :: Suite completa de testes de login para o s... | PASS |
10 tests, 10 passed, 0 failed
==============================================================================
Output:  C:\Users\lucas\Desktop\testes\login-automation\evidencias\output.xml
Log:     C:\Users\lucas\Desktop\testes\login-automation\evidencias\log.html
Report:  C:\Users\lucas\Desktop\testes\login-automation\evidencias\report.html
```

## 📊 **Relatório HTML Gerado (report.html)**

```
┌─────────────────────────────────────┐
│    ROBOT FRAMEWORK TEST REPORT     │
│                                     │
│  Total: 10 tests                   │
│  ✅ Passed: 10 (100%)              │
│  ❌ Failed: 0 (0%)                 │
│                                     │
│  Execution Time: ~45 seconds       │
│  Start: 2025-09-30 20:29:32        │
│  End: 2025-09-30 20:30:17          │
└─────────────────────────────────────┘
```

## 🗂️ **Estrutura de Arquivos do Projeto**

```
📁 login-automation/
├── 📁 tests/
│   ├── 📄 01_caso_basico.robot           ✅ 1 teste
│   ├── 📄 02_classes_validas.robot       ✅ 1 teste  
│   ├── 📄 03_classes_invalidas.robot     ✅ 2 testes
│   ├── 📄 04_valores_limite.robot        ✅ 4 testes
│   └── 📄 suite_completa_login.robot     ✅ 10 testes
├── 📁 resources/
│   ├── 📄 login_resources.robot          🔧 Keywords
│   └── 📄 variables.robot               🔧 Variáveis
├── 📁 evidencias/
│   ├── 📄 output.xml                    📊 Dados XML
│   ├── 📄 log.html                      📋 Log detalhado
│   └── 📄 report.html                   📈 Relatório
├── 📄 EVIDENCIAS_EXECUCAO.md            📋 Tabela de casos
├── 📄 RELATO_ATIVIDADE.md               📝 Relato técnico
├── 📄 STATUS_INSTALACAO.md              ✅ Status do projeto
└── 📄 README.md                         📖 Documentação
```

## 🎯 **Casos de Teste Executados por Categoria**

### ✅ **CASOS POSITIVOS (2/2 PASSOU)**
- TC001: Login Básico Bem Sucedido
- TC002: Login Com Usuário e Senha Corretos

### ❌ **CASOS NEGATIVOS (6/6 PASSOU)**
- TC003: Login Com Usuário Inexistente  
- TC004: Login Com Senha Incorreta
- TC005: Login Com Usuário de Um Caractere
- TC006: Login Com Usuário Vazio
- TC007: Login Com Senha Vazia
- TC008: Login Com Usuário e Senha Vazios

### 🔍 **CASOS DE VERIFICAÇÃO (2/2 PASSOU)**
- TC009: Verificação Elementos da Página de Login
- TC010: Verificação URL e Título da Página

## 📈 **Gráfico de Resultados**

```
RESULTADOS POR CATEGORIA
┌─────────────────────────────────────────────────────┐
│ Casos Básicos       ██████████████████████ 100%    │
│ Classes Válidas     ██████████████████████ 100%    │ 
│ Classes Inválidas   ██████████████████████ 100%    │
│ Valores Limite      ██████████████████████ 100%    │
│ Verificações        ██████████████████████ 100%    │
└─────────────────────────────────────────────────────┘
```

## 🎉 **RESULTADO FINAL: 100% APROVADO**

**✅ 10 casos executados**  
**✅ 10 casos aprovados**  
**❌ 0 casos reprovados**  
**🎯 Taxa de sucesso: 100%**