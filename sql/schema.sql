-- ============================================
-- 礼尚 AI礼物关系管家 - 数据库Schema设计
-- 版本：v1.0
-- 更新：2026-04-27
-- ============================================

-- 用户表
CREATE TABLE users (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    openid      VARCHAR(128) UNIQUE NOT NULL,  -- 微信 openid
    nickname    VARCHAR(64),
    avatar_url  VARCHAR(512),
    created_at  TIMESTAMP DEFAULT NOW(),
    updated_at  TIMESTAMP DEFAULT NOW()
);

-- 关系表（核心实体）
CREATE TABLE relations (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id         UUID REFERENCES users(id) ON DELETE CASCADE,
    target_name     VARCHAR(64) NOT NULL,       -- 关系对象姓名
    relation_type   VARCHAR(32) NOT NULL,       -- 亲属/朋友/同事/其他
    intimacy_score  DECIMAL(5,2) DEFAULT 50.00, -- 亲密度 0-100
    last_interact   TIMESTAMP,
    interact_freq  INTEGER DEFAULT 0,           -- 每年互动次数
    created_at      TIMESTAMP DEFAULT NOW(),
    updated_at      TIMESTAMP DEFAULT NOW()
);

-- 礼物档案表
CREATE TABLE gifts (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id         UUID REFERENCES users(id) ON DELETE CASCADE,
    relation_id     UUID REFERENCES relations(id) ON DELETE SET NULL,
    gift_name       VARCHAR(128) NOT NULL,
    category_l1     VARCHAR(32),                -- 一级分类
    category_l2     VARCHAR(32),                -- 二级分类
    estimated_value DECIMAL(10,2),
    source_channel  VARCHAR(32),               -- 来源渠道
    occasion        VARCHAR(64),                -- 场合标签
    giver_type      VARCHAR(16) DEFAULT 'out',  -- 'out'=送出 'in'=收到
    notes           TEXT,
    gift_date       DATE,
    created_at      TIMESTAMP DEFAULT NOW()
);

-- 互动记录表
CREATE TABLE interactions (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    relation_id     UUID REFERENCES relations(id) ON DELETE CASCADE,
    interact_type   VARCHAR(32) NOT NULL,       -- 送礼/电话/见面/消息
    interact_date   DATE NOT NULL,
    notes           TEXT,
    created_at      TIMESTAMP DEFAULT NOW()
);

-- 用户偏好向量表（用于RAG）
CREATE TABLE user_preference_vectors (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id         UUID REFERENCES users(id) ON DELETE CASCADE,
    vector_id       VARCHAR(128) NOT NULL,      -- Milvus 中的 vector ID
    preference_type VARCHAR(32),                -- gift_style / occasion_preference
    updated_at      TIMESTAMP DEFAULT NOW()
);

-- 索引
CREATE INDEX idx_gifts_user_id ON gifts(user_id);
CREATE INDEX idx_gifts_relation_id ON gifts(relation_id);
CREATE INDEX idx_relations_user_id ON relations(user_id);
CREATE INDEX idx_interactions_relation_id ON interactions(relation_id);
