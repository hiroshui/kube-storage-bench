# Kube Storage Benchmark 

The aim of this helm-chart is to deploy a storage benchmark for kubernetes to test storage solutions like NFS using an orchestration mechanism that is based on plain Kuberentes resources like Jobs, CronJobs, PVCs and ConfigMaps. Therefore no external CRD is needed. For the benchmark against the storage itself we use [fio](https://fio.readthedocs.io/en/latest/fio_doc.html) inside a container.

## Short Explanation of benchmark process/mechanism

General information:
 - Deployed to a namespace, therefore more than one of this chart/application can run on a Kubernetes cluster
 - No CRDs, just plain Kubernetes manifests using basic Kubernetes resources like StorageClasses, ConfigMaps, CronJobs, Jobs, PVCs etc.
 
 Mechanism of one instance of the chart:
 - For each load-profile a central CronJob that deploys an orchestrator Job
 - A orchestrator CronJob reads code and config from a dedicated ConfigMap for this load-profile inside the same namespace
 - Orchestrator Job starts Worker-Jobs for each fio profile and StorageClass that will be benchmarked
 - Central Results PVC (RWX) for each load-profile mounted into:
    * Orchestrator CronJob Pod
    * All fio worker Jobs started by this CronJob execution
 - Workers write fio.json/meta.json into the Results PVC
 - Orchestrator reads files locally from Results PVC and creates ConfigMaps
 - Orchestrator deletes result-ConfigMaps after a retention of specified days.
 - For each result a ConfigMap will be created and there will be one "Run Index ConfigMap" for each load-profile.

 IMPORTANT:
 - The Results PVC must be RWX (which is possible in CephFS (ODF is based on Ceph) and NFS)


## Required Resources in Helm Chart Template

### Helm Chart Template

The structure of this chart looks like the following:

```bash
[user@user-ws helm-charts]$ tree kube-storage-bench/
kube-storage-bench/
├── Chart.yaml
├── README.md
├── templates
│   ├── configmap-code.yaml
│   ├── configmap-config.yaml
│   ├── cronjobs.yaml
│   ├── _helpers.tpl
│   ├── namespace.yaml
│   ├── rbac.yaml
│   ├── results-pvc.yaml
│   └── serviceaccount.yaml
└── values.yaml
```
