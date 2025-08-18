local grafana = import 'grafana.libsonnet';
local prometheus = import 'prometheus.libsonnet';


{
  // Grafana
  grafana: grafana.new("grafana", 3000),
    // Prometheus
  prometheus: prometheus.new("prometheus", 9090),
}
