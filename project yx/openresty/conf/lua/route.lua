-- 根据请求的环境进行目标URL选择
local env = ngx.var.http_x_env
local target_url

if env == "gray" then
    target_url = "http://localhost:9101"  -- 灰度环境的后端服务 URL
elseif env == "prd" then
    target_url = "http://localhost:9103"  -- 生产环境的后端服务 URL
else
    target_url = "http://localhost:9101"  -- 默认路由到灰度环境
end

ngx.var.target_url = target_url  -- 设置目标 URL
