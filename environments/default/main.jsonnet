local k = import 'github.com/grafana/jsonnet-libs/ksonnet-util/kausal.libsonnet';

{
  local deployment = k.apps.v1.deployment,
  local container = k.core.v1.container,
  local containerPort = k.core.v1.containerPort,
  local service = k.core.v1.service,


  // Grafana
  grafana: {
    deployment: deployment.new("grafana", replicas=1, containers=[
      container.new("grafana", 'grafana/grafana') +
      container.withPorts(containerPort.newNamed(name='ui', containerPort=3000)),
    ]),
    service: k.util.serviceFor(self.deployment) + service.mixin.spec.withType('NodePort'),
    },

    // Prometheus
  prometheus: {
    deployment: 
      deployment.new("prometheus", replicas=1, containers=[ 
        container.new("prometheus", "prom/prometheus") + container.withPorts( containerPort.newNamed(name="api", containerPort=9090)),
       ]),
    service: k.util.serviceFor(self.deployment),
    },
}
