local k = import 'github.com/grafana/jsonnet-libs/ksonnet-util/kausal.libsonnet';

{
  local deployment = k.apps.v1.deployment,
  local container = k.core.v1.container,
  local containerPort = k.core.v1.containerPort,
  local service = k.core.v1.service,

  new(name, port):: {
    deployment: 
      deployment.new(name, replicas=1, containers=[ 
        container.new(name, "prom/prometheus") + container.withPorts( containerPort.newNamed(name="api", containerPort=port)),
       ]),
    },
    service: k.util.serviceFor(self.deployment) + service.mixin.spec.withType("NodePort"),
}
