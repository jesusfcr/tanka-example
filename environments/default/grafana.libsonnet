{
    new(name, port)::{
        deployment: {
            apiVersion: 'apps/v1',
            kind: 'Deployment',
            metadata: {
                name: name,
            },
            spec: {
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
                                image: 'grafana/grafana',
                                name: name,
                                ports: [{
                                    containerPort: port,
                                    name: 'ui',
                                }],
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
                ports: [{
                    name: '%s-ui' % name,
                    port: port,
                    targetPort: port,
                }],
                selector: {
                    name: name,
                },
                type: 'NodePort',
            },
        },
    }
}