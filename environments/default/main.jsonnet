local k = import 'github.com/grafana/jsonnet-libs/ksonnet-util/kausal.libsonnet';

{
  _config:: {
    grafana: {
      port: 3000,
      name: "grafana",
    },
    prometheus: {
      port: 9090,
      name: "prometheus"
    }
  },

  local deployment = k.apps.v1.deployment,
  local container = k.core.v1.container,
  local containerPort = k.core.v1.containerPort,
  local service = k.core.v1.service,

  // Grafana
  grafana: {
    deployment: deployment.new($._config.grafana.name, replicas=1, containers=[
      container.new($._config.grafana.name, 'grafana/grafana')
      + container.withPorts(containerPort.newNamed(name='ui', containerPort=$._config.grafana.port)),
    ]),
    service: k.util.serviceFor(self.deployment) + service.mixin.spec.withType('NodePort'),
    },

    // Prometheus
  prometheus: {
    deployment: deployment.new($._config.prometheus.name, replicas=1, containers=[ 
        container.new($._config.prometheus.name, "prom/prometheus")
        + container.withPorts( containerPort.newNamed(name="api", containerPort=$._config.prometheus.port) ),
       ]),
    service: k.util.serviceFor(self.deployment),
    },
}
