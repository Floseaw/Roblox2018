# Подробная инструкция по сборке Roblox 2016

## 1. Что понадобится

- Windows 10/11 x64.
- Git for Windows.
- Visual Studio 2022 с workload **Desktop development with C++**.
- Visual Studio 2012 и Update 5: upstream использует старые проекты и инструменты v110.
- Достаточно свободного места на диске: исходный репозиторий очень большой, а сборка создаёт дополнительные промежуточные файлы.
- Для отдельных проектов могут понадобиться дополнительные старые toolset-компоненты (например v140), Windows SDK и Perl.

> Не устанавливай случайные DLL с сайтов. Используй официальные установщики и библиотеки из исходного репозитория.

## 2. Получение исходников

Открой папку с этим репозиторием и запусти:

```bat
setup-source.bat
```

Скрипт скачает исходники в папку `source`. Можно сделать то же вручную:

```bat
git clone https://github.com/SANS3R66/roblox-2016-source-code source
```

## 3. Подготовка переменной CONTRIB_PATH

В upstream-инструкции требуется системная переменная:

- Имя: `CONTRIB_PATH`
- Значение: полный путь к `source\Contribs`

Например, если исходники лежат в `D:\Roblox2016\source`, значение будет:

```text
D:\Roblox2016\source\Contribs
```

Создать её можно в PowerShell (замени путь на свой):

```powershell
[Environment]::SetEnvironmentVariable('CONTRIB_PATH', 'D:\Roblox2016\source\Contribs', 'User')
```

После изменения переменной открой новое окно терминала.

## 4. Сборка сторонних библиотек

Открой `source\BUILDING_CONTRIBS.md` и следуй шагам автора исходников. В текущем upstream-руководстве перечислены:

- Qt 4.8.5 (сборка через VS2012 x86 Native Tools / nmake);
- Boost 1.56.0;
- Curl 7.43.0;
- OpenSSL 1.0.0c (нужен Perl);
- SDL 2.0.4.

Это старые версии. Современная Visual Studio сама по себе не гарантирует, что они соберутся без исправлений. Не пропускай этап подготовки библиотек.

## 5. Сборка решения

1. Открой `source\Client_2016.sln` в Visual Studio 2022.
2. Выбери конфигурацию `Release`.
3. Выбери платформу `Win32`.
4. Сначала собери необходимые проекты-библиотеки, указанные в upstream `BUILDING.md`: `boost.static`, `zlib`, `curl`, `qtnribbon`, `ShaderCompiler`.
5. Затем собери `WindowsClient` / решение.
6. Альтернатива: из корня build-kit запусти `build.bat`. Скрипт вызывает MSBuild с параметрами Release|Win32.

## 6. Где искать EXE

После успешной сборки найди файл `RobloxPlayerBeta.exe` внутри папки `source`. Путь зависит от настроек проекта и может отличаться. Не считай сборку успешной, пока EXE действительно не появился и не запускается.

## 7. Частые ошибки

- **MSB8020 / toolset v110 или v140 не найден:** установи соответствующий компонент Visual Studio/Build Tools. Простая смена toolset может привести к новым ошибкам.
- **Не найден заголовок или .lib:** проверь сборку Contribs и переменную `CONTRIB_PATH`.
- **SDL_scancode.h не найден:** upstream BUILDING.md предлагает проверить настройку include-пути SDL2.0.4 / SDL2.
- **Ошибка доступа к .vcxproj.filters:** проверь атрибут Read-only у файла.
- **Предупреждения трактуются как ошибки:** upstream предлагает проверить параметр Treat Warnings As Errors (/WX) у проблемного проекта. Отключай его только если понимаешь последствия.

## 8. Ссылки

- Исходники: https://github.com/SANS3R66/roblox-2016-source-code
- Оригинальная инструкция: https://github.com/SANS3R66/roblox-2016-source-code/blob/master/BUILDING.md
- Сборка Contribs: https://github.com/SANS3R66/roblox-2016-source-code/blob/master/BUILDING_CONTRIBS.md
- Visual Studio: https://visualstudio.microsoft.com/

## Примечание

Это не официальный клиент Roblox и не готовый игровой дистрибутив. Наличие собранного EXE не гарантирует подключение к современным серверам. Используй исходники в соответствии с применимыми лицензиями и правами.
