local k = import 'ksonnet-util/kausal.libsonnet';

(import './config.libsonnet') +
{
  local deployment = k.apps.v1.deployment,
  local container = k.core.v1.container,
  local containerPort = k.core.v1.containerPort,
  local service = k.core.v1.service,


  promgrafana: {

    // Grafana
    grafana: {
      deployment: deployment.new($._config.promgrafana.grafana.name, replicas=1, containers=[
        container.new($._config.promgrafana.grafana.name, $._images.promgrafana.grafana)
        + container.withPorts(containerPort.newNamed(name='ui', containerPort=$._config.promgrafana.grafana.port)),
      ]),
      service: k.util.serviceFor(self.deployment) + service.mixin.spec.withType('NodePort'),
    },

    // Prometheus
    prometheus: {
      deployment: deployment.new($._config.promgrafana.prometheus.name, replicas=1, containers=[
        container.new($._config.promgrafana.prometheus.name, $._images.promgrafana.prometheus)
        + container.withPorts(containerPort.newNamed(name='api', containerPort=$._config.promgrafana.prometheus.port)),
      ]),
      service: k.util.serviceFor(self.deployment),
    },
  },
}
