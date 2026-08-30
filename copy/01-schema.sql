CREATE TABLE IF NOT EXISTS users(
    id_user UUID PRIMARY KEY gen_random_uuid() NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    fullname VARCHAR(255) NOT NULL,
    role INT DEFAULT 1 NOT NULL,
    created_at TIMESTAMPZ DEFAULT NOW() NOT NULL,
    updated_at TIMESTAMPZ 

    CONSTRAINT fk_role
        FOREIGN KEY (role)
        REFERENCES role(id_role)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS token (
    id_token SERIAL PRIMARY KEY NOT NULL,
    owner_id UUID NOT NULL,
    token TEXT NOT NULL,
    created_at TIMESTAMPZ DEFAULT NOW() NOT NULL,
    expired_at TIMESTAMPZ DEFAULT NOW() + interval '1 hours' NOT NULL 
);

CREATE TABLE IF NOT EXISTS role (
    id_role SERIAL PRIMARY KEY NOT NULL,
    role VARCHAR(50) NOT NULL,
    created_at TIMESTAMPZ DEFAULT NOW() NOT NULL
);

CREATE TABLE IF NOT EXISTS category (
    id_category SERIAL PRIMARY KEY NOT NULL,
    category_type VARCHAR(50) NOT NULL,
    category_desc TEXT NOT NULL,
    created_at TIMESTAMPZ DEFAULT NOW() NOT NULL,
    updated_at TIMESTAMPZ 
);

CREATE TABLE IF NOT EXISTS article (
    id_article UUID PRIMARY KEY gen_random_uuid() NOT NULL,
    owner_id UUID NOT NULL,
    title VARCHAR(255) NOT NULL,
    summary TEXT,
    content JSON NOT NULL,
    created_at TIMESTAMPZ DEFAULT NOW() NOT NULL,   
);

CREATE TABLE IF NOT EXISTS ar_category(
    id_ar SERIAL PRIMARY KEY NOT NULL,
    article_id UUID NOT NULL,
    category_id INT NOT NULL,

    CONSTRAINT fk_article
        FOREIGN KEY (article_id)
        REFERENCES article(id_article)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_category
        FOREIGN KEY (category_id)
        REFERENCES category(id_category)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS tag(
    id_tag SERIAL PRIMARY KEY NOT NULL,
    tag_name VARCHAR(50) NOT NULL,
    tag_desc TEXT NOT NULL,
    created_at TIMESTAMPZ DEFAULT NOW() NOT NULL,
    updated_at TIMESTAMPZ 
);

CREATE TABLE IF NOT EXISTS ar_tag(
    id_at SERIAL PRIMARY KEY NOT NULL,
    article_id UUID NOT NULL,
    tag_id INT NOT NULL,

    CONSTRAINT fk_article
        FOREIGN KEY (article_id)
        REFERENCES article(id_article)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_tag
        FOREIGN KEY (tag_id)
        REFERENCES tag(id_tag)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);


