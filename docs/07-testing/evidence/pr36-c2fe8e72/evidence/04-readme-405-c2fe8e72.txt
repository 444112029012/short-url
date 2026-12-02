    43	
    44	# Redirect (302, Location is the stored long_url). Use GET: HEAD is not
    45	# routed and returns 405, so `curl -I` does not work here.
    46	curl -sS -o /dev/null -D - http://127.0.0.1:8080/<shortCode>
    66	
    67	- 不符合任何路由的路徑回傳 `404`，帶 `Content-Type: text/plain; charset=utf-8`，主體為 `404 page not found`。（對格式正確但不存在的短碼發出 `GET /<shortCode>`，屬於 handler 錯誤，回傳 JSON 的 `not_found` 主體。）
    68	- 已知路徑搭配不支援的方法（例如 `DELETE /api/v1/urls`、`GET /api/v1/urls` 或 `HEAD /<shortCode>`）回傳 `405`，主體為空、沒有 `Content-Type`，並帶有列出允許方法的 `Allow` 標頭。
    69	
