CREATE TABLE IF NOT EXISTS usuario (
    id    BIGSERIAL PRIMARY KEY,
    nome  VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    senha VARCHAR(100) NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS produto (
    id        BIGSERIAL PRIMARY KEY,
    nome      VARCHAR(120) NOT NULL,
    descricao VARCHAR(255) NOT NULL DEFAULT '',
    preco     NUMERIC(10,2) NOT NULL CHECK (preco >= 0),
    ativo     BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS pedido (
    id         BIGSERIAL PRIMARY KEY,
    usuario_id BIGINT NOT NULL REFERENCES usuario (id),
    data_hora  TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    total      NUMERIC(12,2) NOT NULL CHECK (total >= 0)
);

CREATE TABLE IF NOT EXISTS pedido_item (
    id             BIGSERIAL PRIMARY KEY,
    pedido_id      BIGINT NOT NULL REFERENCES pedido (id) ON DELETE CASCADE,
    produto_id     BIGINT NOT NULL REFERENCES produto (id),
    quantidade     INTEGER NOT NULL CHECK (quantidade > 0),
    preco_unitario NUMERIC(10,2) NOT NULL CHECK (preco_unitario >= 0)
);

INSERT INTO usuario (nome, email, senha, ativo) VALUES
    ('Carlos Lima', 'carlos@email.com', '123456', TRUE),
    ('Ana Beatriz Santos', 'ana@email.com', '123456', TRUE),
    ('Usuário Inativo', 'inativo@email.com', '123456', FALSE);

INSERT INTO produto (nome, descricao, preco, ativo) VALUES
    ('Teclado Mecânico RGB', 'Switch blue, layout ABNT2, iluminação RGB.', 249.90, TRUE),
    ('Mouse Gamer 7200 DPI', '6 botões programáveis e sensor óptico.', 129.90, TRUE),
    ('Monitor 24" Full HD', 'Painel IPS, 75 Hz, entradas HDMI e VGA.', 899.00, TRUE),
    ('Headset USB com Microfone', 'Som estéreo e almofadas confortáveis.', 189.90, TRUE),
    ('Webcam Full HD 1080p', 'Microfone embutido e foco automático.', 159.90, TRUE),
    ('SSD 480 GB SATA', 'Leitura de até 550 MB/s.', 219.90, TRUE),
    ('Memória RAM 16 GB DDR4', '3200 MHz, para desktop.', 289.90, TRUE),
    ('Hub USB-C 7 em 1', 'HDMI, USB 3.0, leitor de cartão e PD.', 179.90, TRUE),
    ('Produto Descontinuado', 'Não deve aparecer na loja (ativo = false).', 99.90, FALSE);
