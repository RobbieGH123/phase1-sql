# Unnormalised state -- Initial Diagnosis

- Comma seperated value stored in individual cells breaking 1NF stating that each cell shold contain **one** value
  - Preventing efficient filtering
  - Preventing efficient updates and deletions

**_I cannot determine 2NF and 3NF compliance without establishing keys and dependencies._**

### Why?

- 2NF requires knowledge of whether
  - a. There is a Composite Key being used
  - b. Whether a column depends on only part of this composite key

- 3NF requires identification of a non-key columns dependence on another non-key column rather than directly on the key

# Mental Challenge: Propose Changes

1. Having each row contain order_id, product_id as primary keys and adding a quantity column makes this satisfy 1NF.

-> _However_ this results in a partial dependency as columns such as product name are solvable via the product ID alone

Composite primary key:
(order_id, product_id)

Partial dependency:
product_id → product_name

Solution:
Move product_name into the products table.

2. So the second proposed change would be to split the table into two tables 1 representing products and one representing order items

-> _However_ the customer email column is still dependent on a non key column Thus being the customer ID column breaking 3rd Norm form

order_id → customer_id
customer_id → customer_email
customer_id → customer_name
customer_id → customer_tier

3. I'd have a customers table containing customer specific information

## Final 3NF Structure

### 1. Customers

| Column         | Key | Description                    |
| -------------- | --- | ------------------------------ |
| customer_id    | PK  | Uniquely identifies a customer |
| customer_name  | —   | Customer's name                |
| customer_email | —   | Customer's email               |
| customer_tier  | —   | Customer's membership tier     |

### 2. Products

| Column       | Key | Description                     |
| ------------ | --- | ------------------------------- |
| product_id   | PK  | Uniquely identifies a product   |
| product_name | —   | Product's name                  |
| unit_price   | -   | Current catalogue selling price |

### 3. Orders

| Column      | Key | Description                      |
| ----------- | --- | -------------------------------- |
| order_id    | PK  | Uniquely identifies an order     |
| customer_id | FK  | References customers.customer_id |
| order_date  | —   | Date the order was placed        |

### 4. Order Items

| Column                 | Key    | Description                    |
| ---------------------- | ------ | ------------------------------ |
| order_id               | PK, FK | References orders.order_id     |
| product_id             | PK, FK | References products.product_id |
| quantity               | —      | Number of units purchased      |
| unit_price_at_purchase | —      | Price charged at purchase time |

**Composite primary key:** (order_id, product_id)

Finally I need to introduce a payment table documenting a record of financial transactions associated with an order, examples such as the payment method and amount.

One order might be split across multiple payment methods.

### 5. Payments

| Column         | Key | Description                               |
| -------------- | --- | ----------------------------------------- |
| payment_id     | PK  | Identifies an indivudal payment           |
| order_id       | FK  | Links the payment to an order             |
| payment_method | -   | Card? cash?                               |
| payment_amount | -   | How much was paid by this specific method |

The foreign key belongs in Payments rather than Orders because it links a payment back to a specific order.

if I put payment ID inside orders I'd need multiple payment ID columns to represent multiple payments, or I would have to repeat the order information across multiple rows.
