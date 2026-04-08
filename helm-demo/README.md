# Helm Demo - Kubernetes Deployment

## Descrizione

In questo progetto ho creato un Helm chart per deployare una semplice applicazione su Kubernetes.

Il processo è stato anche un'occasione di apprendimento, dato che alcune tecnologie erano nuove per me.

---

## Architettura

L'applicazione è composta da:

- Frontend (nginx)
- API (nginx)
- Redis (redis:7-alpine)

Ogni componente è deployato come Deployment ed esposto tramite Service.

---

## Tecnologie utilizzate

- Kubernetes
- Helm
- AWS EC2
- Docker

---

## Struttura del progetto
helm-demo/
├── Chart.yaml
├── values.yaml
└── templates/
├── frontend-deployment.yaml
├── frontend-service.yaml
├── api-deployment.yaml
├── api-service.yaml
├── redis-deployment.yaml
└── redis-service.yaml

---

## Deploy

Installazione:

```bash
helm install demo . -n kiratech-test

Aggiornamento:
helm upgrade demo . -n kiratech-test

Accesso

Il frontend è accessibile tramite:

http://<EC2_IP>:30080

Note

Durante lo sviluppo ho riscontrato alcuni problemi (CrashLoopBackOff, configurazioni mancanti, ecc.) che sono stati risolti analizzando i log e aggiornando i deployment.

