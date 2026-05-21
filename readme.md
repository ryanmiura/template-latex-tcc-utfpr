# Modelo Latex para desenvolvimento de TCCs do DACOM (UTFPR-CP)

Este modelo LaTeX permite a produção de trabalhos acadêmicos (teses, dissertações, trabalhos de conclusão, etc.) da Universidade Tecnológica Federal do Paraná (UTFPR).

---

## Origem do Projeto e Uso no VS Code

O projeto original deste template foi disponibilizado pelos professores responsáveis pela disciplina de Trabalho de Conclusão de Curso (TCC) na plataforma Overleaf. No entanto, este repositório foi adaptado para ser utilizado localmente no Visual Studio Code (VS Code), oferecendo uma experiência de edição e compilação mais ágil e integrada.

### Modificações Realizadas para Uso no VS Code

Para possibilitar o funcionamento completo e correto do template no ambiente local do VS Code, as seguintes modificações foram implementadas:
1. **Configuração de Receita de Compilação (.vscode/settings.json):** Adicionado arquivo de configurações para que a extensão **LaTeX Workshop** execute automaticamente o fluxo completo de compilação:
   `pdflatex -> bibtex -> makeglossaries -> pdflatex -> pdflatex`
   Isso garante que referências bibliográficas (BibTeX) e o glossário/lista de siglas (`makeglossaries`) sejam processados corretamente na ordem exigida.
2. **Correção de Compatibilidade no Arquivo de Classe (utfpr.cls):** Corrigido um bug na formatação das seções (`\l@section`) que envolvia a macro `\xmakefirstuc`. Essa macro causava falha crítica e travamento da compilação em versões modernas do TeX Live (2023, 2024 e mais recentes), limitando o template original apenas à versão legacy de 2021 do Overleaf. Com essa alteração, o template agora compila perfeitamente em qualquer máquina com TeX Live atualizado.

---

## Como Configurar e Compilar em uma Máquina Limpa

Se você clonar este repositório em uma máquina limpa, siga as instruções abaixo para o seu sistema operacional para configurar o ambiente do LaTeX e a extensão **LaTeX Workshop** no VS Code.

### Pré-requisitos Gerais
1. **Editor:** [Visual Studio Code (VS Code)](https://code.visualstudio.com/).
2. **Extensão:** Instale a extensão **LaTeX Workshop** no VS Code (desenvolvida por James Yu).
3. **Perl:** O gerador de glossários e siglas (`makeglossaries`) é um script em Perl, portanto, um interpretador Perl é necessário no seu sistema.

---

### Guia de Configuração por Sistema Operacional

#### 1. Windows
*   **Distribuição LaTeX:** Instale o **TeX Live** completo.
    *   **Como Instalar (Recomendado):** Baixe o instalador oficial (Netinstaller) em [tug.org/texlive](https://tug.org/texlive/acquire-netinstall.html) e selecione o esquema completo (`scheme-full`).
    *   **Como Instalar (via Terminal/Winget):** No Prompt de Comando ou PowerShell, execute:
        ```powershell
        winget install --id IslandofTeX.TeXLive
        ```
    *   **Nota sobre o Perl:** O TeX Live para Windows já vem com uma instalação interna do Perl dedicada para rodar o `makeglossaries`. Portanto, você não precisa instalar o Perl separadamente no Windows se utilizar o TeX Live padrão.
    *   **PATH:** Certifique-se de marcar a opção "Add to PATH" durante a instalação para que o VS Code consiga localizar os comandos `pdflatex`, `bibtex` e `makeglossaries`.

#### 2. Linux (Ubuntu / Debian / Mint)
*   **Instalação dos Pacotes:** Instale a versão completa do TeX Live e o Perl através do gerenciador de pacotes da sua distribuição. No terminal, execute:
    ```bash
    sudo apt update
    sudo apt install texlive-full perl
    ```
    *   *Nota:* A versão `texlive-full` é altamente recomendada porque já inclui todas as dependências do template, como os pacotes `abntex2`, `memoir`, `pdfx`, fontes adicionais e os compiladores necessários.

#### 3. macOS
*   **Distribuição LaTeX:** Instale o **MacTeX** (que é a distribuição completa do TeX Live para macOS e já inclui o interpretador Perl).
    *   **Como Instalar (via Homebrew):** Se você usa o Homebrew, execute no terminal:
        ```bash
        brew install --cask mactex
        ```
    *   **Como Instalar (Manual):** Baixe o pacote `.pkg` diretamente do site oficial [tug.org/mactex](https://tug.org/mactex/) e execute o instalador.

---

### Como Usar no VS Code

O projeto já vem pré-configurado na pasta `.vscode/settings.json`. Esta pasta deve ser mantida no versionamento pois ela define a ordem de compilação necessária para este template gerar o PDF corretamente (gerando sumário, referências e glossários).

1. Abra a pasta do projeto clonado no VS Code.
2. Abra o arquivo principal do projeto: [main.tex]
3. Para compilar, faça uma das opções:
   *   Pressione o atalho: `Ctrl + Alt + B` (ou `Cmd + Option + B` no macOS).
   *   Clique no botão com a seta de play no canto superior direito.
   *   Abra a aba da extensão **LaTeX Workshop** na barra lateral esquerda (ícone do TeX), expanda a seção **Commands** e clique em **Build LaTeX project**.
4. A receita configurada no projeto executará a seguinte sequência de ferramentas:
   ```
   pdflatex -> bibtex -> makeglossaries -> pdflatex -> pdflatex
   ```
5. Para abrir o PDF gerado no próprio VS Code, clique no ícone do visualizador no canto superior direito (View LaTeX PDF) ou use o atalho `Ctrl + Alt + V` (ou `Cmd + Option + V` no macOS).

---

### Resolução de Problemas

*   **Erro na compilação do Glossário/Siglas:** Se a compilação travar ou falhar acusando a falta do `makeglossaries`, certifique-se de que o Perl está instalado no sistema e acessível via terminal digitando `perl --version`.
*   **Erro de pacotes não encontrados (ex: abntex2, memoir, pdfx):** Certifique-se de que instalou a distribuição completa (`texlive-full` no Linux, instalação completa no Windows/macOS). Instalações básicas (como o BasicTeX ou TeX Live em esquemas reduzidos) não vêm com esses pacotes e exigirão que você os instale manualmente.
*   **Reinicie o editor após a instalação:** Caso tenha acabado de instalar o TeX Live, feche e abra o VS Code novamente para que ele carregue as novas variáveis de ambiente e o `PATH` corretos.

---

Este modelo é compatível com as normas ABNT vigentes:

-   **ABNT NBR 6022:2018**: Informação e documentação - Artigo em publicação periódica científica - Apresentação
-   **ABNT NBR 6023:2002**: Informação e documentação - Referência - Elaboração`**`
-   **ABNT NBR 6024:2012**: Informação e documentação - Numeração progressiva das seções de um documento - Apresentação
-   **ABNT NBR 6027:2012**: Informação e documentação - Sumário - Apresentação
-   **ABNT NBR 6028:2003**: Informação e documentação - Resumo - Apresentação
-   **ABNT NBR 6029:2006**: Informação e documentação - Livros e folhetos - Apresentação
-   **ABNT NBR 6034:2004**: Informação e documentação - Índice - Apresentação
-   **ABNT NBR 10520:2002**: Informação e documentação - Citações
-   **ABNT NBR 10719:2015**: Informação e documentação - Relatório técnico e/ou científico - Apresentação
-   **ABNT NBR 14724:2011**: Informação e documentação - Trabalhos acadêmicos - Apresentação
-   **ABNT NBR 15287:2011**: Informação e documentação - Projeto de pesquisa - Apresentação
  
  
### Dicas para iniciar o desenvolvimento do trabalho
  
-  Para iniciantes em LaTeX o github do abntex2 possui um excelente tutorial com diversos links: [Por Onde Começar?](https://github.com/abntex/abntex2/wiki/PorOndeComecar).
- Ainda no github do abntex2 existe uma lista com diversas ferramentas que podem ser utilizadas para desenvolver o seu trabalho: [Ferramentas](https://github.com/abntex/abntex2/wiki/Ferramentas).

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

## Atenção - Leia isso antes de usar esse template

%% Compatibilidade: Este template foi atualizado e agora é perfeitamente compatível com as versões modernas do TeX Live (2023, 2024, 2025+), além de continuar funcionando em versões mais antigas. Se você estiver usando o Overleaf, pode utilizar a versão mais recente do TeX Live sem problemas!

%% Esse template foi desenvolvido por professores, com a intenção de ajudar os alunos com as entregas na biblioteca. Não há uma equipe especializada e dedicada mantendo tal template, mas sim professores trabalhando além das suas funções básicas, que são: ensino, pesquisa e extensão.
%
%% Também os mantenedores deste template não são especializados em LaTeX, muito menos em normas da ABNT. Todos que contribuíram com o template fizeram isso visando deixá-lo o mais próximo possível das normas da ABNT e das regras, anseios e expectativas da biblioteca da UTFPR. É muito importante entender que os desenvolvedores do template não têm relação direta com a biblioteca ou com a ABNT. Ou seja, não são os desenvolvedores do template que ditam as regras e normas dos textos que devem ser entregues à biblioteca.

%% É válido informar também, que como não há uma equipe dedicada e especializada, o tempo para colaborar com o template é curto. Desta forma, pode ser que não sejam empregadas as melhores técnicas, métodos e ferramentas para o desenvolvimento do template. Também pode acontecer do template não atender completamente todos os anseios e exigências da ABNT e da biblioteca, pois por exemplo, muitas regras de redação possuem questões interpretativas. Assim, o template sempre estará em contínua evolução e seria extremamente interessante que as pessoas (alunos, professores, técnicos e entusiastas) colaborarem com a evolução do template. Toda ajuda será bem vinda! Isso pode ser feito enviando e-mail para os desenvolvedores, desta forma, assim que possível esses vão tentar melhorar o template.

%% O template é apenas mais uma ferramenta para o desenvolvimento de trabalhos para a biblioteca. Todavia, podem existir outros templates LaTeX. Assim como há templates em outros formatos, que não o LaTeX. O mais importante é que qualquer pessoa, utilizando a princípio qualquer ferramenta, pode desenvolver textos que atendem os requisitos da biblioteca apenas estudando, interpretando e seguindo as regras da UTFPR e da ABNT, que estão disponíveis na página Web da instituição. O template é só um facilitador.

%% Por fim, é necessário entender que infelizmente o ambiente LaTeX pode ser complexo e gerar resultados distintos dependendo do: sistema operacional, pacotes LaTeX utilizados, configurações alteradas, editor utilizado, a forma que está sendo redigida textos, figuras, etc. Assim não há como garantir que o resultado final será o esperado. Dito tudo isso, >>UTILIZE ESSE TEMPLATE POR SUA CONTA E RISCO<<. Os desenvolvedores e colaboradores deste template não se responsabilizam pelo resultado do uso deste template e se eximem de qualquer responsabilidade.
