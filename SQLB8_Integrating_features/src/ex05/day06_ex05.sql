COMMENT ON TABLE person_discounts
IS 'Таблица хранит персональные скидки клиентов в пиццериях';

COMMENT ON COLUMN person_discounts.id 
IS 'Уникальный идентификатор записи';

COMMENT ON COLUMN person_discounts.person_id 
IS 'Идентификатор клиента';

COMMENT ON COLUMN person_discounts.pizzeria_id 
IS 'Идентификатор пиццерии';

COMMENT ON COLUMN person_discounts.discount 
IS 'Размер скидки в процентах от 0 до 100 процентов';
