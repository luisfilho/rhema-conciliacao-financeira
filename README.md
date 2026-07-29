# Bater Caixa · Rhema

Ferramenta offline para conciliar o fluxo de caixa exportado do sistema do Rhema com o extrato bancário do PagSeguro — feita para o trabalho de tesouraria da igreja.

## O que faz

- Lê o relatório de **Movimentação do Caixa** exportado do Rhema (`.xls`/`.xlsx`/`.csv`) e filtra só os lançamentos do caixa `PAGSEGURO`.
- Lê o **extrato em PDF** do PagSeguro/PagBank e extrai cada lançamento (data, descrição, valor).
- Ignora automaticamente as linhas de "Saldo do dia" e soma todos os lançamentos de "Rendimento da conta" do período numa única linha.
- Não casa os lançamentos automaticamente — mostra as duas listas lado a lado e você **valida manualmente** cada um, marcando de verde (validado) ou vermelho (falta lançar no Rhema). Um lançamento do extrato pode ser vinculado a mais de um lançamento do Rhema (ex: um Pix cobrindo duas mensalidades).
- Mostra o PDF do extrato com cada linha destacada na cor do status.
- Detecta o mês/ano do extrato e guarda um **histórico separado por mês** no navegador.
- Com login, sincroniza o histórico no Supabase para continuar em outro computador.
- Mantém exportação/importação do progresso em `.json` como cópia portátil.

## Como usar

Abra o `index.html` direto no navegador (funciona 100% offline — nenhum arquivo é enviado para servidor nenhum) ou publique com GitHub Pages:

1. Vá em **Settings → Pages** do repositório.
2. Em "Source", selecione a branch `main` e a pasta `/root`.
3. O site fica disponível em `https://<seu-usuário>.github.io/<repositório>/`.

## Stack

Um único arquivo HTML, sem build. Usa [pdf.js](https://mozilla.github.io/pdf.js/) para ler o PDF, [SheetJS](https://sheetjs.com/) para planilhas e Supabase para autenticação e histórico sincronizado.

## Configurar o Supabase

1. Abra **SQL Editor** no projeto Supabase.
2. Cole e execute todo o arquivo `supabase-setup.sql`.
3. Em **Authentication → URL Configuration**, adicione a URL do GitHub Pages em **Redirect URLs**.
4. Abra o sistema, clique em **Criar acesso** e confirme o e-mail, caso a confirmação esteja ativa.

## Privacidade

Todo o processamento dos arquivos acontece no navegador. Os PDFs e planilhas originais não são enviados. Quando o usuário entra, apenas o resultado da conciliação (lançamentos, estados e vínculos) é sincronizado no banco, protegido por login e políticas RLS.

## Licença

MIT.
