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


## Instalação

### Instalação Manual
```bash
# 1. Instalar dependências
py -m pip install -r requirements.txt

# 2. Verificar instalação
robot --version
# ou se necessário:
py -m robot --version
```

##  Execução dos Testes

### Comandos Básicos
```bash
# Executar todos os testes
robot tests/

# Executar suite completa
robot tests/suite_completa_login.robot

# Executar caso básico
robot tests/01_caso_basico.robot
```

##  Casos de Teste Implementados

###  Caso Básico (TC001)
- **TC001**: Login bem-sucedido com credenciais válidas
- **Verificações**: URL de sucesso, mensagem de congratulações, botão logout

###  Classes Válidas (TC002)
- **TC002**: Usuário correto + senha correta
- **Verificações**: Login realizado com sucesso

###  Classes Inválidas (TC003-TC004)
- **TC003**: Usuário inexistente
- **TC004**: Senha incorreta
- **Verificações**: Mensagens de erro apropriadas

###  Valores Limite (TC005-TC008)
- **TC005**: Usuário com apenas 1 caractere
- **TC006**: Usuário vazio
- **TC007**: Senha vazia
- **TC008**: Ambos os campos vazios
- **Verificações**: Mensagens de erro para cada cenário

###  Casos Adicionais (TC009-TC010)
- **TC009**: Verificação de elementos da página
- **TC010**: Verificação de URL e título
