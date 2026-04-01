### Taskfile MCP Kubernetes Deployment

* Uses [mcp-taskfile-server](https://github.com/rsclarke/mcp-taskfile-server) to convert `ConfigMap` taskfile entries into functions called as llm tools.

* `mcp-proxy` provides the transport, see below.

* Deployment includes environment variables to pass to Taskfile process, and flags for mcp-proxy customization.

* Work in progress, under heavy testing, evalaution and development.

## mcp-proxy

* See https://www.npmjs.com/package/mcp-proxy?activeTab=readme
* Deployment defined flags -
  * `--server stream`
  * `--stateless`

Allows for altering the mcp-proxy args in the deployment, not the container image.

---
