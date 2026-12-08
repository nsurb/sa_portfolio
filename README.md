# sa_portfolio
# Портфолио системного аналитика_Наталья Сурбасева_проект « Система Уведомлений»
Здесь собраны артефакты системного анализа по проекту: требования, архитектурные схемы (C4), макеты интерфейсов, проектирование базы данных (ERD и SQL) и спецификации интеграций.
## Содержание проекта
### 1. [Требования (`01-requirements`)](01-requirements/)
- [Бизнес-требования и функциональные требования](01-requirements/business-requirements.md)
- [Нефункциональные требования (NFR)](01-requirements/nfr.md)
- [Пользовательские истории (User Stories) и критерии приёмки](01-requirements/user-stories.md)
- [Сценарии использования (Use Cases)](01-requirements/use-cases.md)

### 2. [Архитектура (`02-architecture`)](02-architecture/)
- [Описание сервисов и компонентов](02-architecture/services-description.md)
- [Диаграмма контекста (C4 Context)](02-architecture/c4-context.png)
- [Диаграмма контейнеров (C4 Container)](02-architecture/c4-container.png)

### 3. [Макеты интерфейса (`03-mockups`)](03-mockups/)
- [Описание и ссылки на макеты](03-mockups/README.md)

### 4. [База данных (`04-database`)](04-database/)
- [ER-диаграмма базы данных](04-database/erd.png)
- [DDL-скрипт создания таблиц](04-database/ddl/create_tables.sql)
- [DML-скрипт добавления данных (INSERT)](04-database/dml/insert_examples.sql)
- [DML-скрипт обновления данных (UPDATE)](04-database/dml/update_examples.sql)
- [DML-скрипт выборки данных (SELECT)](04-database/dml/select_examples.sql)

### 5. [Интеграции (`05-integrations`)](05-integrations/)
- [Спецификация интеграций (REST + Kafka + gRPC)](05-integrations/integration-spec.md)
- [OpenAPI-спецификация (REST API)](05-integrations/openapi.yaml)
- [Proto-файл (gRPC контракт)](05-integrations/proto/notification.proto)
