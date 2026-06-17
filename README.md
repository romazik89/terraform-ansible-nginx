# Terraform + Ansible: Настройка Nginx с проксированием

## 📋 Описание проекта

Проект состоит из двух независимых частей:

1. **Terraform** — создаёт 3 VM в Yandex Cloud
2. **Ansible** — настраивает Nginx на созданных VM

### Архитектура
- `web-1` и `web-2` — веб-серверы с Nginx (порт 80)
- `proxy` — прокси-сервер (порт 3000 → web-1:80)

## 🚀 Запуск

### Шаг 1: Создание VM через Terraform
```bash
cd terraform
terraform init
terraform apply -auto-approve