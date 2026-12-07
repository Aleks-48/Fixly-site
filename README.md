# Fixly — Публичный сайт стартапа и центр загрузок (GitHub Pages + Releases)

Отдельный публичный репозиторий для презентации стартапа **Fixly** и безопасной раздачи установочных файлов (`.apk` / `.ipa`) со встроенной проверкой **SHA-256** и **VirusTotal**.

> Основной исходный код платформы (`Aleks-48/fixlypwa`) остаётся **Private**, а здесь лежат только статический лендинг и релизы с бинарниками.

## Тарифы Fixly

- **Старт** — **0 ₸** (1 дом бесплатно)
- **Стандарт** — **120 ₸ / кв.** (**ВСЁ ВКЛЮЧЕНО** — все функции Fixly за 120 ₸: заявки с ИИ, показания счётчиков ИПУ, отчёты по Приказу № 163, QR-пропуска, кворум по м², биржа мастеров)
- **По договорённости** — **от 50 ₸ / кв.** (не меньше 50 тенге с квартиры, для крупных ЖК/УК)

> Примечание: банковские интеграции (сверка выписок 1С/Kaspi, банковские счета) работают в **демо-режиме (без банковских API-ключей)**.

## Как выложить на GitHub Pages за 1 минуту

1. Код уже отправлен в публичный репозиторий **`Aleks-48/Fixly-site`** (ветка `main`).
2. Откройте на GitHub **Settings → Pages → Source: Deploy from a branch → `main` / `/ (root)` → Save**.
3. Через ~30–60 секунд сайт откроется по адресу **`https://aleks-48.github.io/Fixly-site/`** *(при желании можно подключить свой домен в поле Custom domain)*.

## Как выкладывать Android `.apk` и iOS `.ipa` с проверкой VirusTotal

1. Откройте на GitHub **Releases → Draft a new release** (тег, например `v2.0.0`).
2. Прикрепите файлы (`Fixly-Android.apk`, `Fixly-2.0.0-iPhone-unsigned.ipa`) и нажмите **Publish release**.
3. Посчитайте `SHA-256` локально скриптом ниже и добавьте хэши / ссылку `https://www.virustotal.com/gui/file/<SHA-256>` в описание релиза (или скопируйте готовый workflow из `workflow-templates/virustotal-release.yml` через веб-интерфейс **Actions → New workflow → set up a workflow yourself**, добавив секрет `VT_API_KEY`).
4. Лендинг `index.html` автоматически подтянет свежий релиз и ссылку на VirusTotal через GitHub API.

## Полезный локальный скрипт
```bash
chmod +x scripts/hash-installers.sh
./scripts/hash-installers.sh /путь/к/app-release.apk
```
