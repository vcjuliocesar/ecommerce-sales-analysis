# ecommerce-sales-analysis

### Database initialization

The Northwind database initialization script was adapted
for the PostgreSQL Docker environment.

Changes:

- Removed database creation and deletion statements.
- Removed database-specific owner and locale configuration.
- Removed the explicit database connection command.
- Database creation is managed by Docker Compose.
