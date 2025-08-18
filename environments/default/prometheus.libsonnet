{
  new(name, port):: {
    deployment: {
      apiVersion: 'apps/v1',
      kind: 'Deployment',
      metadata: {
        name: name,
      },
      spec: {
        minReadySeconds: 10,
        replicas: 1,
        revisionHistoryLimit: 10,
        selector: {
          matchLabels: {
            name: name,
          },
        },
        template: {
          metadata: {
            labels: {
              name: name,
            },
          },
          spec: {
            containers: [
              {
                image: 'prom/prometheus',
                imagePullPolicy: 'IfNotPresent',
                name: name,
                ports: [
                  {
                    containerPort: port,
                    name: 'api',
                  },
                ],
              },
            ],
          },
        },
      },
    },
    service: {
      apiVersion: 'v1',
      kind: 'Service',
      metadata: {
        labels: {
          name: name,
        },
        name: name,
      },
      spec: {
        ports: [
          {
            name: 'prometheus-api',
            port: port,
            targetPort: port,
          },
        ],
        selector: {
          name: name,
        },
      },
    },
  },
}
