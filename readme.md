# Template LaTeX de TCC da UTFPR

Modelo inicial para trabalhos acadêmicos da Universidade Tecnológica Federal do Paraná (UTFPR), baseado no abnTeX2 e adaptado para edição local. O repositório contém exemplos de capítulos, figuras, tabelas e referências que devem ser substituídos pelo conteúdo do estudante.

## Início rápido

1. Instale uma distribuição LaTeX completa conforme os [pré-requisitos](#pré-requisitos).
2. Abra uma cópia deste repositório e personalize `variaveis.tex`.
3. Escolha os elementos e capítulos que serão incluídos em `main.tex`.
4. Compile pelo terminal ou pelo VS Code.
5. Revise o PDF antes de entregar o trabalho.

Em Linux, macOS ou Windows com Bash e as ferramentas LaTeX no `PATH`:

```bash
bash scripts/compilar.sh
```

O resultado fica em **`build/main.pdf`**, e os logs e arquivos auxiliares da compilação ficam em `build/`. A conversão automática de imagens EPS também pode criar PDFs junto às imagens de origem. O script pode ser chamado de outro diretório pelo seu caminho completo. Ele verifica as ferramentas necessárias, interrompe a execução em caso de erro e confere se as referências foram resolvidas.

Para a primeira compilação, use o template como está. Depois, personalize o conteúdo gradualmente: isso ajuda a distinguir problemas do ambiente de erros introduzidos na edição.

## Pré-requisitos

O compilador deste template é **pdfLaTeX**. A compilação também usa **BibTeX**, **makeglossaries**, **makeindex** e **Perl**. VS Code e LaTeX Workshop são opcionais; o terminal é suficiente.

Uma distribuição completa evita a instalação manual de muitos pacotes. O modelo utiliza, entre outros, `abntex2`, `memoir`, `pdfx`, `glossaries`, `translator`, `nomencl`, TikZ e fontes adicionais. Essa lista é ilustrativa, não uma lista mínima completa de dependências.

### Linux (Ubuntu / Debian)

```bash
sudo apt update
sudo apt install texlive-full perl ghostscript
```

`texlive-full` ocupa bastante espaço. Instalações menores são possíveis, mas exigem resolver os pacotes e fontes ausentes apontados pelo compilador. O Ghostscript é usado na conversão de imagens EPS presentes nos exemplos.

### Windows

Instale o [TeX Live](https://tug.org/texlive/acquire-netinstall.html) e selecione o esquema completo (`scheme-full`). Garanta que seus executáveis estejam no `PATH`. A distribuição para Windows inclui Perl para suas ferramentas.

O script requer Bash (por exemplo, Git Bash). Se preferir PowerShell ou Prompt de Comando, use os [comandos manuais](#compilação-manual-pelo-terminal) ou o VS Code. No WSL, instale o LaTeX dentro do ambiente Linux.

### macOS

Instale o [MacTeX](https://tug.org/mactex/), distribuição completa do TeX Live para macOS. Se utilizar Homebrew:

```bash
brew install --cask mactex
```

### Verificação do ambiente

Antes de compilar, confirme que os comandos estão disponíveis:

```text
pdflatex --version
bibtex --version
makeglossaries --version
makeindex --help
perl --version
```

O `makeindex --help` pode imprimir informações de uso e terminar com código diferente de zero; aqui ele serve apenas para verificar que o executável existe. O script verifica a presença das ferramentas automaticamente.

Se instalou a distribuição com o editor aberto, reinicie o editor e o terminal para atualizar o `PATH`.

## Estrutura e personalização

| Arquivo ou pasta | O que editar |
| --- | --- |
| `main.tex` | Ordem dos capítulos, elementos pré-textuais, listas, apêndices e anexos. |
| `variaveis.tex` | Autor, título, curso, campus, cidade, orientador, banca, datas e palavras-chave. |
| `capitulos/` | Conteúdo do trabalho e exemplos de recursos LaTeX. |
| `PreTexto/` | Resumo, abstract, dedicatória, agradecimentos e listas. |
| `PosTexto/` | Apêndices, anexos e entradas do glossário. |
| `main.bib` | Referências bibliográficas usadas nas citações. |
| `figuras/` | Imagens e ilustrações. |
| `configuracoes.tex` | Pacotes e ajustes adicionais de formatação. |
| `utfpr.cls` | Classe do modelo; normalmente não precisa ser alterada para escrever o trabalho. |
| `.vscode/settings.json` | Receita de compilação e visualizador do LaTeX Workshop. |
| `scripts/compilar.sh` | Compilação pelo terminal, com saída em `build/`. |
| `AGENTS.md` | Orientações para agentes de IA que trabalhem neste repositório. |

### Pontos que precisam de atenção

- **Capa, folha de rosto e folha de aprovação já estão habilitadas**, pelos comandos `\coverpageone`, `\coverpagetwo` e `\approvalpage` em `main.tex`. Os comandos alternativos `\incluir...` estão comentados; não habilite os dois conjuntos ao mesmo tempo, para evitar páginas duplicadas. Para aprovação, escolha a forma exigida pelo seu curso.
- `variaveis.tex` contém campos de exemplo e referências a **Campo Mourão e Cornélio Procópio**. Revise campus, cidade e versões em inglês, mesmo nos campos comentados como dados que não precisam de alteração.
- Escolha os dados de **TCC 1 ou TCC 2** conforme a etapa do trabalho.
- Substitua os campos destacados em vermelho e as instruções do modelo. Revise também as notas de título e de aprovação.
- Apêndices e anexos de exemplo estão incluídos em `main.tex`; comente os `\include` que não fizerem parte do seu trabalho.
- As listas de siglas e símbolos usam a opção `file` no estado inicial. Revise `PreTexto/lista-acronimos.tex` e `PreTexto/lista-simbolos.tex`; o processamento automático de glossários não substitui essas listas manuais.

## Compilação pelo script

Execute:

```bash
bash scripts/compilar.sh
```

A sequência é:

```text
pdflatex → bibtex → makeglossaries → pdflatex → pdflatex
```

Passagens adicionais de pdfLaTeX são feitas, com limite, se o log indicar que sumário ou referências ainda precisam de atualização. O script mantém um log para cada etapa em `build/` e mostra o final do log se houver falha.

**Um PDF existente pode ser de uma tentativa anterior ou de uma compilação incompleta.** Só considere a execução concluída quando o script terminar com sucesso. Mesmo assim, confira a aparência das páginas e os avisos em `build/main.log`.

## Compilação manual pelo terminal

Execute os comandos abaixo **na raiz do repositório**, um por vez, e só prossiga se a etapa anterior terminar sem erro:

```bash
pdflatex -interaction=nonstopmode -halt-on-error -file-line-error main.tex
bibtex main
makeglossaries main
pdflatex -interaction=nonstopmode -halt-on-error -file-line-error main.tex
pdflatex -interaction=nonstopmode -halt-on-error -file-line-error main.tex
```

Neste caso, o resultado é **`main.pdf` na raiz**, acompanhado dos arquivos auxiliares. Se o log ainda pedir uma nova passagem, execute pdfLaTeX novamente.

Não compile os capítulos separadamente: `main.tex` é o ponto de entrada e depende dos demais arquivos do projeto, incluindo `utfpr.cls`. Mantenha a estrutura de pastas ao copiar o template.

## Uso no VS Code

1. Instale o [VS Code](https://code.visualstudio.com/) e a extensão **LaTeX Workshop**, de James Yu.
2. Abra a pasta inteira do projeto, preservando `.vscode/settings.json`.
3. Abra [main.tex](main.tex).
4. Execute **LaTeX Workshop: Build LaTeX project** pela paleta de comandos ou use `Ctrl + Alt + B` (`Cmd + Option + B` no macOS).
5. Abra o PDF com **LaTeX Workshop: View LaTeX PDF** ou `Ctrl + Alt + V` (`Cmd + Option + V` no macOS).

A receita configurada executa pdfLaTeX, BibTeX, makeglossaries e duas novas passagens de pdfLaTeX. Ela gera `main.pdf` na raiz; o script usa `build/main.pdf`. Ao alternar entre os dois métodos, confira qual PDF está aberto.

## Resolução de problemas

| Sintoma | Como investigar e corrigir |
| --- | --- |
| `command not found` ou ferramenta ausente | Instale a distribuição e confira o `PATH`. Instalar a extensão do editor não instala LaTeX. |
| `File ...sty not found` ou `...cls not found` | Falta um pacote LaTeX ou um arquivo do projeto. Para `utfpr.cls`, confira a cópia do repositório e o diretório de execução. |
| `Font ... not loadable` ou arquivo `.tfm` ausente | Falta uma fonte ou sua configuração. Resolva a dependência antes de mudar a fonte do template. |
| `Undefined control sequence` | Veja a primeira ocorrência e o arquivo/linha no log. Pode ser um comando incorreto ou uma dependência; não substitua comandos sem investigar. |
| Erro em `makeglossaries` | Confira Perl, makeindex e a primeira passagem de pdfLaTeX. `makeglossaries` depende dos auxiliares gerados antes. |
| Glossário vazio | O aviso pode ser esperado quando não há entradas usadas. Confira quais listas estão habilitadas em `main.tex`. |
| Citações `?` ou referências indefinidas | Confira as chaves em `main.bib`, o log do BibTeX e as passagens finais de pdfLaTeX. |
| Erro ao carregar uma imagem EPS | Confira o arquivo e as ferramentas de conversão (`epstopdf` e Ghostscript). Prefira PDF, PNG ou JPEG para novas imagens compatíveis com pdfLaTeX. |
| `Overfull` ou `Underfull` | São avisos de layout. Revise as páginas correspondentes para detectar texto fora da margem ou espaçamento ruim. |
| PDF antigo após falha | Confira o código de saída e os logs; a existência do arquivo sozinha não comprova sucesso. |

Em uma instalação TeX Live gerida pelo instalador oficial, `tlmgr` permite pesquisar e instalar pacotes. Em instalações geridas por `apt` ou outro gerenciador do sistema, use o gerenciador correspondente. Evite misturar as duas formas de instalação.

Sem acesso administrativo, é possível instalar TeX Live em um diretório do usuário ou temporário e adicionar seus executáveis ao `PATH`. Isso não é necessário se uma distribuição adequada já estiver disponível.

## Conferência antes da entrega

- Revise autor, título, curso, campus, cidade, orientador, banca e datas.
- Remova textos de exemplo, instruções em vermelho e elementos não utilizados.
- Confira sumário, listas, paginação, figuras, tabelas, citações e referências.
- Verifique se o log ainda indica erros ou referências indefinidas.
- Compare a apresentação com as exigências atuais do seu curso e da biblioteca.

O projeto configura `pdfx` para **PDF/A-3b**. Gerar o PDF não comprova conformidade PDF/A; se essa conformidade for exigida, valide o arquivo com uma ferramenta apropriada.

## Origem, compatibilidade e normas

O template original foi disponibilizado por professores na plataforma Overleaf. Esta adaptação inclui uma receita para o LaTeX Workshop e um ajuste no processamento de seções em `utfpr.cls`, relacionado à macro `\xmakefirstuc`.

A receita do script foi verificada em Linux com TeX Live 2026: o template inicial gerou um PDF de 38 páginas, sem referências indefinidas. Os exemplos ainda produzem avisos de layout, que devem ser revisados ao personalizar o trabalho. Windows e macOS não foram verificados nessa execução.

A compatibilidade depende da distribuição, das versões dos pacotes e do conteúdo incluído. Não há garantia de compilação em qualquer versão do TeX Live; ao relatar um problema, informe o sistema operacional, a versão do pdfLaTeX e o primeiro erro do log.

O modelo busca apoiar a apresentação de trabalhos segundo as orientações da UTFPR e da ABNT. As edições de normas citadas nos exemplos e no histórico não representam uma verificação de vigência. Consulte as orientações atuais da biblioteca e do curso antes da entrega.

Para aprender LaTeX e abnTeX2:

- [Por onde começar](https://github.com/abntex/abntex2/wiki/PorOndeComecar).
- [Ferramentas para abnTeX2](https://github.com/abntex/abntex2/wiki/Ferramentas).

## Referências
Foi desenvolvido baseado no modelo de trabalhos acadêmicos do abnTeX2, disponível em <http://www.abntex.net.br/>, que atende aos requisitos das normas da Associação Brasileira de Normas Técnicas (ABNT) para produção de documentos técnicos e científicos brasileiros, bem como em diversos trechos de códigos desenvolvidos por usuários do TeX-LaTeX Stack Exchange, disponível em <http://tex.stackexchange.com/>.

Foi desenvolvido baseado nos modelos:

- utfprpgtex.cls, desenvolvido por Luiz E. M. Lima, luizeduardomlima@gmail.com.
- Monografia-utfpr-dagro-nov2019.cls, desenvolvido por Jorge Jamhour, jamhour@utfpr.edu.br.

Estado: adicionado por Vinicius Pegorini e Luiz Arthur Feitosa dos Santos (luizsantos@utfpr-cp.edu.br), manutenção sob demanda.

Última atualização: 30 de Abril de 2025 (Versão 3.0) - Silvio Sanches

---
It was developed based on the abnTeX2 academic works template, available at <http://www.abntex.net.br/>, which meets the standards requirements of the Brazilian Association of Technical Standards (ABNT) for development of technical and scientific Brazilian documents, as well as several code snippets developed by TeX-LaTeX Stack Exchange users, available at <http://tex.stackexchange.com/>.

It was developed based on:
 - utfprpgtex.cls academic works template, developed by Luiz E. M. Lima,
   luizeduardomlima@gmail.com. 
  - Monografia-utfpr-dagro-nov2019.cls
   academic works template, , developed by prof. Jorge Jamhour.

Status: added by Vinicius Pegorini, maintenance on demand.

Last updated: Ago 10, 2022 (Version 2.5), by Luiz Arthur Feitosa dos Santos (luizsantos@utfpr-cp.edu.br).

Last updated: Ago 30, 2025 (Version 3.0), by Silvio Sanches

Registro:

* Na versão 2.4 foi adicionado a capacidade de compilar nativamente para PDF/A, variando de PDF/A-1b, PDF/A-2b e PDF/A-3b. Ver capítulo de exemplos para entender mais a respeito do PDF/A, como compilar, seus problemas e soluções. 

* A versão 2.4a foi removido os warnings e comandos que aparentemente não estavam sendo necessários para a criação do PDF/A.

* A versão 2.4b foi alterado o "In:", nas referências para ficar em itálico. 

* A versão 2.4c foi adicionada as lista de figura, tabela, etc em negrito.

* A versão 2.5 foi configurada para não contar a capa e folha de rosto, também a fonte referente ao número da página foi alterada para tamanho 10. Para isso foram alterados os arquivos main.tex e utfpr.cls.

* A versão 2.5a adiciona apenas o texto que exime os desenvolvedores deste template de qualquer responsabilidade a respeito do trabalho de quem utilizar tal template.

* A versão 2.6 foi disponibilizada em abril de 2025

---

## Responsabilidade pelo uso

O template foi desenvolvido por professores e colaboradores, com manutenção sob demanda, para facilitar a elaboração de trabalhos acadêmicos. Seus mantenedores não representam a biblioteca nem a ABNT e não garantem atendimento a todas as exigências ou interpretações das normas.

O estudante deve conferir o resultado final e as regras aplicáveis ao seu trabalho. Os desenvolvedores e colaboradores não se responsabilizam pelo resultado do uso do modelo. Contribuições e correções são bem-vindas, preservando os créditos e as licenças dos arquivos originais.
