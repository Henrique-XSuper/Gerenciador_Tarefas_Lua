# 🧩 Gerenciador de Tarefas Interativo em Lua

Este projeto é um **gerenciador de tarefas** desenvolvido em **Lua**, criado com o objetivo de **demonstrar o uso de corrotinas (coroutines)** e **conceitos de multitarefa cooperativa** dentro da linguagem.

Ele permite que o **usuário crie suas próprias tarefas diretamente no terminal**, executando blocos de código personalizados que rodam de forma intercalada, simulando um agendador de processos simples.

---

## ⚙️ Funcionalidades

* Adição dinâmica de tarefas criadas pelo próprio usuário.
* Execução interativa das tarefas com feedback em tempo real.
* Simulação de paralelismo usando corrotinas.
* Aprendizado prático de como funciona o controle de fluxo cooperativo.
* Interface simples no terminal.

---

## 🎯 Objetivo de Aprendizado

O foco principal do projeto é **entender o funcionamento interno de corrotinas** e como elas podem ser utilizadas para **gerenciar múltiplas execuções sem threads reais**.
Cada tarefa pausa e retoma sua execução voluntariamente, demonstrando o conceito de **multitarefa cooperativa** — um fundamento importante para quem estuda sistemas, escalonadores e arquitetura de software.

---

## 🧠 Exemplo de uso

1. Execute o script no terminal.
2. Escolha a opção “Adicionar tarefa”.
3. Digite o código da função (ex: `for i=1,3 do coroutine.yield('Passo '..i) end return 'Concluído'`).
4. Adicione quantas quiser e depois execute todas com a opção “Executar tarefas”.

---

## 💡 Sobre o projeto

Este código é voltado para aprendizado e experimentação.
Ele mostra de forma simples e didática como **criar classes com metatables**, **usar corrotinas para simular tarefas**, e **gerenciar execuções em um loop cooperativo** — conceitos que podem ser aplicados em sistemas maiores, jogos ou servidores.

---

📘 *Criado para estudo e aprimoramento em Lua, com foco em entender a lógica de execução de tarefas e controle de fluxo cooperativo.*
