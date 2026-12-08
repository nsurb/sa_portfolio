-- Тестовые данные для системы уведомлений (PostgreSQL)
-- Скрипт использует явные ID для удобства проверки связей.
BEGIN;

INSERT INTO "user" (user_id, phone, email, timezone, is_active, created_dt, updated_dt) VALUES
('u001', '+79190000001', 'user01@example.test', 'Europe/Moscow', TRUE, NOW()-INTERVAL '40 days', NULL),
('u002', '+791290000002', 'user02@example.test', 'Europe/Moscow', TRUE, NOW()-INTERVAL '39 days', NULL),
('u003', '+79990000003', 'user03@example.test', 'Asia/Yekaterinburg', TRUE, NOW()-INTERVAL '38 days', NULL),
  
INSERT INTO category (id, category, requires_consent, quiet_hours, priority) OVERRIDING SYSTEM VALUE VALUES
(1, 'сервисное', FALSE, TRUE, 2),
(2, 'сервисное', FALSE, TRUE, 1),
(3, 'маркетинговое', TRUE, TRUE, 3);

INSERT INTO service (id, name, description) OVERRIDING SYSTEM VALUE VALUES
(1, 'Insurance', 'Продление полиса'),
(2, 'Биллинг', 'Платеж'),
(3, 'Маркетинг', 'Новые предложения'),

INSERT INTO user_device (id, user_id, push_token, platform, is_active, updated_dt) OVERRIDING SYSTEM VALUE VALUES
(1, 'u001', 'test-token-ios-001', 'ios', TRUE, NOW()),
(2, 'u001', 'test-token-android-002', 'ios', TRUE, NOW()),
(3, 'u002', 'test-token-android-003', 'android', TRUE, NOW()),

  INSERT INTO user_service (id, user_id, service_id, is_allowed, updated_dt) OVERRIDING SYSTEM VALUE VALUES
(1, 'u001', 1, TRUE, NOW()),
(2, 'u002', 1, TRUE, NOW()),
(3, 'u003', 1, FALSE, NOW()),

INSERT INTO notification_template (id, template_id, category_id, service_id, name, created_by, updated_by, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES
(1, 'RENEWAL', 1, 1, 'Напоминание о продлении', 'manager01', NULL, NOW()-INTERVAL '30 days', NULL),
(2, 'ACTIVATED', 1, 1, 'Активация полиса', 'manager01', NULL, NOW()-INTERVAL '29 days', NULL),
(3, 'CHANGED', 1, 1, 'Изменение ', 'manager01', NULL, NOW()-INTERVAL '28 days', NULL),

INSERT INTO delivery_attempt (id, outbox_id, is_fallback, status, attempt_number, created_dt) OVERRIDING SYSTEM VALUE VALUES
(1, 1, FALSE, 'delivered', 1, NOW()-INTERVAL '13 hours 58 minutes'),
(2, 2, FALSE, 'failed', 1, NOW()-INTERVAL '12 hours 58 minutes'),
(3, 2, TRUE, 'delivered', 2, NOW()-INTERVAL '12 hours 57 minutes'),

-- Проверка количества записей.
SELECT 'user' AS table_name, COUNT(*) AS rows_count FROM "user"
UNION ALL SELECT 'user_device', COUNT(*) FROM user_device
UNION ALL SELECT 'service', COUNT(*) FROM service
UNION ALL SELECT 'user_service', COUNT(*) FROM user_service
UNION ALL SELECT 'category', COUNT(*) FROM category
UNION ALL SELECT 'notification_template', COUNT(*) FROM notification_template
UNION ALL SELECT 'notification_template_text', COUNT(*) FROM notification_template_text
UNION ALL SELECT 'outbox', COUNT(*) FROM outbox
UNION ALL SELECT 'delivery_attempt', COUNT(*) FROM delivery_attempt
ORDER BY table_name;
