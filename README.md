# Makeup Database Project

A PostgreSQL relational database system for managing a makeup store, including products, brands, customer orders, and reviews.

## Project Overview

This project demonstrates understanding of database design and SQL querying, including:
- Relational schema design with 8 interconnected tables
- Primary and foreign key relationships
- Constraints (CHECK, NOT NULL, UNIQUE)
- DELETE cascade rules (RESTRICT, CASCADE, SET NULL)
- Complex SQL queries with JOINs, aggregation, and filtering
- Inventory and order management

## Database Schema

The database contains 8 tables:

1. **brands** - Makeup brands (MAC, Sephora, Fenty Beauty, etc.)
2. **categories** - Product categories (Face, Eyes, Lips, Brushes, Skincare)
3. **products** - Makeup products with pricing and descriptions
4. **shades** - Color variants/shades for each product
5. **customers** - Customer information and contact details
6. **orders** - Customer orders with timestamps and status
7. **order_items** - Individual items in each order
8. **inventory** - Stock tracking per product and shade

## Getting Started

### Setup

1. Create the database:
```bash
createdb -U postgres makeup_db
```

2. Load the schema:
```bash
psql -U postgres -d makeup_db -f makeup_schema.sql
```

3. Load sample data:
```bash
psql -U postgres -d makeup_db -f makeup_data.sql
```

4. Verify tables were created:
```bash
psql -U postgres -d makeup_db -c "\dt"
```

## Practice Queries

The project includes 10 SQL queries demonstrating various techniques:

1. **Customers with contact info** - Basic SELECT and CONCAT
2. **Products with brands and prices** - Simple JOIN
3. **Orders with customer names** - JOIN aggregation
4. **Products by category** - JOIN with filtering
5. **Top 5 most expensive products** - ORDER BY and LIMIT
6. **Top 10 bestselling products** - Multiple JOINs with SUM and GROUP BY
7. **Customer reviews** - Multi-table JOIN with aggregation
8. **Low inventory products** - WHERE clause with JOIN
9. **Customers with multiple orders** - GROUP BY with HAVING clause
10. **Average price by category** - Aggregate functions with GROUP BY

Run all queries:
```bash
psql -U postgres -d makeup_db -f makeup_queries.sql
```

## Sample Data

Includes:
- 15 makeup brands
- 5 product categories
- 25 products with 36 color shades
- 25 customers
- 35 orders with 63 line items
- 30 product reviews
- 36 inventory records

## Key Design Decisions

- **Shades table**: Enables multiple color variants per product without data duplication
- **Order items table**: Tracks each product in an order separately, allowing for flexible order management
- **Inventory table**: Separate from products to track stock by product AND shade combination
- **Foreign key constraints**: ON DELETE RESTRICT prevents accidental deletion of referenced data, CASCADE maintains referential integrity, SET NULL allows flexible associations
- **CHECK constraints**: Validates data integrity (prices > 0, ratings 1-5, quantities >= 0)

## Learning Outcomes

This project reinforces:
- Table relationships and cardinality (one-to-many, many-to-many)
- Constraint enforcement and data validation
- Multi-table JOINs (2, 3, and 4-table joins)
- Aggregate functions (COUNT, SUM, AVG)
- GROUP BY and HAVING for aggregation and filtering
- ORDER BY and LIMIT for sorting and pagination
- String manipulation with CONCAT
- WHERE clauses with date and numeric filtering

## Git Workflow

This project demonstrates a complete git workflow:
```bash
git clone https://github.com/faakbari/makeup-db.git
cd makeup-db
git add .
git commit -m "descriptive message"
git push origin main
```
