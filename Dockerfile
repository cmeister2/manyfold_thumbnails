ARG MANYFOLD_IMAGE=manyfold3d/manyfold-solo:0.155.0@sha256:5632a72ba7a65f9fb4ea33f040a32fbaaccf8ccf5e294d9088f084afc8a84139
FROM ${MANYFOLD_IMAGE}

COPY docker/local-setup.rb /usr/src/app/docker/local-setup.rb
RUN sed -i '/^bundle exec rails db:prepare:with_data$/a bundle exec rails runner docker/local-setup.rb' /usr/src/app/bin/docker-entrypoint.sh

ENTRYPOINT ["/bin/ash", "-ec", "mkdir -p /config/models; chown $PUID:$PGID /config /config/models; exec /init"]
