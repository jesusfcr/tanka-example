( import "prom-grafana/prom-grafana.libsonnet" ) +
{
    _images+:: {
        promgrafana: {
            prometheus: "prom/prometheus:v3.5.0",
            grafana: "grafana/grafana:6.5.2"
        }
    }
} +
{
  promgrafana+: {
    prometheus+: {
      deployment+: {
        metadata+: {
          labels+: {
            env: "prod"
          }
        }
      }
    }
  }
}

