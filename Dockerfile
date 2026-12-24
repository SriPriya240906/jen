
# Use the official Nginx image
FROM nginx:alpine

# Copy our HTML application into Nginx
COPY index.html /usr/share/nginx/html/index.html

# Expose the web server port
EXPOSE 80
