# Terraform для GitHub

Конфигурация создаёт учебный публичный репозиторий, защищает main и настраивает webhook. При согласии проверяющего заполните collaborator_login для создания приглашения.

Создайте terraform.tfvars из terraform.tfvars.example, подставьте имя владельца и тестовый HTTPS URL. Передайте действующий токен через переменную GITHUB_TOKEN. Выполните terraform init, terraform validate, terraform plan -out=lab.tfplan и проверьте его перед terraform apply lab.tfplan. После применения удалите использованный план.

Итоговые параметры упражнения подписывают webhook на issues и pull_request и оставляют его выключенным. Временный webhook и правило main удаляются учебным apply после проверки. Новый репозиторий требует свободного имени. Существующий ресурс требует прежнего state или импорта.
