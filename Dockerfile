ARG MANYFOLD_IMAGE=manyfold3d/manyfold-solo:0.156.0@sha256:0d655e0b73fb830daf1f0a6491cdd59021ae6416972b4a1094c6661edc960a28
FROM ${MANYFOLD_IMAGE}

COPY docker/local-setup.rb /usr/src/app/docker/local-setup.rb
RUN sed -i '/^bundle exec rails db:prepare:with_data$/a bundle exec rails runner docker/local-setup.rb' /usr/src/app/bin/docker-entrypoint.sh

ENTRYPOINT ["/bin/ash", "-ec", "mkdir -p /config/models; chown $PUID:$PGID /config /config/models; exec /init"]
