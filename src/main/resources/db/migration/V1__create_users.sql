CREATE TABLE users (
    user_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email varchar(255) NOT NULL UNIQUE, -- 로그인 ID, 중복 불가
    name varchar(100) NOT NULL,
    password_hash varchar(255), -- 이메일 가입자만. 구글 가입자는 NULL 허용
    auth_provider varchar(20) NOT NULL, -- 'email' | 'google'
    google_id varchar(255),
    user_type varchar(20) NOT NULL , -- 'brand' | 'buyer'
    email_verified BOOLEAN NOT NULL DEFAULT false,
    last_brand_id UUID, -- brand 테이블 FK 예정.
    last_login_at TIMESTAMPTZ,
    deleted_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
