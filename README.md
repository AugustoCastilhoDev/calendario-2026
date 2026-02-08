# 📅 Calendário 2026 em Lua

Este projeto gera um calendário completo do ano de **2026**, com destaque para **finais de semana** e **feriados nacionais do Brasil**.  
O calendário é produzido em **HTML estilizado com CSS** e exibido em **3 colunas por linha** para melhor visualização.

---

## 🚀 Funcionalidades
- Geração automática de todos os meses do ano.
- Destaque em **vermelho** para finais de semana.
- Destaque em **verde** para feriados nacionais.
- Legenda abaixo de cada mês listando os feriados com seus nomes.
- Layout em **3 colunas por linha** (Janeiro, Fevereiro e Março juntos, etc).
- Exportação para HTML e possibilidade de conversão para PDF.

---

## 🛠️ Tecnologias
- **Lua**: linguagem usada para gerar o calendário.
- **HTML + CSS**: para visualização no navegador.
- **wkhtmltopdf** ou navegador (Chrome/Edge/Firefox): para exportar em PDF.

---

## 📂 Como usar
1. Instale o interpretador [Lua](https://www.lua.org/download.html).
2. Salve o código em um arquivo chamado `calendario.lua`.
3. Execute no terminal:
   ```bash
   lua calendario.lua