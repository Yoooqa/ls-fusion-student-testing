# Student Testing (lsFusion lab)

Учебный проект (лабораторная): «Система тестирования студентов» на **lsFusion**.

## Что есть в проекте

- Логика: [`src/main/lsfusion/StudentTesting.lsf`](src/main/lsfusion/StudentTesting.lsf)
- Настройки: [`src/main/resources/lsfusion.properties`](src/main/resources/lsfusion.properties)
- Сценарий демонстрации: [`DEMO.md`](DEMO.md)

## Требования

- Java (рекомендуется та, что указана в методичке/IDE; если возникают ошибки на Java 23 — поставьте JDK 17 и переключите в IntelliJ)
- PostgreSQL 9.6+ (у вас уже есть PostgreSQL 17)
- Доступ к БД по паролю (md5 или trust в `pg_hba.conf`)

## 1) Подготовить PostgreSQL

Создайте базу (имя по умолчанию в конфиге — `lsfusion`):

```sql
CREATE DATABASE lsfusion;
```

Проверьте, что логин/пароль из `src/main/resources/lsfusion.properties` подходят.

## 2) Запуск (вариант A — рекомендуемый, через IntelliJ + плагин lsFusion)

1. Откройте папку проекта в IntelliJ IDEA.
2. Установите плагин **lsFusion** (требуется IDEA 2025.2+).
3. Создайте/проверьте конфигурацию запуска: **lsFusion Server**.
4. Запустите **Run -> Run 'Run lsFusion server'**.

Если конфигурации нет: `Edit Configurations -> + -> lsFusion Server`.

## 3) Запуск (вариант B — без плагина, собрать uber-jar со встроенным сервером)

В корне проекта:

```bash
mvn -q package -P assemble,embed-server
```

Далее запустите получившийся `*-assembly.jar` из `target/`:

```bash
java -jar target/*-assembly.jar
```

После старта откройте веб-клиент (URL и порт смотрите в логе).

> Примечание: если у вас ограничен доступ к Maven Central (в вузовской сети это бывает), сборка Maven может не скачивать зависимости.
> Тогда используйте вариант C ниже (он качает только один `lsfusion-server-*.jar` с `download.lsfusion.org`).

## 3) Запуск (вариант C — самый простой, без Maven/плагина)

1. Откройте `src/main/resources/lsfusion.properties` и укажите **правильный пароль** PostgreSQL.
2. Запустите:
   - `run-server.ps1` (PowerShell), или
   - `run-server.bat` (cmd)

Скрипт скачает `lsfusion-server-6.1.jar` в папку `run/`, скопирует туда `StudentTesting.lsf` и `lsfusion.properties` и поднимет сервер.

## 4) Как быстро проверить, что всё работает

Смотрите [`DEMO.md`](DEMO.md): сначала выполните `seedDemoData`, потом пройдите «Доступные тесты», затем посмотрите «Попытки» и «Статистику».

