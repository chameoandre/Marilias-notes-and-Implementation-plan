# Checklist de Entrega Final — TCC Marília Stefenon Rodrigues

- **Curso:** Tecnologia em Sistemas para Internet — IFSC Câmpus Garopaba
- **Versão oficial para Biblioteca (ABNT NBR 6022:2018):** `artigo_final_ifsc_abnt.tex` → `artigo_final_ifsc_abnt.pdf` (1 coluna, Arial/Helvetica 12 pt, margens 3/3/2/2 cm, paginação superior direita, Quadros fechados, Tabelas IBGE abertas, `Fonte:` 10 pt, `references.bib` ABNT)
- **Versão SBC preservada (2 colunas):** `artigo_final.tex` → `artigo_final.pdf` (mantida intacta para eventual submissão externa; caso haja ajuste textual, replicar nos dois arquivos)
- **Prazo da Biblioteca:** segunda-feira **07/12/2026** (impreterivelmente)
- **Horário da Biblioteca (07 a 11/12):** seg a qua e sex, 8h às 20h; qui, 7h30 às 19h30
- **E-mail da Coordenação:** `cst.si.gpb@ifsc.edu.br`

## Fluxo oficial (regras da Coordenação de 27/11 + integridade da assinatura digital)

- [ ] **André:** revisar a branch `ajustes-finais-04dez`, aprovar e fazer merge em `main` (ou puxar no Overleaf após o merge).
- [ ] **Marília:** sincronizar no Overleaf (`Menu -> Sync -> GitHub -> Pull`), confirmar que o PDF compila igual e **congelar o Overleaf** (não editar mais o artigo).
- [ ] **André:** conferir o `artigo_final.pdf` final e a `entrega/folha_aprovacao.pdf` (1 página, **sem assinaturas**).
- [ ] **André:** executar `entrega/montar_pdf_final.sh` **ANTES das assinaturas digitais**, gerando o PDF completo com a folha de aprovação na página 1 + artigo nas páginas seguintes.
- [ ] **André, Prof. Thiago Lipinski Paes e Prof. Ignacio Kirhiako Sepulveda Ramirez:** aplicar as **3 assinaturas digitais** (Gov.br / ICP-Brasil) diretamente na página 1 do PDF completo unificado.
  - **Atenção:** a assinatura digital é a **ÚLTIMA alteração**. Depois de assinado, **NÃO recompilar nem reprocessar** o PDF (qualquer merge posterior invalida a assinatura criptográfica).
- [ ] **André:** enviar o pacote final (PDF assinado + Anexos II e III) para **`cst.si.gpb@ifsc.edu.br`**, com cópia para a Marília.
- [ ] **Coordenação:** encaminha o trabalho à Biblioteca.
- [ ] **Marília:** **NÃO** enviar o trabalho diretamente à Coordenação nem à Biblioteca.

## Conferência dos 3 arquivos do pacote da Biblioteca

1. **PDF final do artigo** com a folha de aprovação assinada digitalmente pelos 3 membros como página 1.
2. **Anexo II — Termo de autorização para publicação no RI-IFSC** (`Marília_Stefenon_Rodrigues- termo.pdf`, assinado digitalmente em 02/12):
   - [ ] Confirmar com a Coordenação se precisa refazer por causa da grafia do curso ("Superior em Tecnologia de Sistemas para Internet" vs nome oficial "Tecnologia em Sistemas para Internet").
   - [ ] Conferir o campo *"Ocasionará registro de patente?"* (atualmente sem marcação `[ ] sim [ ] não`). Se precisar corrigir, a Marília ajusta e assina novamente.
3. **Anexo III — Formulário de metadados** (`Marília_Stefenon_Rodrigues- metadados.docx`):
   - [ ] Corrigir *"Palavras-chave"* para `chatbot educacional; processamento de linguagem natural; TF-IDF; similaridade de cosseno; secretaria acadêmica; Flask` (remover pontos soltos e corrigir espaços).
   - [ ] Igualar o *Abstract* do formulário com o do artigo final (hoje o formulário usa `"Academic Registry"` e o artigo usa `"Academic Secretary"` — padronizar ambos).
   - [ ] Verificar se o campo *"Título e subtítulo em língua estrangeira"* precisa ser preenchido e corrigir o nome do curso para `Tecnologia em Sistemas para Internet`.

## Segurança do repositório de código (`marilia79/chatbot`)

- [ ] **Marília:** antes de divulgar o repositório público `https://github.com/marilia79/chatbot`, remover `ifsc_bot_piloto/painel.db` e `__pycache__/` do versionamento (`git rm --cached`), conferir `.gitignore`, trocar a senha do atendente e enviar o commit.
