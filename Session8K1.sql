SET search_path to "order";

CREATE TABLE order_detail(
    id serial primary key ,
    order_id INT,
    product_name varchar(100),
    quantity INT,
    unit_price NUMERIC
);
INSERT INTO order_detail (order_id, product_name, quantity, unit_price) VALUES
                                                                            (1, 'Laptop Dell', 2, 150000),
                                                                            (1, 'Chuột Logitech', 1, 50000),
                                                                            (2, 'Laptop Dell', 1, 150000),
                                                                            (2, 'Bàn phím cơ', 3, 70000);


CREATE OR REPLACE PROCEDURE calculate_order_total(
    order_id_input INT,
    OUT total NUMERIC
)
    LANGUAGE plpgsql
AS $$
BEGIN
    SELECT COALESCE(SUM(quantity * unit_price), 0)
    INTO total
    FROM order_detail
    WHERE order_id = order_id_input;
END;
$$;


CALL calculate_order_total(1,NULL);

