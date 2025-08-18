local k = import 'github.com/grafana/jsonnet-libs/ksonnet-util/kausal.libsonnet';

{
  local deployment = k.apps.v1.deployment,
  local service = k.core.v1.service,
  local container = k.core.v1.container,
  local containerPort = k.core.v1.containerPort,

  new(name, port):: {
    deployment: deployment.new(name, replicas=1, containers=[
      container.new(name, 'grafana/grafana') +
      container.withPorts(containerPort.newNamed(name='ui', containerPort=3000)),
    ]),
    service: k.util.serviceFor(self.deployment) + service.mixin.spec.withType('NodePort'),
  },
}
