# README.md

## Django на Kubernetes в Яндекс.Облаке

Этот репозиторий содержит конфигурации и инструкции для развертывания Django-приложения в Kubernetes кластере в Яндекс.Облаке.

## Содержание

1. [Структура проекта](#структура-проекта)
2. [Требования](#требования)
3. [Настройка](#настройка)
4. [Развертывание](#развертывание)
5. [Мониторинг и логирование](#мониторинг-и-логирование)
6. [CI/CD pipeline](#ci-cd-pipeline)

## Структура проекта

```
my-project/
├── README.md
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── providers.tf
├── ansible/
│   ├── inventory.ini
│   ├── group_vars/
│   │   └── all.yml
│   └── playbooks/
│       ├── setup-k8s-cluster.yml
│       ├── setup-srv-server.yml
│       └── install-gitlab-runner.yml
├── helm-charts/
│   └── django-app/
│       ├── Chart.yaml
│       ├── values.yaml
│       └── templates/
│           ├── deployment.yaml
│           ├── service.yaml
│           └── pvc.yaml
├── gitlab-ci/
│   └── .gitlab-ci.yml
└── app/
    └── (код из https://github.com/vinhlee95/django-pg-docker-tutorial)
```

## Требования

Для работы с этим проектом вам понадобятся:

- Учетная запись в Яндекс.Облаке
- Установленный Terraform (минимум версии 1.0)
- Установленный Ansible
- Установленный Helm
- Доступ к GitLab (или другой CI/CD системе)
- Базовые знания Kubernetes

## Настройка

1. Склонируйте репозиторий:
```bash
git clone https://github.com/g-turkin/sf_devops.git
cd sf_devops
```

2. Получите токен Яндекс.Облака:
```bash
yc config create token
```

3. Настройте переменные окружения:
```bash
export YC_TOKEN=$(yc iam create-token)
export YC_CLOUD_ID=$(yc config get cloud-id)
export YC_FOLDER_ID=$(yc config get folder-id)
```

## Развертывание

### Шаг 1: Развертывание инфраструктуры

1. Перейдите в директорию `terraform`:
```bash
cd terraform
```

2. Инициализируйте Terraform:
```bash
terraform init
```

3. Примените конфигурацию:
```bash
terraform apply
```

### Шаг 2: Настройка Kubernetes кластера

1. Обновите файл `ansible/inventory.ini` с реальными IP-адресами серверов, которые были созданы Terraform'ом.

2. Запустите установку Kubernetes кластера:
```bash
ansible-playbook ansible/playbooks/setup-k8s-cluster.yml
```

### Шаг 3: Настройка мониторинга и логирования

1. Запустите установку сервисов мониторинга:
```bash
ansible-playbook ansible/playbooks/setup-monitoring.yml
```

## Мониторинг и логирование

После развертывания вы получите следующую систему мониторинга:

- **Prometheus** - для сбора метрик
- **Loki** - для сбора логов
- **Grafana** - для визуализации данных
- **Telegram** - для уведомлений

Все компоненты установлены на сервере `srv`, который не зависит от Kubernetes кластера, чтобы обеспечить возможность мониторинга даже при его отказе.

## CI/CD pipeline

1. Склонируйте репозиторий Django-приложения:
```bash
cd ../app
git clone https://github.com/vinhlee95/django-pg-docker-tutorial.git
```

2. Создайте Docker образ:
```bash
docker build -t my-registry/django-app .
```

3. Настройте `.gitlab-ci.yml` с учетом ваших параметров (например, логина и пароля для Docker Registry).

4. Отправьте изменения в GitLab:
```bash
git add .
git commit -m "Initial commit"
git push origin master
```

## Ручные действия

Некоторые шаги требуют ручной настройки:

1. Добавьте SSH-ключи к пользователям на серверах
2. Настройте доменное имя и SSL-сертификат для приложения
3. Настройте секреты в GitLab для доступа к Docker Registry
4. Настройте Telegram бота для уведомлений

## Дополнительные возможности

- Вы можете расширить проект, добавив автоматическую настройку домена и SSL-сертификатов
- Можно добавить дополнительные метрики мониторинга
- Можно настроить более сложную систему алертинга

## Лицензия

MIT License. Смотрите файл LICENSE для получения информации.