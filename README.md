# Simulação de Intervalos de Confiança — Exercício 2

Projeto em **R** derivado do trabalho final da disciplina, focado na cobertura de intervalos de confiança para a média de uma normal com variância conhecida.

## Problema resolvido

Simular 150 amostras de tamanho 100 da distribuição `N(25, 36)` e avaliar quantos intervalos de confiança de 90% contêm a média verdadeira.

## O que o script entrega

- base simulada com média amostral e limites do intervalo por repetição;
- exportação em CSV (e em `.xlsx`, se o `openxlsx` estiver instalado);
- gráfico de cobertura e um resumo em texto.

## Stack

- R (>= 4.0)
- openxlsx (**opcional** — apenas para exportar `.xlsx`; o script funciona sem ele)

## Estrutura

```text
simulacao-intervalos-confianca-ex2/
├── README.md
├── packages.R
├── data/
│   ├── raw/
│   │   └── base_ex2_original.xlsx   # artefato original do trabalho (referência, versionado)
│   └── processed/                   # base_ex2.csv / .xlsx (gerado)
├── outputs/
│   ├── graf_ex2_original.png        # artefato original (referência, versionado)
│   ├── graf_ex2.png                 # gerado
│   └── resumo_ex2.txt               # gerado
└── src/
    └── simulacao_ic_ex2.R
```

## Dados

Não há dados de entrada: o script **simula tudo** (`set.seed(123)` garante reprodutibilidade).
Os arquivos com sufixo `_original` são cópias do trabalho original, mantidas como referência e versionadas.

## Como executar

A partir da **raiz do projeto**:

```bash
Rscript src/simulacao_ic_ex2.R
```

Para habilitar a exportação `.xlsx` (opcional): `install.packages("openxlsx")`.

## Resultado esperado

- `data/processed/base_ex2.csv` (e `base_ex2.xlsx`, se `openxlsx`);
- `outputs/graf_ex2.png` — cobertura dos intervalos;
- `outputs/resumo_ex2.txt` — cobertura percentual (próxima de 90%).

## Licença

Código sob a [licença MIT](LICENSE). Dados, enunciados e outros materiais de terceiros seguem os termos de origem.
