SET search_path to "inventory";

CREATE TABLE inventory(
                             product_id serial primary key ,
                             product_name varchar(100),
                             quantity INT
);
INSERT INTO inventory (product_id, product_name, quantity) VALUES
                                                              (1, 'Laptop Dell', 50),
                                                              (2, 'Chuột Logitech', 10),
                                                              (3, 'Bàn phím cơ', 3);


CREATE OR REPLACE PROCEDURE check_stock(
    p_id INT, p_quantity NUMERIC
)
    LANGUAGE plpgsql
AS $$
    DECLARE v_stock INT;
BEGIN
    SELECT quantity
    INTO v_stock
    FROM inventory
    WHERE p_id = product_id;
    IF v_stock < p_quantity THEN
    RAISE EXCEPTION 'Không đủ hàng trong kho';
    ELSE
    RAISE NOTICE 'Đủ hàng trong kho';
    end if;
END;
$$;

CALL check_stock(1,100);