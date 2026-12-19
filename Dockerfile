# docker build -t vmware_exporter:$(cat VERSION) .
FROM --platform=$BUILDPLATFORM golang:1.27@sha256:69a66737734b5ce5a8fd0d5f4a6f2cfa052d4c5771d9617947b0603680551deb AS build
ARG TARGETOS TARGETARCH VERSION COMMIT=local
WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH go build -trimpath -ldflags "-s -w -X main.version=${VERSION:-$(cat VERSION)} -X main.commit=$COMMIT" -o /out/vmware_exporter ./cmd/vmware_exporter

FROM gcr.io/distroless/static-debian13:nonroot@sha256:8ce6dd87e9823c5b48dcfb2c8604714ccb351ce59607327bcc4957448da279b5
COPY --from=build /out/vmware_exporter /usr/local/bin/vmware_exporter
COPY LICENSE NOTICE /usr/share/doc/vmware_exporter/
EXPOSE 9272
USER nonroot
ENTRYPOINT ["/usr/local/bin/vmware_exporter"]
CMD ["-config.file", "/etc/vmware_exporter/config.yml"]
