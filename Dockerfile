FROM golang:1.27-alpine AS build-env

RUN apk add --no-cache make

ADD . /work
WORKDIR /work

ARG REVISION=dev
RUN CGO_ENABLED=0 make REVISION=${REVISION}

FROM gcr.io/distroless/static-debian13:nonroot
COPY --from=build-env /work/bin/feed_squeezer /app/feed_squeezer

ENTRYPOINT ["/app/feed_squeezer"]
