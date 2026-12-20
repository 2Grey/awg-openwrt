# Пакеты AmneziaWG для роутеров с прошивкой OpenWrt

[English](README.en.md) | Russian

![AmneziaWG2.0](https://img.shields.io/badge/AmneziaWG-2.0-green)
![AmneziaWG3.0](https://img.shields.io/badge/AmneziaWG-3.0-orange)
![AmneziaWG3.1](https://img.shields.io/badge/AmneziaWG-3.1-red)

![OpenWrt 24](https://img.shields.io/badge/OpenWrt-24.10.0_~_24.10.8-blue)
![OpenWrt 25](https://img.shields.io/badge/OpenWrt-25.12.0_~_25.12.7-teal)

[![AmneziaWG OpenWrt Feed](https://img.shields.io/badge/AmneziaWG-OpenWrt_Feed-yellow?style=for-the-badge&logo=openwrt)](https://2grey.github.io/awg-openwrt)

## Поддержка AWG 3.1

В ветке `master` содержится согласованный набор компонентов AWG 3.1:

- `kmod-amneziawg` — `v3.1.20261113-02`;
- `amneziawg-tools` — `v3.1.20260812`;
- `luci-proto-amneziawg` — `v3.1.1` — веб-интерфейс, а также импорт и экспорт конфигураций AWG 3.1.

В netifd и LuCI реализована поддержка параметров `HeaderProtectionKey`,
`ContentPaddingAddition`, `RekeyAfterTime`, `RekeyTimeout`, `RejectAfterTime`,
`KeepaliveTimeout`, `MaxHandshakeAttempts`, `RandomTrailers`, `DisableCookies`,
диапазонов `H1-H4` и диапазона `PersistentKeepalive`.

Параметры `RandomTrailers` и `DisableCookies` принимают значения `on` или `off`.
Параметр `RandomTrailers` должен иметь одинаковое значение на обеих сторонах.
Реализация AWG 3.1 сохраняет совместимость с существующими конфигурациями
AWG 3.0, если оба новых параметра отсутствуют или имеют значение `off`.

Диапазоны задаются в формате `нижняя-верхняя` (например, `20-30`) либо одним числом.  
При использовании `HeaderProtectionKey` значения параметров `S1-S4` должны быть не меньше 12.

## Custom package feed (GitHub Pages)

В репозитории также публикуется полнофункциональный [репозиторий пакетов OpenWrt](https://2grey.github.io/awg-openwrt/), включающий подписанные репозитории IPK для OpenWrt 24.x и подписанные репозитории APK для OpenWrt 25.x и более поздних версий.

Чтобы обновить feed из готовых пакетов GitHub Releases, откройте **Actions → Build OpenWrt Feed (By Series) → Run workflow** и выберите `25.12` или `24.10`. Оставьте `targets` и `subtargets` пустыми для всех платформ или укажите оба фильтра. Для одной версии используйте **Build OpenWrt Feed**. [Подробнее о публикации](docs/custom-feed.md#публикация-feed).

[Как обновить OpenWrt 24.10 или 25.12 через наш ASU](docs/attended-sysupgrade.md)

## Установка

### Минимальная установка для splify2

Если туннелями управляет splify2, выполните по SSH одну команду:

```sh
sh <(wget -O - https://raw.githubusercontent.com/2Grey/awg-openwrt/refs/heads/master/amneziawg-feed-install.sh) -m
```

Флаг `-m` устанавливает `kmod-amneziawg`, `amneziawg-tools` и их зависимости.
Скрипт сохраняет уже установленные пакеты LuCI, пропускает настройку интерфейса
и перезапуск сети. Когда модуль готов, откройте **splify2 → Плагины** и установите `awg`.
Для настройки интерфейсов через LuCI используйте полную установку ниже.

### Через Custom package feed

1. Установите пакеты из подписанного репозитория (точная версия OpenWrt и целевая платформа определяются автоматически):  
    
    Для установки русской локализации добавьте флаг `-r` к команде.

    ```sh
    sh <(wget -O - https://raw.githubusercontent.com/2Grey/awg-openwrt/refs/heads/master/amneziawg-feed-install.sh)
    ```

    При переходе с `Slava-Shchipunov/awg-openwrt` установщик удалит старую
    запись feed, адресно заменит identity-hash ограничения AWG-пакетов,
    оставшиеся после установки локальных файлов.

    Перед установкой `luci-proto-amneziawg` скрипт удалит конфликтующий пакет
    `luci-app-amneziawg`, если он установлен. Конфигурация интерфейсов при этом
    не удаляется.

2. Проверьте итоговый отчёт. Оба установщика проверяют утилиты, автозагрузку
   и версию модуля ядра. При необходимости они выполняют `modprobe amneziawg`.
   Если после обновления в памяти осталась предыдущая версия, скрипт предложит
   перезагрузить роутер.
3. Если `netifd` ещё не видит протокол AmneziaWG, подтвердите перезапуск сети
   клавишей `y`. Соединение по SSH или с LuCI может прерваться. При ответе
   по умолчанию или запуске без терминала перезапуск откладывается.
   Его можно выполнить позже командой `/etc/init.d/network restart`.
4. Откройте **Сеть → Интерфейсы → Добавить новый интерфейс** в LuCI и выберите
   `AmneziaWG VPN`. Если видна старая версия страницы, нажмите `Ctrl+F5`.

### Через скрипт настройки

Скрипт `amneziawg-install.sh` скачивает пакеты для вашего устройства из GitHub Releases
и предлагает настроить интерфейс AmneziaWG.

Если настроен другой feed `awg-openwrt` (в том числе для старой версии OpenWrt),
скрипт покажет его адрес и предложит прервать установку, перезаписать feed
актуальным адресом 2Grey с установкой ключа подписи или продолжить без изменений.
По умолчанию установка прерывается. При продолжении все настроенные feeds
проходят обычную проверку доступности.

Если вы согласитесь настроить интерфейс, потребуется ввести запрошенные параметры конфигурации.
При этом скрипт создаст интерфейс, настроит для него правила фаерволла, а также включит маршрутизацию адресов из AllowedIPs; по умолчанию это весь IPv4- и IPv6-трафик (установит в настройках Peer галочку Route Allowed IPs).

Для запуска скрипта подключитесь к роутеру по SSH, введите команду и следуйте инструкциям на экране.

```sh
sh <(wget -O - https://raw.githubusercontent.com/2Grey/awg-openwrt/refs/heads/master/amneziawg-install.sh)
```

При ошибке скачивания пакета из GitHub Releases установщик автоматически пробует
`ghproxy.net`, `ghfast.top`, `gh-proxy.com` и `gh-proxy.org` в указанном порядке.
Для каждого пакета сначала проверяются все источники с расширением текущего
менеджера пакетов (`.apk` или `.ipk`), затем — с альтернативным расширением.
Для каждой попытки задан таймаут ожидания ответа 20 секунд.

Через ENV-переменную `AWG_GITHUB_PROXY` можно указать свой HTTP(S) URL-префикс.
Он будет проверяться **перед прямым скачиванием с GitHub**; если загрузка не
удастся, установщик продолжит перебор источников. Полная ссылка GitHub
добавляется после префикса, например
`https://ghfast.top/https://github.com/2Grey/awg-openwrt/releases/download/...`.
Это адрес сервиса зеркалирования GitHub, а не HTTP CONNECT/SOCKS-прокси.

Для уже скачанного скрипта:

```sh
AWG_GITHUB_PROXY='https://ghfast.top/' sh amneziawg-install.sh
```

Если сам скрипт тоже не скачивается напрямую, загрузите его через зеркало,
затем запустите с переменной:

```sh
wget -O /tmp/amneziawg-install.sh \
  'https://ghfast.top/https://raw.githubusercontent.com/2Grey/awg-openwrt/refs/heads/master/amneziawg-install.sh' &&
AWG_GITHUB_PROXY='https://ghfast.top/' sh /tmp/amneziawg-install.sh
```

Переменная влияет только на загрузку пакетов из GitHub Releases этим
установщиком. Проверка feeds через `apk`/`opkg` использует их настроенные адреса.
Публичные зеркала управляются третьими лицами; их доступность зависит от сети.

> [!IMPORTANT]
> После сохранения настроек, в том числе при импорте через `-c`, скрипт запросит
> подтверждение перезапуска сети. Если вы отказались или запускаете скрипт без
> терминала, примените настройки позже командой `/etc/init.d/network restart`.
> Если после обновления в памяти остался старый модуль ядра, перезагрузите роутер и повторно запустите скрипт.
> После обновления пакетов также очистите браузерный кэш JavaScript LuCI:
> выполните жесткое обновление страницы (`Ctrl+F5`) или откройте LuCI в приватном окне.

Дополнительные флаги скрипта:

| Флаг | Описание                           |
|------|------------------------------------|
| `-e`   | НЕ устанавливать пакет локализации |
| `-m`   | Установить только модуль и утилиты для splify2. Исключает `-a`, `-c` и `-i` |
| `-n`   | НЕ настраивать интерфейс AmneziaWG |
| `-a`   | Профиль подключения: 2.0, 3.0, 3.1 или авто (по умолчанию: авто) |
| `-c`   | Импортировать параметры подключения из `.conf` файла |
| `-s`   | Пропустить установку пакетов и использовать уже установленные пакеты AmneziaWG для настройки интерфейса |
| `-i`   | Имя интерфейса OpenWrt (по умолчанию: `awg1`) |

Установщик может настраивать профили подключения AWG 2.0, 3.0 и 3.1

Для импорта подходит конфигурация, содержащая ровно одну секцию `[Peer]`. Конфигурации с несколькими узлами настраивайте через LuCI.

```sh
sh amneziawg-install.sh -e -a auto -c /root/client.conf
```

Чтобы интерактивно ввести настройки для определенного профиля подключения:

```sh
sh amneziawg-install.sh -a 2.0
sh amneziawg-install.sh -a 3.0
sh amneziawg-install.sh -a 3.1
```

> [!NOTE]
> Скрипт проверяет версию, указанную установленным `amneziawg-tools`,
и отказывается настраивать более новый профиль для более старых версий.
> Если после обновления все еще загружен более старый модуль ядра, перезагрузите маршрутизатор и запустите скрипт снова.

### Проверка информации о роутере

Скрипт выводит версию OpenWrt и LuCI, `target` и `subtarget`, версии обоих
вариантов LuCI-пакета, legacy feeds, AWG-ограничения из `/etc/apk/world`,
состояние фактического LuCI-парсера и версию загруженного модуля ядра
AmneziaWG:

```sh
sh <(wget -O - https://raw.githubusercontent.com/2Grey/awg-openwrt/refs/heads/master/amneziawg-check.sh)
```

### Ручная установка пакетов

Скачайте три обязательных пакета — `amneziawg-tools_*`, `kmod-amneziawg_*` и `luci-proto-amneziawg_*` — со страницы [релизов](https://github.com/2Grey/awg-openwrt/releases) под вашу платформу. Для русской локализации дополнительно скачайте необязательный пакет `luci-i18n-amneziawg-ru_*`. В OpenWrt 24.10 используются пакеты `.ipk`, а в OpenWrt 25.12 — `.apk`.

#### Выбор пакетов для своего устройства

В соответствии с пунктом [Указываем переменные для сборки](https://github.com/itdoginfo/domain-routing-openwrt/wiki/Amnezia-WG-Build#%D1%83%D0%BA%D0%B0%D0%B7%D1%8B%D0%B2%D0%B0%D0%B5%D0%BC%D0%B5%D0%BD%D0%BD%D1%8B%D0%B5-%D0%B4%D0%BB%D1%8F-%D1%81%D0%B1%D0%BE%D1%80%D0%BA%D0%B8) определить target и subtarget вашего устройства.

Далее перейдите на страницу релиза, соответствующего вашей версии OpenWrt, и с помощью поиска по странице (Ctrl+F) найдите три обязательных пакета для своего устройства. Их имена оканчиваются на `target_subtarget.ipk` для OpenWrt 24.10 или на `target_subtarget.apk` для OpenWrt 25.12.

#### Список поддерживаемых версий OpenWrt

1. [25.12.7](https://github.com/2Grey/awg-openwrt/releases/tag/v25.12.7) – AWG-3.1
2. [25.12.6](https://github.com/2Grey/awg-openwrt/releases/tag/v25.12.6) – AWG-3.1
3. [25.12.5](https://github.com/2Grey/awg-openwrt/releases/tag/v25.12.5) – AWG-3.1
4. [25.12.4](https://github.com/2Grey/awg-openwrt/releases/tag/v25.12.4) – AWG-3.1
5. [25.12.3](https://github.com/2Grey/awg-openwrt/releases/tag/v25.12.3) – AWG-3.1
6. [25.12.2](https://github.com/2Grey/awg-openwrt/releases/tag/v25.12.2) – AWG-3.1
7. [25.12.1](https://github.com/2Grey/awg-openwrt/releases/tag/v25.12.1) – AWG-3.1
8. [25.12.0](https://github.com/2Grey/awg-openwrt/releases/tag/v25.12.0) – AWG-3.1
9. [24.10.8](https://github.com/2Grey/awg-openwrt/releases/tag/v24.10.8) – AWG-3.1
10. [24.10.7](https://github.com/2Grey/awg-openwrt/releases/tag/v24.10.7) – AWG-3.1
11. [24.10.6](https://github.com/2Grey/awg-openwrt/releases/tag/v24.10.6) – AWG-3.1
12. [24.10.5](https://github.com/2Grey/awg-openwrt/releases/tag/v24.10.5) – AWG-3.1
13. [24.10.4](https://github.com/2Grey/awg-openwrt/releases/tag/v24.10.4) – AWG-3.1
14. [24.10.3](https://github.com/2Grey/awg-openwrt/releases/tag/v24.10.3) – AWG-3.1
15. [24.10.2](https://github.com/2Grey/awg-openwrt/releases/tag/v24.10.2) – AWG-3.1
16. [24.10.1](https://github.com/2Grey/awg-openwrt/releases/tag/v24.10.1) – AWG-3.1
17. [24.10.0](https://github.com/2Grey/awg-openwrt/releases/tag/v24.10.0) – AWG-3.1

## Сборка пакетов

В репозитории есть скрипт, который получает с сайта OpenWrt список поддерживаемых платформ и автоматически запускает сборку пакетов AmneziaWG для всех устройств.

Сборки для более старых версий OpenWrt доступны в репозитории [Slava-Shchipunov/awg-openwrt](https://github.com/Slava-Shchipunov/awg-openwrt).

### Сборка для одной серии OpenWrt

Откройте **Actions → Build OpenWrt Packages (By Series) → Run workflow**, выберите ветку с исходниками и серию OpenWrt (`25.12` или `24.10`). Оставьте оба фильтра пустыми для сборки всех платформ. Для выборочной сборки укажите оба фильтра, например `targets` = `mediatek` и `subtargets` = `filogic`. Нажмите **Run workflow**.

Каждая серия запускается отдельно. Обе серии могут выполняться одновременно и делят доступные раннеры. Внутри серии workflow по очереди обновляет пакеты во всех опубликованных стабильных релизах этой серии. Платформы одной версии собираются параллельно. При ошибке сборка остальных версий продолжится, а запуск серии завершится с ошибкой. Feed и Snapshot запускаются отдельно.

### Сборка для всех поддерживаемых устройств

1. Создайте форк этого репозитория.
2. Перейдите на вкладку **Actions** и включите GitHub Actions — по умолчанию они отключены в форках.
3. Перейдите на вкладку **Code**, откройте раздел **Releases** в правой части страницы и нажмите **Draft a new release**.
4. Нажмите **Choose a tag** и создайте тег в формате `vX.X.X`, где `X.X.X` — требуемая версия OpenWrt, например `v24.10.8`.
5. В качестве целевой ветки выберите `master`.
6. Укажите название релиза.
7. Нажмите **Publish release**. Создание тега запустит сборку пакетов.

Для публичных репозиториев GitHub предоставляет бесплатные стандартные раннеры. В имеющихся workflow одновременно запускалось до 20 задач. Каждая задача обычно занимает 10–15 минут, а полная сборка — около 60 минут.

### Сборка для определённой платформы

Инструкция по сборке пакетов AWG 1.0 для определённой платформы приведена в [Wiki](https://github.com/itdoginfo/domain-routing-openwrt/wiki/Amnezia-WG-Build). Такая сборка занимает около двух часов.

Текущий стек AWG 3.1, совместимый с профилями подключения AWG 2.0 и 3.0, для определённых платформ можно собрать следующим образом:

1. Создайте форк этого репозитория.
2. Перейдите на вкладку **Actions** и включите GitHub Actions — по умолчанию они отключены в форках.
3. В списке workflow слева выберите **Build OpenWrt Packages**.
4. Нажмите **Run workflow**.
5. Укажите версию OpenWrt, например `24.10.8`; список `target` через запятую, например `stm32,ramips`; и список `subtarget` через запятую, например `stm32mp1,mt7621`. Сборка будет выполнена только для существующих пар `target/subtarget`.
6. Нажмите **Run workflow**. Сборка для одного устройства обычно занимает 10–15 минут; после её завершения будет создан релиз для указанной версии OpenWrt.

### Сборка для OpenWrt Snapshot

Workflow **Build OpenWrt Snapshot** проверяет текущую ревизию и ABI ядра OpenWrt Snapshot, собирает APK-пакеты и публикует их как prerelease. Если все четыре пакета для этой ревизии, платформы и ABI уже опубликованы, повторная сборка пропускается.

Для ручного запуска откройте **Actions → Build OpenWrt Snapshot → Run workflow**. Оставьте `target` и `subtarget` пустыми, чтобы собрать все доступные платформы. Для выборочной сборки укажите оба списка через запятую.

Включите **force_rebuild**, чтобы пересобрать пакеты, даже если они уже опубликованы для текущей ревизии и ABI, например после обновления AmneziaWG. Существующие APK в соответствующем prerelease будут заменены. По умолчанию параметр выключен; сборки по расписанию по-прежнему пропускают уже опубликованные наборы пакетов. Для GL-MT6000 укажите `targets: mediatek` и `subtargets: filogic`.

Workflow также запускается каждые три дня месяца в `21:17 UTC` (`01:17` по Самаре) по расписанию `17 21 */3 * *` и проверяет все поддерживаемые пары `target/subtarget`. `microchipsw/lan969x` временно пропускается: его Snapshot SDK не может упаковать `kmod-crypto-xxhash`, поскольку `xxhash.ko` встроен в ядро.

GitHub запускает `schedule` только для workflow из основной ветки репозитория. В форке также необходимо предварительно включить GitHub Actions.
