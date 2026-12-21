# Jaffle Shop Analytics

dbt Core project for Jaffle Shop, run by Hevo Transformer.

- **Sources** are raw customers, orders and payments, loaded from MySQL into Snowflake by a Hevo pipeline.
- **Models** are staging views plus the `customers` and `orders` marts.
- **Environments** are Production (`main`) and Staging (`staging`), managed in Hevo.
- **CI** runs on every pull request in Hevo, building changed models and running all tests.
