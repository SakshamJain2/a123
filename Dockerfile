# Use a small nginx base image to serve static files
FROM nginx:alpine
LABEL maintainer="your-name@example.com"
WORKDIR /usr/share/nginx/html
# Remove default nginx content
RUN rm -rf ./*
# Copy current repo files into nginx html dir
COPY . /usr/share/nginx/html
# Expose port 80 and run nginx in foreground
EXPOSE 80
CMD ["/usr/sbin/nginx", "-g", "daemon off;"]
