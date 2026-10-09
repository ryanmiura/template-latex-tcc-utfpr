# Orientações para agentes de IA

Este repositório é um template acadêmico LaTeX da UTFPR, com exemplos e campos
para personalização. Não é o TCC pessoal de um estudante.

## Compilação

- Leia `readme.md` e use `bash scripts/compilar.sh` na presença de TeX Live completo.
- O resultado do script fica em `build/main.pdf`; os logs ficam em `build/`.
- Verifique `pdflatex`, `bibtex`, `makeglossaries`, `makeindex` e `perl` antes de compilar.
- Se faltar um pacote ou uma fonte, resolva a dependência do ambiente antes de alterar
  os fontes. Não instale pacotes com privilégios administrativos sem autorização.
- Em ambientes sem permissão de instalação global, uma distribuição TeX Live local
  pode ser usada via `PATH`. Não presuma que uma instalação básica tenha os pacotes
  do template; consulte os erros e a documentação em vez de inventar nomes de pacotes.
- `main.tex` depende de arquivos locais e de `utfpr.cls`: compile o projeto inteiro,
  a partir da raiz. Uma ferramenta que aceite apenas um arquivo isolado não basta.
- Em instalações geridas pelo sistema operacional, use seu gerenciador de pacotes;
  não misture indiscriminadamente instalações de TeX Live e `tlmgr`.

## Alterações e verificação

- Preserve créditos, licenças e exemplos acadêmicos, salvo solicitação de alteração.
- Não preencha autor, curso, campus, orientador ou banca com informações inventadas.
- Não remova seções ou exemplos apenas para fazer a compilação passar.
- Evite alterar `utfpr.cls` sem um erro reproduzível que justifique a mudança.
- Não habilite `-shell-escape` irrestrito como solução genérica para falhas.
- Sucesso exige código de saída zero, PDF gerado, referências resolvidas e revisão
  visual de páginas representativas (sumário, tabelas, figuras e referências).
- Avisos de caixas `Overfull`/`Underfull` exigem avaliação visual; não são iguais
  a erro fatal. Relate pendências relevantes sem prometer conformidade ABNT ou PDF/A
  apenas porque o compilador gerou um PDF.
- Mantenha auxiliares em `build/` e não versione PDFs ou logs gerados.
- Ao entregar, informe o caminho do PDF, a validação feita e eventuais limitações.
