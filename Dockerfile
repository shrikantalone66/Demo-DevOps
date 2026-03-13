# Use the lightweight Nginx image
FROM nginx:alpine

# NEW: Update the package manager (apk) and upgrade all installed libraries
# This will install the fixed version of zlib (1.3.2-r0 or higher)
RUN apk update && apk upgrade --no-cache

# Copy your static website files to the Nginx html folder
COPY . /usr/share/nginx/html

# Expose port 80
EXPOSE 80
