set search_path to product;

CREATE TABLE products (
    id serial primary key ,
    name varchar(100),
    price NUMERIC,
    discount_percent INT
);

INSERT INTO products (name, price, discount_percent) VALUES
                                                         ('Laptop', 20000000, 30),
                                                         ('Chuột', 500000, 60);


CREATE OR REPLACE PROCEDURE calculate_discount(
    p_id INT,
    OUT p_final_price NUMERIC
)
    LANGUAGE plpgsql
AS $$
DECLARE
    v_price NUMERIC;
    v_discount INT;
BEGIN
    SELECT price, discount_percent
    INTO v_price, v_discount
    FROM products
    WHERE id = p_id;
    IF v_discount > 50 THEN
        v_discount := 50;
    END IF;

    p_final_price := v_price - (v_price * v_discount / 100);
    UPDATE products
    SET price = p_final_price
    WHERE id = p_id;
END;
$$;


CALL calculate_discount(2, NULL);
SELECT p_final_price;