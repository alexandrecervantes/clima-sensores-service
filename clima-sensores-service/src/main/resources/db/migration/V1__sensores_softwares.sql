CREATE SCHEMA IF NOT EXISTS sensores;
CREATE TABLE sensores.sensor (
 id UUID PRIMARY KEY, nome VARCHAR(120) NOT NULL UNIQUE, tipo VARCHAR(40) NOT NULL,
 descricao TEXT, unidade_medida VARCHAR(40), ativo BOOLEAN NOT NULL DEFAULT TRUE,
 criado_em TIMESTAMPTZ NOT NULL DEFAULT now(), atualizado_em TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE sensores.software_coleta (
 id UUID PRIMARY KEY, nome VARCHAR(160) NOT NULL UNIQUE, url VARCHAR(1000) NOT NULL,
 tipo VARCHAR(30) NOT NULL CHECK (tipo IN ('SOFTWARE_LIVRE','PROPRIETARIO')),
 objetivo TEXT NOT NULL, variaveis_monitoradas JSONB NOT NULL,
 ativo BOOLEAN NOT NULL DEFAULT TRUE, criado_em TIMESTAMPTZ NOT NULL DEFAULT now(),
 atualizado_em TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE sensores.estacao_sensor (
 estacao_id UUID NOT NULL, sensor_id UUID NOT NULL REFERENCES sensores.sensor(id),
 PRIMARY KEY(estacao_id,sensor_id)
);
CREATE TABLE sensores.estacao_software (
 estacao_id UUID NOT NULL, software_id UUID NOT NULL REFERENCES sensores.software_coleta(id),
 PRIMARY KEY(estacao_id,software_id)
);
CREATE TABLE sensores.historico_item (
 id UUID PRIMARY KEY, item_tipo VARCHAR(20) NOT NULL, item_id UUID NOT NULL,
 evento VARCHAR(40) NOT NULL, descricao TEXT, ocorrido_em TIMESTAMPTZ NOT NULL DEFAULT now()
);
