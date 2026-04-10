CREATE DATABASE alke_wallet;
USE alke_wallet;

CREATE TABLE moneda (
    currency_id INT AUTO_INCREMENT PRIMARY KEY,
    currency_name VARCHAR(50),
    currency_symbol VARCHAR(10)
);

CREATE TABLE usuario (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    correo VARCHAR(100) UNIQUE,
    contrasena VARCHAR(255),
    saldo DECIMAL(10,2) DEFAULT 0,
    currency_id INT,
    FOREIGN KEY (currency_id) REFERENCES moneda(currency_id)
);

CREATE TABLE transaccion (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    sender_user_id INT,
    receiver_user_id INT,
    importe DECIMAL(10,2),
    transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sender_user_id) REFERENCES usuario(user_id),
    FOREIGN KEY (receiver_user_id) REFERENCES usuario(user_id)
);

-- DATOS DE PRUEBA
INSERT INTO moneda (currency_name, currency_symbol)
VALUES ('Peso Chileno', '$'), ('Dolar', 'USD');

INSERT INTO usuario (nombre, correo, contrasena, saldo, currency_id)
VALUES 
('Benja', 'benja@email.com', '1234', 1000, 1),
('nataly', 'nataly@email.com', '1234', 500, 2);

INSERT INTO transaccion (sender_user_id, receiver_user_id, importe)
VALUES (1, 2, 200);
