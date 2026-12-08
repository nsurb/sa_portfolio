```mermaid
erDiagram
    user ||--o{ user_device : "имеет"
    user ||--o{ user_service : "настраивает"
    service ||--o{ user_service : "входит в"
    service ||--o{ notification_template : "владеет"
    category ||--o{ notification_template : "определяет правила"
    notification_template ||--o{ notification_template_text : "содержит"
    user ||--o{ outbox : "получает"
    notification_template_text ||--o{ outbox : "используется в"
    outbox ||--o{ delivery_attempt : "порождает"

    user {
        varchar user_id PK
        varchar phone
        varchar email
        varchar timezone
        bool is_active
        timestamp created_dt
        timestamp updated_dt
    }
    user_device {
        int id PK
        varchar user_id FK
        varchar push_token
        varchar platform
        bool is_active
        timestamp updated_dt
    }
    user_service {
        int id PK
        varchar user_id FK
        int service_id FK
        bool is_allowed
        timestamp updated_dt
    }
    service {
        int id PK
        varchar name
        varchar description
    }
    category {
        int id PK
        string category
        bool requires_consent
        bool quiet_hours
        int priority
    }
    notification_template {
        int id PK
        varchar template_id
        int category_id FK
        int service_id FK
        varchar name
        varchar created_by
        varchar updated_by
        timestamp created_at
        timestamp updated_at
    }
    notification_template_text {
        int id PK
        int notification_template_id FK
        varchar channel
        int channel_priority
        varchar title
        text notification_text
    }
    outbox {
        int id PK
        varchar user_id FK
        int template_text_id FK
        varchar kafka_message_id
        varchar status
        varchar message
        timestamp created_dt
        timestamp published_dt
    }
    delivery_attempt {
        int id PK
        int outbox_id FK
        bool is_fallback
        varchar status
        int attempt_number
        timestamp created_dt
    }
```
