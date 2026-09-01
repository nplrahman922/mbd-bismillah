CREATE INDEX filter_by_newest_time
ON article(created_at DESC);

CREATE INDEX filter_helper_article_id_on_ar_category
ON ar_category(article_id);

CREATE INDEX filter_helper_category_id_on_ar_category
ON ar_category(category_id);

CREATE INDEX filter_helper_article_id_on_ar_tag
ON at_tag(article_id);

CREATE INDEX filter_helper_tag_id_on_ar_tag
ON at_tag(tag_id);

CREATE INDEX idx_article_title ON article USING gin (to_tsvector('indonesian', title));


