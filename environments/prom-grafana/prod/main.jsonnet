local k = import 'github.com/grafana/jsonnet-libs/ksonnet-util/kausal.libsonnet';

(import 'prom-grafana/prom-grafana.libsonnet') +
{
  _images+:: {
    promgrafana: {
      prometheus: 'prom/prometheus:v3.5.0',
      grafana: 'grafana/grafana:6.5.2',
    },
  },
} +
{
  promgrafana+: {
    prometheus+: {
      deployment+: {
        metadata+: {
          labels+: {
            env: 'prod',
          },
        },
      },
    },
  },
}
+
{
  secret: k.core.v1.secret.new($._config.promgrafana.prometheus.name, { key: std.base64("supersecret") }),
  cm: k.core.v1.configMap.new($._config.promgrafana.prometheus.name, { file: importstr '../../../.gitignore' }),
}
