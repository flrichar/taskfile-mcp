FROM golang:1.26-alpine AS builder
RUN go install github.com/rsclarke/mcp-taskfile-server@latest

FROM node:24-alpine
RUN npm install -g mcp-proxy 

WORKDIR /app
COPY --from=builder /go/bin/mcp-taskfile-server /usr/local/bin/

# Set the proxy as the main executable
ENTRYPOINT ["mcp-proxy"]

# Provide default arguments (These get replaced by K8s 'args')
CMD ["--port", "8080", "--", "mcp-taskfile-server"]
