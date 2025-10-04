-- Создание схемы базы данных для интернет-магазина

-- Справочник статусов заказов
CREATE TABLE IF NOT EXISTS order_status (
    id SERIAL PRIMARY KEY,
    status_name VARCHAR(50) NOT NULL UNIQUE
);
COMMENT ON TABLE order_status IS 'Справочник возможных статусов заказов';
COMMENT ON COLUMN order_status.id IS 'Уникальный идентификатор статуса';
COMMENT ON COLUMN order_status.status_name IS 'Наименование статуса заказа';

-- Таблица категорий продуктов (добавлена для нормализации)
CREATE TABLE IF NOT EXISTS product_category (
    id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE
);
COMMENT ON TABLE product_category IS 'Справочник категорий товаров';
COMMENT ON COLUMN product_category.id IS 'Уникальный идентификатор категории';
COMMENT ON COLUMN product_category.category_name IS 'Наименование категории';

-- Таблица продуктов
CREATE TABLE IF NOT EXISTS product (
    id SERIAL PRIMARY KEY,
    description TEXT NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    quantity INTEGER NOT NULL CHECK (quantity >= 0),
    category_id INTEGER NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
COMMENT ON TABLE product IS 'Таблица товаров магазина';
COMMENT ON COLUMN product.id IS 'Уникальный идентификатор товара';
COMMENT ON COLUMN product.description IS 'Описание товара';
COMMENT ON COLUMN product.price IS 'Стоимость товара (должна быть >= 0)';
COMMENT ON COLUMN product.quantity IS 'Количество товара на складе (должно быть >= 0)';
COMMENT ON COLUMN product.category_id IS 'Внешний ключ к категории товара';

-- Таблица клиентов
CREATE TABLE IF NOT EXISTS customer (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
COMMENT ON TABLE customer IS 'Таблица клиентов магазина';
COMMENT ON COLUMN customer.id IS 'Уникальный идентификатор клиента';
COMMENT ON COLUMN customer.first_name IS 'Имя клиента';
COMMENT ON COLUMN customer.last_name IS 'Фамилия клиента';
COMMENT ON COLUMN customer.phone IS 'Телефон клиента';
COMMENT ON COLUMN customer.email IS 'Email клиента (уникальный)';

-- Таблица заказов
CREATE TABLE IF NOT EXISTS order (
    id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL,
    customer_id INTEGER NOT NULL,
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    status_id INTEGER NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount >= 0)
);
COMMENT ON TABLE order IS 'Таблица заказов';
COMMENT ON COLUMN order.id IS 'Уникальный идентификатор заказа';
COMMENT ON COLUMN order.product_id IS 'Внешний ключ к товару';
COMMENT ON COLUMN order.customer_id IS 'Внешний ключ к клиенту';
COMMENT ON COLUMN order.order_date IS 'Дата и время создания заказа';
COMMENT ON COLUMN order.quantity IS 'Количество товара в заказе (должно быть > 0)';
COMMENT ON COLUMN order.status_id IS 'Внешний ключ к статусу заказа';
COMMENT ON COLUMN order.total_amount IS 'Общая сумма заказа (должна быть >= 0)';

-- Создание внешних ключей
ALTER TABLE product
ADD CONSTRAINT fk_product_category
FOREIGN KEY (category_id) REFERENCES product_category(id);

ALTER TABLE order
ADD CONSTRAINT fk_order_product
FOREIGN KEY (product_id) REFERENCES product(id);

ALTER TABLE order
ADD CONSTRAINT fk_order_customer
FOREIGN KEY (customer_id) REFERENCES customer(id);

ALTER TABLE order
ADD CONSTRAINT fk_order_status
FOREIGN KEY (status_id) REFERENCES order_status(id);

-- Создание индексов для улучшения производительности

-- Индексы по внешним ключам
CREATE INDEX IF NOT EXISTS idx_product_category_id ON product(category_id);
CREATE INDEX IF NOT EXISTS idx_order_product_id ON order(product_id);
CREATE INDEX IF NOT EXISTS idx_order_customer_id ON order(customer_id);
CREATE INDEX IF NOT EXISTS idx_order_status_id ON order(status_id);

-- Индекс по дате заказа для быстрого поиска заказов по дате
CREATE INDEX IF NOT EXISTS idx_order_date ON order(order_date);

-- Дополнительные индексы для часто используемых запросов
CREATE INDEX IF NOT EXISTS idx_customer_email ON customer(email);
CREATE INDEX IF NOT EXISTS idx_product_price ON product(price);

-- Вставка начальных данных в справочники
INSERT INTO order_status (status_name) VALUES
    ('Новый'),
    ('Подтвержден'),
    ('В обработке'),
    ('Отправлен'),
    ('Доставлен'),
    ('Отменен')
ON CONFLICT (status_name) DO NOTHING;

INSERT INTO product_category (category_name) VALUES
    ('Электроника'),
    ('Одежда'),
    ('Книги'),
    ('Дом и сад'),
    ('Спорт')
ON CONFLICT (category_name) DO NOTHING;