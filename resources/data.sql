INSERT INTO public.order_status (status_name) VALUES
('Новый'),
('Подтвержден'),
('В обработке'),
('Отправлен'),
('В пути'),
('Доставлен'),
('Отменен'),
('Возврат'),
('Возвращен'),
('Завершен')
ON CONFLICT (status_name) DO NOTHING;

-- Заполнение таблицы продуктов
INSERT INTO public.product (description, price, quantity, category) VALUES
('Смартфон Samsung Galaxy S23', 79999.00, 25, 'Смартфоны'),
('Ноутбук ASUS VivoBook 15', 54999.00, 15, 'Ноутбуки'),
('Наушники Sony WH-1000XM4', 24999.00, 30, 'Аудио'),
('Телевизор LG OLED 55"', 89999.00, 10, 'Телевизоры'),
('Кофемашина DeLonghi', 32999.00, 8, 'Бытовая техника'),
('Фотокамера Canon EOS R50', 45999.00, 12, 'Фототехника'),
('Игровая консоль PlayStation 5', 49999.00, 5, 'Игровые консоли'),
('Умные часы Apple Watch Series 9', 32999.00, 20, 'Гаджеты'),
('Планшет iPad Air 10.9"', 61999.00, 18, 'Планшеты'),
('Монитор Dell 27" 4K', 27999.00, 22, 'Мониторы')
ON CONFLICT DO NOTHING;

-- Заполнение таблицы клиентов
INSERT INTO public.customer (first_name, last_name, phone, email) VALUES
('Иван', 'Петров', '+79161234567', 'ivan.petrov@mail.ru'),
('Мария', 'Сидорова', '+79162345678', 'maria.sidorova@mail.ru'),
('Алексей', 'Козлов', '+79163456789', 'aleksey.kozlov@mail.ru'),
('Елена', 'Николаева', '+79164567890', 'elena.nikolaeva@mail.ru'),
('Дмитрий', 'Васильев', '+79165678901', 'dmitry.vasilev@mail.ru'),
('Ольга', 'Морозова', '+79166789012', 'olga.morozova@mail.ru'),
('Сергей', 'Павлов', '+79167890123', 'sergey.pavlov@mail.ru'),
('Анна', 'Федорова', '+79168901234', 'anna.fedorova@mail.ru'),
('Михаил', 'Семенов', '+79169012345', 'mikhail.semenov@mail.ru'),
('Татьяна', 'Иванова', '+79160123456', 'tatyana.ivanova@mail.ru')
ON CONFLICT (email) DO NOTHING;

-- Заполнение таблицы заказов
INSERT INTO public.orders (product_id, customer_id, order_date, quantity, status_id, total_amount) VALUES
(1, 1, '2024-01-15 10:30:00', 1, (SELECT id FROM public.order_status WHERE status_name = 'Доставлен'), 79999.00),
(2, 2, '2024-01-16 14:20:00', 1, (SELECT id FROM public.order_status WHERE status_name = 'В пути'), 54999.00),
(3, 3, '2024-01-17 16:45:00', 2, (SELECT id FROM public.order_status WHERE status_name = 'Отправлен'), 49998.00),
(4, 4, '2024-01-18 09:15:00', 1, (SELECT id FROM public.order_status WHERE status_name = 'В обработке'), 89999.00),
(5, 5, '2024-01-19 11:30:00', 1, (SELECT id FROM public.order_status WHERE status_name = 'Подтвержден'), 32999.00),
(6, 6, '2024-01-20 13:40:00', 1, (SELECT id FROM public.order_status WHERE status_name = 'Новый'), 45999.00),
(7, 7, '2024-01-21 15:50:00', 1, (SELECT id FROM public.order_status WHERE status_name = 'Отменен'), 49999.00),
(8, 8, '2024-01-22 17:25:00', 1, (SELECT id FROM public.order_status WHERE status_name = 'Возврат'), 32999.00),
(9, 9, '2024-01-23 12:10:00', 1, (SELECT id FROM public.order_status WHERE status_name = 'Возвращен'), 61999.00),
(10, 10, '2024-01-24 08:45:00', 1, (SELECT id FROM public.order_status WHERE status_name = 'Завершен'), 27999.00)
ON CONFLICT DO NOTHING;