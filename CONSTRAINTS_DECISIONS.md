# Database Constraint Decisions

**Project:** Week 1 SQL Engineering
**Date:** 2026-11-25
**Status:** Accepted

---

## 1. Purpose

This document explains the reasoning behind the constraints and deletion rules used in the database.

## 2. Referential Integrity Decisions

### 2.1 Orders → Order Items

**Constraint:** `fk_order_items_order_id`

**Decision:** `ON DELETE CASCADE`

**Rationale:** An order item only exists because an order exists. Once an order is deleted, its individual items no longer have a meaningful parent record. Keeping them would leave behind orphaned records that serve no useful purpose.

**Consequences:** Deleting an order automatically removes all its associated order items. This keeps the database clean without requiring us to manually delete each item first.

### 2.2 Customers → Orders

**Constraint:** `fk_orders_customer`

**Decision:** `ON DELETE RESTRICT`

**Rationale:** An order is part of a customer's purchase history. Deleting a customer shouldn't automatically erase that history, particularly because orders may contain important information about previous transactions.

**Consequences:** PostgreSQL prevents a customer from being deleted while they still have associated orders. This protects historical order data from being accidentally lost.

### 2.3 Orders → Payments

**Constraint:** `fk_payments_order`

**Decision:** `ON DELETE RESTRICT`

**Rationale:** Payments represent actual financial transactions. They need to remain traceable even if someone later wants to remove an order. Automatically deleting payment records alongside an order could destroy important financial history.

**Consequences:** An order cannot be deleted while payment records still reference it. This ensures that deleting an order cannot inadvertently remove its associated financial records.

### 2.4 Products → Order Items

**Constraint:** `fk_order_items_product_id`

**Decision:** `ON DELETE RESTRICT`

**Rationale:** Order items record which products were purchased, including the quantity and the price paid at the time. Even if a product is no longer being sold, its previous purchases remain part of the transaction history. Deleting the product could compromise the integrity of those records.

**Consequences:** PostgreSQL prevents a product from being deleted while existing order items reference it. Instead, products that are no longer available can be marked as discontinued using `discontinued_at`, allowing the historical records to remain intact.

## 3. Summary

The deletion rules are based on how each relationship behaves in the real world.

- **Dependent records:** Order items are removed when their parent order is deleted because they have no independent purpose without it.
- **Historical records:** Customers, orders and products are protected from deletion when doing so would compromise existing transaction history.
- **Financial records:** Payments are explicitly protected to prevent financial history from being accidentally lost.

The overall approach prioritises data integrity and historical traceability, while allowing dependent records to be cleaned up automatically where appropriate.
