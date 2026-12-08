# Портфолио системного аналитика. Наталья Сурбасева. Проект «Система Уведомлений»

Здесь собраны артефакты системного анализа по проекту: требования, архитектурные схемы (C4), макеты интерфейсов, проектирование базы данных (ERD и SQL) и спецификации интеграций.

***

## Содержание проекта

### 1. [Требования (`01-requirements`)](01-requirements/)
- [Бизнес-требования и функциональные требования](01-requirements/business-requirements.md)
- [Нефункциональные требования (NFR)](01-requirements/nfr.md)
- [Пользовательские истории (User Stories) и критерии приемки](01-requirements/user-stories.md)
- [Сценарии использования (Use Cases)](01-requirements/use-cases.md)

### 2. [Архитектура (`02-architecture`)](02-architecture/)
- [Описание сервисов и компонентов](02-architecture/services-description.md)
- [Диаграмма контекста (C4 Context)](02-architecture/С4_С1%20система%20уведомлений.png)
- [Диаграмма контейнеров (C4 Container)](02-architecture/c4_notification_MCA.png)

### 3. [Макеты интерфейса (`03-mockups`)](03-mockups/)
- [Описание и ссылки на макеты](03-mockups/README.md)

### 4. [База данных (`04-database`)](04-database/)
- [ER-диаграмма базы данных](04-database/00_ERD.png)
- [Табличное описание сущностей БД](04-database/01_ERD_description.md)
- [DDL-скрипт создания таблиц](04-database/ddl_create_tables.sql)
- [DML-скрипт добавления данных (INSERT)](04-database/dml_insert_examples.sql)
- [DML-скрипт обновления данных (UPDATE)](04-database/dml_update_examples.sql)
- [DML-скрипт выборки данных (SELECT)](04-database/dml_select_examples.sql)

### 5. [Интеграции (`05-integrations`)](05-integrations/)
- [REST API: Создание шаблона уведомления (POST)](05-integrations/REST_POST.md)
- [REST API: Получение истории уведомлений (GET)](05-integrations/REST_GET.md)
- [gRPC-контракт: Обработка ошибок доставки Push](05-integrations/gRPC.md)
