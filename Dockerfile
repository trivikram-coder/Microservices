FROM node:20

# Install nginx
RUN apt-get update && apt-get install -y nginx

WORKDIR /app

COPY . .

# Install concurrently
RUN npm install -g concurrently

# Install dependencies
RUN npm ci --omit=dev --prefix api-gateway
RUN npm ci --omit=dev --prefix admin-service
RUN npm ci --omit=dev --prefix auth-service
RUN npm ci --omit=dev --prefix cart-service
RUN npm ci --omit=dev --prefix orders-service
RUN npm ci --omit=dev --prefix products-service
RUN npm ci --omit=dev --prefix wishlist-service
RUN npm ci --omit=dev --prefix payment-gateway-service
RUN npm ci --omit=dev --prefix customer-support-service

# Copy nginx config
COPY nginx/nginx.conf /etc/nginx/nginx.conf

EXPOSE 80

CMD sh -c "nginx && concurrently \
'npm start --prefix api-gateway' \
'npm start --prefix admin-service' \
'npm start --prefix auth-service' \
'npm start --prefix cart-service' \
'npm start --prefix orders-service' \
'npm start --prefix products-service' \
'npm start --prefix wishlist-service' \
'npm start --prefix payment-gateway-service' \
'npm start --prefix customer-support-service'"