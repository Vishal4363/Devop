  # Use official nginx image to serve static files
FROM nginx:stable-alpine

# Remove default nginx content
RUN rm -rf /usr/share/nginx/html/*

# Copy site content into nginx's serving directory
COPY . /usr/share/nginx/html

# Expose port 80
EXPOSE 80

# Start nginx in foreground (default command)
CMD ["nginx", "-g", "daemon off;"]