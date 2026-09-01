export type loginpayload = {
    email : string,
    password : string
}

export type logoutpayload = {
    token : string
}

export type insert_article_payload = {
    title : string,
    summary ? : string,
    content : Record<string, unknown> | string, 
    tag : string[],
    category : string[]
}

export type ArticleQueryBody = {
    keyword?: string;
    categories?: string[];
    tags?: string[];
    limit?: number;
    offset?: number;
};