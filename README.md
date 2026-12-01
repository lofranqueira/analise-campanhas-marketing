# Análise de Campanhas de Marketing e Conversão de Clientes

Projeto de análise de dados desenvolvido com **PostgreSQL, SQL e Python**, utilizando dados de campanhas de marketing direto de uma instituição bancária.

## Objetivo

Analisar os resultados de campanhas de marketing, identificar características associadas à conversão de clientes e investigar padrões relacionados ao perfil dos consumidores, canais de contato, histórico de campanhas e indicadores econômicos.

## Fonte dos dados

- **Dataset:** Bank Marketing
- **Instituição:** UCI Machine Learning Repository
- **Registros:** 41.188
- **Variáveis:** 21

Fonte: https://archive.ics.uci.edu/dataset/222/bank+marketing

## Ferramentas utilizadas

- PostgreSQL
- SQL
- Python
- Pandas
- Matplotlib
- Google Colab

## Etapas do projeto

1. Importação e exploração dos dados.
2. Verificação da qualidade e consistência dos dados.
3. Análise de conversão de clientes.
4. Análise do perfil dos consumidores.
5. Avaliação dos canais e características das campanhas.
6. Investigação do histórico de contatos.
7. Análise de indicadores econômicos.
8. Visualização e interpretação dos resultados.

## Principais resultados

- Taxa geral de conversão de **11,27%**.
- Estudantes apresentaram taxa de conversão de **31,43%**.
- Clientes acima de 60 anos apresentaram conversão de **45,49%**.
- O canal celular apresentou conversão de **14,74%**, contra 5,23% do telefone.
- Clientes com resultado positivo em campanhas anteriores apresentaram conversão de **65,11%**.
- Foi observada uma redução na taxa de conversão conforme aumentou o número de contatos na campanha atual.

## Observações metodológicas

As análises identificam associações entre variáveis e conversão, não relações de causa e efeito.

A variável `duration` foi analisada apenas retrospectivamente, pois sua informação só está disponível após o encerramento da ligação.

Grupos com poucas observações foram interpretados com cautela.

## Estrutura do projeto

```text
analise-campanhas-marketing/
│
├── analise_campanhas_marketing.ipynb
├── analises_campanhas_marketing.sql
├── indicadores_campanhas_marketing.csv
└── README.md
```

## Resultado esperado

Transformar dados de campanhas de marketing em indicadores e análises que contribuam para compreender o comportamento dos clientes e avaliar o desempenho das estratégias de contato.