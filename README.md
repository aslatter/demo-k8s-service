This project is an example kubernetes service, for learning.

## Helm

A helm-chart is provided in `charts/demo-k8s-service`.

It does not provide a image or tag ref by default - these will need to
be set in chart-values. For example:

```yaml
image:
  repository: some.repository
  tag: some.tag
```

To enable integration with a gateway-controller:

```yaml
image:
  repository: some.repository
  tag: some.tag

httpRoute:
  enabled: true
```

And to enable TLS between the gateway controller and pod:

```yaml
image:
  repository: some.repository
  tag: some.tag

service:
  port: 443

httpRoute:
  enabled: true

certmanager:
  enabled: true
```
