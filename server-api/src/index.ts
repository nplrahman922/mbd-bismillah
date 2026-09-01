import { Hono } from 'hono'
import authRoute from "@/route/auth-route";
import { serveStatic } from 'hono/bun';
import contentApp from "@/route/content-route";

const app = new Hono()

app.get('/', (c) => {
  return c.text('Hello Hono!')
})

app.use('/public/avatars/article/*', serveStatic({
  root: './src/img/article', 
  rewriteRequestPath: (path) => path.replace(/^\/public\/avatars\/article/, '')
}))

app.route("/", authRoute);

app.route("/", contentApp);

export default {
  port: 1234,
  fetch: app.fetch,
}

