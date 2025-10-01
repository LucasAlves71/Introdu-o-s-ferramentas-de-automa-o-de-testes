# 📋 TABELA DE CASOS DE TESTE - EVIDÊNCIAS DE EXECUÇÃO

## 📊 Resultados da Execução Completa
**Data da Execução**: 30 de setembro de 2025  
**Ferramenta**: Robot Framework + SeleniumLibrary  
**Total de Casos**: 10  
**Casos Aprovados**: ✅ 10 (100%)  
**Casos Reprovados**: ❌ 0 (0%)  

---

## 📋 Tabela Detalhada dos Casos de Teste

| ID | Classe/Valor Limite | Entrada | Resultado Esperado | Resultado Obtido | Status |
|----|--------------------|---------|-------------------|------------------|--------|
| **TC001** | **Caso Básico** | Usuário: `student`<br>Senha: `Password123` | Login bem-sucedido, redirecionamento para página de sucesso, exibição de mensagem "Congratulations" e botão "Log out" | ✅ Login realizado com sucesso<br>✅ URL contém "logged-in-successfully"<br>✅ Mensagem "Congratulations" exibida<br>✅ Botão "Log out" presente | ✅ **PASS** |
| **TC002** | **Classe Válida** | Usuário: `student`<br>Senha: `Password123` | Login bem-sucedido com verificações completas | ✅ Login realizado com sucesso<br>✅ Todas as verificações passaram | ✅ **PASS** |
| **TC003** | **Classe Inválida** | Usuário: `incorrectUser`<br>Senha: `Password123` | Mensagem de erro "Your username is invalid!" exibida, permanência na página de login | ✅ Mensagem "Your username is invalid!" exibida<br>✅ Permaneceu na página de login<br>✅ URL inalterada | ✅ **PASS** |
| **TC004** | **Classe Inválida** | Usuário: `student`<br>Senha: `incorrectPassword` | Mensagem de erro "Your password is invalid!" exibida, permanência na página de login | ✅ Mensagem "Your password is invalid!" exibida<br>✅ Permaneceu na página de login<br>✅ URL inalterada | ✅ **PASS** |
| **TC005** | **Valor Limite** | Usuário: `a` (1 caractere)<br>Senha: `Password123` | Mensagem de erro "Your username is invalid!" exibida | ✅ Mensagem "Your username is invalid!" exibida<br>✅ Validação de valor limite funcionando | ✅ **PASS** |
| **TC006** | **Valor Limite** | Usuário: `""` (vazio)<br>Senha: `Password123` | Mensagem de erro "Your username is invalid!" exibida | ✅ Mensagem "Your username is invalid!" exibida<br>✅ Validação de campo obrigatório funcionando | ✅ **PASS** |
| **TC007** | **Valor Limite** | Usuário: `student`<br>Senha: `""` (vazio) | Mensagem de erro "Your password is invalid!" exibida | ✅ Mensagem "Your password is invalid!" exibida<br>✅ Validação de campo obrigatório funcionando | ✅ **PASS** |
| **TC008** | **Valor Limite** | Usuário: `""` (vazio)<br>Senha: `""` (vazio) | Mensagem de erro "Your username is invalid!" exibida (primeira validação) | ✅ Mensagem "Your username is invalid!" exibida<br>✅ Validação de ambos campos vazios funcionando | ✅ **PASS** |
| **TC009** | **Verificação Funcional** | Acesso à página de login | Todos os elementos necessários (campos username, password, botão submit) devem estar visíveis | ✅ Campo username visível<br>✅ Campo password visível<br>✅ Botão submit visível<br>✅ Textos "Username" e "Password" presentes | ✅ **PASS** |
| **TC010** | **Verificação Funcional** | Acesso à página de login | URL deve ser correta e título deve conter "Test" | ✅ URL correta verificada<br>✅ Título contém "Test"<br>✅ Navegação funcionando corretamente | ✅ **PASS** |

---

## 📈 Estatísticas de Execução

### ✅ **Taxa de Sucesso por Categoria**
- **Casos Básicos**: 1/1 (100%) ✅
- **Classes Válidas**: 1/1 (100%) ✅  
- **Classes Inválidas**: 2/2 (100%) ✅
- **Valores Limite**: 4/4 (100%) ✅
- **Verificações Funcionais**: 2/2 (100%) ✅

### 🎯 **Técnicas de Teste Aplicadas**
- ✅ **Particionamento de Equivalência**: Classes válidas e inválidas testadas
- ✅ **Análise de Valor Limite**: Campos vazios e com poucos caracteres testados
- ✅ **Teste de Caixa Preta**: Baseado nas especificações funcionais
- ✅ **Teste End-to-End**: Fluxo completo de login testado

### 🔍 **Verificações Implementadas**
- ✅ **Para Login Válido**:
  - Redirecionamento para página de sucesso
  - URL contém "logged-in-successfully"
  - Mensagem "Congratulations" visível
  - Botão "Log out" presente

- ✅ **Para Login Inválido**:
  - Mensagens de erro específicas exibidas
  - Permanência na página de login
  - URL permanece inalterada
  - Elemento de erro visível

- ✅ **Para Elementos da Página**:
  - Campos de entrada visíveis
  - Botões funcionais
  - Textos explicativos presentes
  - URL e título corretos

---

## 📁 **Arquivos de Evidência Gerados**
1. **`evidencias/output.xml`** - Dados detalhados da execução em XML
2. **`evidencias/log.html`** - Log interativo com capturas de tela de cada passo
3. **`evidencias/report.html`** - Relatório executivo com gráficos e estatísticas
4. **Código-fonte completo** - Todos os arquivos .robot com casos de teste

---

## 🎯 **Conclusão**
Todos os casos de teste foram executados com **100% de sucesso**, comprovando que:
- O site de login funciona conforme especificado
- As validações de entrada estão implementadas corretamente  
- As mensagens de erro são apropriadas e específicas
- A navegação entre páginas funciona adequadamente
- Todos os elementos da interface estão presentes e funcionais