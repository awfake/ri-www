FROM nginx:1.29-alpine
COPY index.html /usr/share/nginx/html/index.html
# Sentry's browser SDK, for GlitchTip (index.html). Served from here: browsers and ad blockers often
# block Sentry's CDN, and its name.
ADD --chmod=644 --checksum=sha256:a91700c84acfc64c5925b848e8f211dcbe5859fb177a4a89c1237ccc6063a65d \
  https://browser.sentry-cdn.com/11.28.0/bundle.min.js /usr/share/nginx/html/errors.js
COPY docker/default.conf /etc/nginx/conf.d/default.conf
