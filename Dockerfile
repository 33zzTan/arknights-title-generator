# 静态站，用 nginx 托管；Railway / 任何容器平台都能直接跑
FROM nginx:1.27-alpine

ENV PORT=8080

# 清掉镜像自带的默认站点，改用模板（支持 $PORT）
RUN rm -f /etc/nginx/conf.d/default.conf
COPY deploy/default.conf.template /etc/nginx/templates/default.conf.template

COPY index.html /usr/share/nginx/html/
COPY presets /usr/share/nginx/html/presets
COPY assets /usr/share/nginx/html/assets
COPY screenshots /usr/share/nginx/html/screenshots

EXPOSE 8080