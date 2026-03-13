# ---- build stage (not strictly needed for pure HTML, kept for consistency) ----
FROM nginx:1.27-alpine

# Remove default nginx static assets
RUN rm -rf /usr/share/nginx/html/*

# Copy our app
COPY index.html /usr/share/nginx/html/index.html
COPY images/ /usr/share/nginx/html/images/

# Lightweight custom nginx config (single-page, gzip)
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD wget -qO- http://localhost/ || exit 1
