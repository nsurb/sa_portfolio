-- 1. Проверка доступных активных push-устройств клиента перед отправкой уведомления
-- Показывает телефон, часовой пояс, платформу и актуальный push-токен конкретного пользователя
SELECT 
    u.user_id,
    u.phone,
    u.timezone,
    ud.platform,
    ud.push_token
FROM "user" u
JOIN user_device ud ON u.user_id = ud.user_id
WHERE u.user_id = 'usr_10045'
  AND u.is_active = true
  AND ud.is_active = true;


-- 2. Получение списка активных клиентов, которые дали согласие на уведомления от конкретного сервиса (например, service_id = 2 - маркетинг)
-- Используется для формирования сегмента рассылки с учетом согласий и часового пояса
SELECT 
    u.user_id,
    u.phone,
    u.timezone,
    us.service_id,
    us.updated_dt AS consent_updated_at
FROM "user" u
JOIN user_service us ON u.user_id = us.user_id
WHERE u.is_active = true
  AND us.service_id = 2
  AND us.is_allowed = true
ORDER BY us.updated_dt DESC;
