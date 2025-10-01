# Projeto de Automação de Testes - Login Practice Test Automation

Este projeto contém uma suite completa de testes automatizados para o site de prática de login usando Robot Framework e SeleniumLibrary.

## 🎯 Site Testado
- **URL**: https://practicetestautomation.com/practice-test-login/
- **Credenciais válidas**: 
  - Usuário: `student`
  - Senha: `Password123`

## 📁 Estrutura do Projeto
```
login-automation/
├── tests/                           # Arquivos de teste
│   ├── 01_caso_basico.robot         # Caso básico de login
│   ├── 02_classes_validas.robot     # Testes de classes válidas
│   ├── 03_classes_invalidas.robot   # Testes de classes inválidas
│   ├── 04_valores_limite.robot      # Testes de valores limite
│   └── suite_completa_login.robot   # Suite completa com todos os casos
├── resources/                       # Recursos, keywords e variáveis
│   ├── login_resources.robot        # Keywords e configurações principais
│   └── variables.robot              # Variáveis de ambiente e configuração
├── requirements.txt                 # Dependências Python
├── setup.ps1                       # Script de configuração automática
├── comandos_execucao.txt           # Exemplos de comandos para execução
└── README.md                       # Esta documentação
```

## 🔧 Pré-requisitos

1. **Python 3.7+** instalado com pip
2. **Chrome** ou **Firefox** browser instalado
3. **ChromeDriver** ou **GeckoDriver** (instalado automaticamente via webdriver-manager)

## ⚙️ Instalação

### Opção 1: Instalação Automática (Recomendada)
```powershell
# Execute no PowerShell (como administrador recomendado)
.\setup.ps1
```

### Opção 2: Instalação Manual
```bash
# 1. Instalar dependências
py -m pip install -r requirements.txt

# 2. Verificar instalação
robot --version
# ou se necessário:
py -m robot --version
```

## 🚀 Execução dos Testes

### Comandos Básicos
```bash
# Executar todos os testes
robot tests/

# Executar suite completa
robot tests/suite_completa_login.robot

# Executar caso básico
robot tests/01_caso_basico.robot
```

### Execução por Tags
```bash
# Apenas testes positivos
robot --include positivo tests/

# Apenas testes negativos
robot --include negativo tests/

# Apenas casos básicos
robot --include basico tests/

# Apenas valores limite
robot --include valor_limite tests/
```

### Execução com Relatórios Customizados
```bash
# Com diretório de saída personalizado
robot --outputdir results --reporttitle "Teste Login" tests/suite_completa_login.robot

# Modo headless (sem interface gráfica)
robot --variable BROWSER:headlesschrome tests/
```

## 📋 Casos de Teste Implementados

### 🟢 Caso Básico (TC001)
- **TC001**: Login bem-sucedido com credenciais válidas
- **Verificações**: URL de sucesso, mensagem de congratulações, botão logout

### 🟢 Classes Válidas (TC002)
- **TC002**: Usuário correto + senha correta
- **Verificações**: Login realizado com sucesso

### 🔴 Classes Inválidas (TC003-TC004)
- **TC003**: Usuário inexistente
- **TC004**: Senha incorreta
- **Verificações**: Mensagens de erro apropriadas

### ⚠️ Valores Limite (TC005-TC008)
- **TC005**: Usuário com apenas 1 caractere
- **TC006**: Usuário vazio
- **TC007**: Senha vazia
- **TC008**: Ambos os campos vazios
- **Verificações**: Mensagens de erro para cada cenário

### 🔍 Casos Adicionais (TC009-TC010)
- **TC009**: Verificação de elementos da página
- **TC010**: Verificação de URL e título

## ✅ Verificações Implementadas

### Para Entradas Válidas:
- ✓ Redirecionamento para página de sucesso
- ✓ URL contém `logged-in-successfully`
- ✓ Mensagem "Congratulations" visível
- ✓ Botão "Log out" presente

### Para Entradas Inválidas:
- ✓ Permanece na página de login
- ✓ Mensagem de erro específica exibida:
  - "Your username is invalid!" para usuário inválido
  - "Your password is invalid!" para senha inválida
- ✓ URL permanece inalterada

## 📊 Relatórios

Após a execução, os seguintes arquivos são gerados:
- `output.xml`: Dados detalhados da execução
- `log.html`: Log detalhado com capturas de tela
- `report.html`: Resumo executivo dos resultados

## 🏷️ Tags Utilizadas

- `basico`: Casos básicos de teste
- `positivo`: Testes com resultado esperado de sucesso
- `negativo`: Testes com resultado esperado de erro
- `classe_valida`: Testes de partição de equivalência válida
- `classe_invalida`: Testes de partição de equivalência inválida
- `valor_limite`: Testes de análise de valor limite
- `smoke`: Testes críticos básicos

## 🔧 Configurações Avançadas

### Diferentes Browsers
```bash
robot --variable BROWSER:firefox tests/
robot --variable BROWSER:edge tests/
robot --variable BROWSER:headlesschrome tests/
```

### Timeouts Customizados
```bash
robot --variable TIMEOUT_PADRAO:15 tests/
```

## 🐛 Solução de Problemas

### Python não encontrado
- Instale Python: https://www.python.org/downloads/
- Marque "Add Python to PATH" durante instalação

### Robot Framework não encontrado
```bash
py -m pip install --upgrade robotframework
```

### Problemas com WebDriver
```bash
py -m pip install --upgrade webdriver-manager
```

## 📝 Notas Técnicas

- **Framework**: Robot Framework 6.1.1
- **Biblioteca Web**: SeleniumLibrary 6.2.0
- **Gerenciamento WebDriver**: webdriver-manager 4.0.1
- **Padrão de Design**: Page Object Model com Keywords
- **Técnicas de Teste**: Particionamento de Equivalência e Análise de Valor Limite