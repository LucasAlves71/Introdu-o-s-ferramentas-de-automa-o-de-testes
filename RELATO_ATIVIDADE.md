# 📝 RELATO DA ATIVIDADE - TESTE DE LOGIN COM ROBOT FRAMEWORK

## 🛠️ **Ferramenta Escolhida: Robot Framework + SeleniumLibrary**

Optei pelo **Robot Framework** pela sua sintaxe clara e legível, facilitando a criação e manutenção de testes automatizados. A integração com **SeleniumLibrary** permite automação web robusta, enquanto o **WebDriver Manager** gerencia automaticamente os drivers dos navegadores.

## 😊 **Facilidades Encontradas**

A **sintaxe do Robot Framework é extremamente intuitiva**, permitindo escrever testes que são praticamente autoexplicativos. A **estruturação em Keywords** facilitou a reutilização de código, e a **geração automática de relatórios HTML** com capturas de tela proporcionou evidências visuais excelentes. O **sistema de tags** permitiu execução seletiva dos testes por categoria.

## 😅 **Dificuldades Encontradas** 

O principal desafio foi a **configuração inicial do Python e pip no ambiente Windows**, que apresentou problemas de bibliotecas. Foi necessário usar `py -m ensurepip --upgrade` para reparar o pip e ajustar todos os comandos para usar `py -m robot` ao invés de `robot` diretamente. Também houve um pequeno ajuste na sintaxe da keyword `Title Should Contain` que não existia, sendo substituída por `Get Title` + `Should Contain`.

## 🎯 **Resultado Final**

Conseguimos implementar **100% dos casos solicitados** (10 casos de teste) com **100% de aprovação**, cobrindo todas as técnicas de particionamento de equivalência e análise de valor limite. O projeto ficou bem estruturado, documentado e totalmente funcional para futuras expansões.