FROM nginx:stable-alpine
COPY nginx.conf /etc/nginx/nginx.conf
COPY ../skill-11-react-api-integration/build /usr/share/nginx/html
EXPOSE 80
