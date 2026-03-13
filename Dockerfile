# Use the lightweight Nginx image
FROM nginx:alpine

# Copy your static website files from the current directory to the Nginx html folder
COPY . /usr/share/nginx/html

# Expose port 80
EXPOSE 80
