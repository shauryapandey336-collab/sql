   CREATE TABLE sales_data (
       id SERIAL PRIMARY KEY,
       region VARCHAR(50),
       product VARCHAR(100),
       sales NUMERIC,
       order_date DATE
   );
   INSERT INTO sales_data (region, product, sales, order_date) VALUES
('North', 'Laptop', 1200.50, '2025-01-15'),
('South', 'Smartphone', 800.00, '2025-02-20'),
('East', 'Tablet', 450.75, '2025-03-05'),
('West', 'Headphones', 150.25, '2025-04-10'),
('North', 'Smartwatch', 300.00, '2025-05-18');

select *from sales_data;
CREATE OR REPLACE FUNCTION usp_summary()
RETURNS TABLE(region VARCHAR(50), total_sales NUMERIC) AS $$
BEGIN
   RETURN QUERY
   SELECT sd.region, SUM(sd.sales)
   FROM sales_data sd
   GROUP BY sd.region;
END;
$$ LANGUAGE plpgsql;


