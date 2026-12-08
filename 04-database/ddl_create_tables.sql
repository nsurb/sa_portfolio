-- PostgreSQL: DDL for notification service

CREATE TYPE device_platform AS ENUM ('ios', 'android', 'huawei');
CREATE TYPE notification_channel AS ENUM ('push', 'sms');
CREATE TYPE notification_category AS ENUM ('сервисное', 'маркетинговое');
CREATE TYPE outbox_status AS ENUM ('new', 'published');
CREATE TYPE delivery_status AS ENUM ('delivered', 'failed');

CREATE TABLE "user" (
    user_id VARCHAR PRIMARY KEY,
    phone VARCHAR NOT NULL,
    email VARCHAR,
    timezone VARCHAR NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_dt TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_dt TIMESTAMP
);

CREATE TABLE user_device (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id VARCHAR NOT NULL,
    push_token VARCHAR NOT NULL,
    platform device_platform NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    updated_dt TIMESTAMP NOT NULL,
    CONSTRAINT fk_user_device_user FOREIGN KEY (user_id) REFERENCES "user"(user_id)
);

