
-- ============================================================
-- PROJETO: Análise de Campanhas de Marketing e Conversão
-- FERRAMENTA: PostgreSQL
-- BASE DE DADOS: Bank Marketing - UCI Machine Learning Repository
--
-- OBJETIVO:
-- Analisar os fatores associados à conversão de clientes
-- em campanhas de marketing direto de uma instituição bancária.
--
-- INDICADOR PRINCIPAL:
-- Taxa de conversão = clientes que aceitaram a oferta /
--                     total de contatos * 100
--
-- TABELA: campanhas_marketing
-- REGISTROS: 41.188
-- ============================================================


-- ============================================================
-- 1. INDICADORES GERAIS DA CAMPANHA
-- ============================================================

SELECT
    COUNT(*) AS total_registros,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversoes,
    COUNT(*) FILTER (WHERE y = 'no') AS nao_conversoes,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS taxa_conversao
FROM campanhas_marketing;


-- ============================================================
-- 2. QUALIDADE DOS DADOS
-- ============================================================

-- 2.1 Verificação de valores ausentes e categorias desconhecidas

SELECT
    COUNT(*) AS total_registros,
    COUNT(*) FILTER (WHERE age IS NULL) AS idade_ausente,
    COUNT(*) FILTER (WHERE job = 'unknown') AS profissao_desconhecida,
    COUNT(*) FILTER (WHERE marital = 'unknown') AS estado_civil_desconhecido,
    COUNT(*) FILTER (WHERE education = 'unknown') AS escolaridade_desconhecida,
    COUNT(*) FILTER (WHERE y IS NULL) AS resultado_ausente
FROM campanhas_marketing;


-- 2.2 Verificação de registros duplicados

SELECT
    COUNT(*) AS total_registros,
    COUNT(DISTINCT (
        age, job, marital, education, default_credit,
        housing, loan, contact, month, day_of_week,
        duration, campaign, pdays, previous, poutcome,
        emp_var_rate, cons_price_idx, cons_conf_idx,
        euribor3m, nr_employed, y
    )) AS registros_unicos
FROM campanhas_marketing;


-- ============================================================
-- 3. PERFIL DOS CLIENTES E TAXA DE CONVERSÃO
-- ============================================================

-- 3.1 Conversão por profissão

SELECT
    job AS profissao,
    COUNT(*) AS total_contatos,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversoes,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS taxa_conversao
FROM campanhas_marketing
GROUP BY job
ORDER BY taxa_conversao DESC;


-- 3.2 Conversão por estado civil

SELECT
    marital AS estado_civil,
    COUNT(*) AS total_contatos,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversoes,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS taxa_conversao
FROM campanhas_marketing
GROUP BY marital
ORDER BY taxa_conversao DESC;


-- 3.3 Conversão por escolaridade

SELECT
    education AS escolaridade,
    COUNT(*) AS total_contatos,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversoes,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS taxa_conversao
FROM campanhas_marketing
GROUP BY education
ORDER BY taxa_conversao DESC;


-- 3.4 Conversão por faixa etária

SELECT
    faixa_etaria,
    total_contatos,
    conversoes,
    ROUND(
        conversoes * 100.0 / total_contatos,
        2
    ) AS taxa_conversao
FROM (
    SELECT
        CASE
            WHEN age <= 30 THEN 'Até 30 anos'
            WHEN age <= 45 THEN '31 a 45 anos'
            WHEN age <= 60 THEN '46 a 60 anos'
            ELSE 'Acima de 60 anos'
        END AS faixa_etaria,
        COUNT(*) AS total_contatos,
        COUNT(*) FILTER (WHERE y = 'yes') AS conversoes
    FROM campanhas_marketing
    GROUP BY 1
) AS resultado
ORDER BY
    CASE faixa_etaria
        WHEN 'Até 30 anos' THEN 1
        WHEN '31 a 45 anos' THEN 2
        WHEN '46 a 60 anos' THEN 3
        ELSE 4
    END;


-- ============================================================
-- 4. CARACTERÍSTICAS DOS CONTATOS E DA CAMPANHA
-- ============================================================

-- 4.1 Conversão por canal de contato

SELECT
    contact AS canal_contato,
    COUNT(*) AS total_contatos,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversoes,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS taxa_conversao
FROM campanhas_marketing
GROUP BY contact
ORDER BY taxa_conversao DESC;


-- 4.2 Conversão por mês

SELECT
    month AS mes,
    COUNT(*) AS total_contatos,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversoes,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS taxa_conversao
FROM campanhas_marketing
GROUP BY month
ORDER BY
    CASE month
        WHEN 'jan' THEN 1
        WHEN 'feb' THEN 2
        WHEN 'mar' THEN 3
        WHEN 'apr' THEN 4
        WHEN 'may' THEN 5
        WHEN 'jun' THEN 6
        WHEN 'jul' THEN 7
        WHEN 'aug' THEN 8
        WHEN 'sep' THEN 9
        WHEN 'oct' THEN 10
        WHEN 'nov' THEN 11
        WHEN 'dec' THEN 12
    END;


-- 4.3 Conversão por dia da semana

SELECT
    day_of_week AS dia_semana,
    COUNT(*) AS total_contatos,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversoes,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS taxa_conversao
FROM campanhas_marketing
GROUP BY day_of_week
ORDER BY
    CASE day_of_week
        WHEN 'mon' THEN 1
        WHEN 'tue' THEN 2
        WHEN 'wed' THEN 3
        WHEN 'thu' THEN 4
        WHEN 'fri' THEN 5
    END;


-- 4.4 Conversão por quantidade de contatos na campanha atual

SELECT
    faixa_contatos,
    total_contatos,
    conversoes,
    ROUND(
        conversoes * 100.0 / total_contatos,
        2
    ) AS taxa_conversao
FROM (
    SELECT
        CASE
            WHEN campaign = 1 THEN '1 contato'
            WHEN campaign = 2 THEN '2 contatos'
            WHEN campaign = 3 THEN '3 contatos'
            WHEN campaign = 4 THEN '4 contatos'
            ELSE '5 ou mais contatos'
        END AS faixa_contatos,
        CASE
            WHEN campaign = 1 THEN 1
            WHEN campaign = 2 THEN 2
            WHEN campaign = 3 THEN 3
            WHEN campaign = 4 THEN 4
            ELSE 5
        END AS ordem,
        COUNT(*) AS total_contatos,
        COUNT(*) FILTER (WHERE y = 'yes') AS conversoes
    FROM campanhas_marketing
    GROUP BY 1, 2
) AS resultado
ORDER BY ordem;


-- 4.5 Conversão por duração da ligação

SELECT
    faixa_duracao,
    total_contatos,
    conversoes,
    ROUND(
        conversoes * 100.0 / total_contatos,
        2
    ) AS taxa_conversao
FROM (
    SELECT
        CASE
            WHEN duration <= 120 THEN 'Até 2 minutos'
            WHEN duration <= 300 THEN '2 a 5 minutos'
            WHEN duration <= 600 THEN '5 a 10 minutos'
            ELSE 'Acima de 10 minutos'
        END AS faixa_duracao,
        COUNT(*) AS total_contatos,
        COUNT(*) FILTER (WHERE y = 'yes') AS conversoes
    FROM campanhas_marketing
    GROUP BY 1
) AS resultado
ORDER BY
    CASE faixa_duracao
        WHEN 'Até 2 minutos' THEN 1
        WHEN '2 a 5 minutos' THEN 2
        WHEN '5 a 10 minutos' THEN 3
        ELSE 4
    END;


-- ============================================================
-- 5. HISTÓRICO DE CONTATOS E CAMPANHAS ANTERIORES
-- ============================================================

-- 5.1 Conversão por resultado da campanha anterior

SELECT
    poutcome AS resultado_anterior,
    COUNT(*) AS total_contatos,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversoes,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS taxa_conversao
FROM campanhas_marketing
GROUP BY poutcome
ORDER BY taxa_conversao DESC;


-- 5.2 Conversão por quantidade de contatos anteriores

SELECT
    faixa_contatos_anteriores,
    total_contatos,
    conversoes,
    ROUND(
        conversoes * 100.0 / total_contatos,
        2
    ) AS taxa_conversao
FROM (
    SELECT
        CASE
            WHEN previous = 0 THEN 'Nenhum contato anterior'
            WHEN previous = 1 THEN '1 contato anterior'
            WHEN previous = 2 THEN '2 contatos anteriores'
            WHEN previous = 3 THEN '3 contatos anteriores'
            ELSE '4 ou mais contatos anteriores'
        END AS faixa_contatos_anteriores,
        CASE
            WHEN previous = 0 THEN 1
            WHEN previous = 1 THEN 2
            WHEN previous = 2 THEN 3
            WHEN previous = 3 THEN 4
            ELSE 5
        END AS ordem,
        COUNT(*) AS total_contatos,
        COUNT(*) FILTER (WHERE y = 'yes') AS conversoes
    FROM campanhas_marketing
    GROUP BY 1, 2
) AS resultado
ORDER BY ordem;


-- 5.3 Conversão por dias desde o último contato

SELECT
    periodo_ultimo_contato,
    total_contatos,
    conversoes,
    ROUND(
        conversoes * 100.0 / total_contatos,
        2
    ) AS taxa_conversao
FROM (
    SELECT
        CASE
            WHEN pdays = 999 THEN 'Nunca contatado'
            WHEN pdays <= 30 THEN 'Até 30 dias'
            WHEN pdays <= 180 THEN '31 a 180 dias'
            ELSE 'Acima de 180 dias'
        END AS periodo_ultimo_contato,
        COUNT(*) AS total_contatos,
        COUNT(*) FILTER (WHERE y = 'yes') AS conversoes
    FROM campanhas_marketing
    GROUP BY 1
) AS resultado
ORDER BY
    CASE periodo_ultimo_contato
        WHEN 'Nunca contatado' THEN 1
        WHEN 'Até 30 dias' THEN 2
        WHEN '31 a 180 dias' THEN 3
        ELSE 4
    END;


-- ============================================================
-- 6. CARACTERÍSTICAS FINANCEIRAS DOS CLIENTES
-- ============================================================

-- 6.1 Conversão por financiamento habitacional

SELECT
    housing AS financiamento_habitacional,
    COUNT(*) AS total_contatos,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversoes,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS taxa_conversao
FROM campanhas_marketing
GROUP BY housing
ORDER BY taxa_conversao DESC;


-- 6.2 Conversão por empréstimo pessoal

SELECT
    loan AS emprestimo_pessoal,
    COUNT(*) AS total_contatos,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversoes,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS taxa_conversao
FROM campanhas_marketing
GROUP BY loan
ORDER BY taxa_conversao DESC;


-- 6.3 Conversão por situação de crédito

SELECT
    default_credit AS situacao_credito,
    COUNT(*) AS total_contatos,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversoes,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS taxa_conversao
FROM campanhas_marketing
GROUP BY default_credit
ORDER BY taxa_conversao DESC;


-- ============================================================
-- 7. INDICADORES ECONÔMICOS E TAXA DE CONVERSÃO
-- ============================================================

-- 7.1 Conversão por taxa de variação do emprego

SELECT
    emp_var_rate AS taxa_variacao_emprego,
    COUNT(*) AS total_contatos,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversoes,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS taxa_conversao
FROM campanhas_marketing
GROUP BY emp_var_rate
ORDER BY emp_var_rate;


-- 7.2 Conversão por índice de preços ao consumidor

SELECT
    cons_price_idx AS indice_precos,
    COUNT(*) AS total_contatos,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversoes,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS taxa_conversao
FROM campanhas_marketing
GROUP BY cons_price_idx
ORDER BY cons_price_idx;


-- 7.3 Conversão por índice de confiança do consumidor

SELECT
    cons_conf_idx AS indice_confianca,
    COUNT(*) AS total_contatos,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversoes,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS taxa_conversao
FROM campanhas_marketing
GROUP BY cons_conf_idx
ORDER BY cons_conf_idx;


-- 7.4 Conversão por faixa da taxa Euribor

SELECT
    faixa_euribor,
    total_contatos,
    conversoes,
    ROUND(
        conversoes * 100.0 / total_contatos,
        2
    ) AS taxa_conversao
FROM (
    SELECT
        CASE
            WHEN euribor3m <= 1.0 THEN 'Até 1,0'
            WHEN euribor3m <= 2.0 THEN 'Acima de 1,0 até 2,0'
            WHEN euribor3m <= 3.0 THEN 'Acima de 2,0 até 3,0'
            WHEN euribor3m <= 4.0 THEN 'Acima de 3,0 até 4,0'
            ELSE 'Acima de 4,0'
        END AS faixa_euribor,
        CASE
            WHEN euribor3m <= 1.0 THEN 1
            WHEN euribor3m <= 2.0 THEN 2
            WHEN euribor3m <= 3.0 THEN 3
            WHEN euribor3m <= 4.0 THEN 4
            ELSE 5
        END AS ordem,
        COUNT(*) AS total_contatos,
        COUNT(*) FILTER (WHERE y = 'yes') AS conversoes
    FROM campanhas_marketing
    GROUP BY 1, 2
) AS resultado
ORDER BY ordem;


-- 7.5 Conversão por número de empregados

SELECT
    nr_employed AS numero_empregados,
    COUNT(*) AS total_contatos,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversoes,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS taxa_conversao
FROM campanhas_marketing
GROUP BY nr_employed
ORDER BY nr_employed;
