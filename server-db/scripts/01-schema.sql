CREATE TABLE role (
    id_role SERIAL PRIMARY KEY NOT NULL,
    role VARCHAR(50) NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

CREATE TABLE category (
    id_category SERIAL PRIMARY KEY NOT NULL,
    category_type VARCHAR(50) NOT NULL,
    category_desc TEXT NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    updated_at TIMESTAMPTZ 
);

CREATE TABLE users(
    id_user UUID PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    fullname VARCHAR(255) NOT NULL,
    role INT DEFAULT 1 NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    updated_at TIMESTAMPTZ,
    is_deleted BOOLEAN DEFAULT false NOT NULL,
    last_active TIMESTAMPTZ,

    CONSTRAINT fk_role
        FOREIGN KEY (role)
        REFERENCES role(id_role)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE token (
    id_token SERIAL PRIMARY KEY NOT NULL,
    owner_id UUID UNIQUE NOT NULL,
    token TEXT NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    expired_at TIMESTAMPTZ DEFAULT NOW() + interval '1 hours' NOT NULL, 

    CONSTRAINT fk_user_token
        FOREIGN KEY(owner_id)
        REFERENCES users(id_user)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE article (
    id_article UUID PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
    owner_id UUID NOT NULL,
    title VARCHAR(255) UNIQUE NOT NULL,
    img_article TEXT,
    summary TEXT,
    content JSON NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL, 

    CONSTRAINT fk_user_article
        FOREIGN KEY(owner_id)
        REFERENCES users(id_user)
);

CREATE TABLE ar_category(
    id_ar SERIAL PRIMARY KEY NOT NULL,
    article_id UUID NOT NULL,
    category_id INT NOT NULL,

    CONSTRAINT fk_ar_article
        FOREIGN KEY (article_id)
        REFERENCES article(id_article)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_ar_category
        FOREIGN KEY (category_id)
        REFERENCES category(id_category)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE tag(
    id_tag SERIAL PRIMARY KEY NOT NULL,
    tag_name VARCHAR(50) NOT NULL,
    tag_desc TEXT NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    updated_at TIMESTAMPTZ 
);

CREATE TABLE at_tag(
    id_at SERIAL PRIMARY KEY NOT NULL,
    article_id UUID NOT NULL,
    tag_id INT NOT NULL,

    CONSTRAINT fk_at_article
        FOREIGN KEY (article_id)
        REFERENCES article(id_article)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_at_tag
        FOREIGN KEY (tag_id)
        REFERENCES tag(id_tag)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);


