# ChemLab

## Химия кафедрасының химиялық реактивтерін есепке алу жүйесі

СӨЖ №15 — DevOps қолданбалы аспектілері  
46-нұсқа

## Жобаның мақсаты

Химиялық реактивтерді есепке алу және ақпараттық жүйеде DevOps құралдарын кешенді қолдану.

## Жүйенің мүмкіндіктері

- Реактивтерді қосу, өзгерту және жою
- Атауы бойынша іздеу
- Қауіптілік кластарын есепке алу
- Салмағы мен жарамдылық мерзімін бақылау
- Қауіптілік кластарының диаграммасы
- 30 реактивтен тұратын демонстрациялық деректер
- REST API
- Healthcheck мониторингі

## Технологиялар

- Python 3.12
- Flask
- PostgreSQL 16
- HTML және CSS
- Docker және Docker Compose
- Git және GitHub
- GitHub Actions
- Pytest және Flake8
- Bash

## Жобаны іске қосу

1. Репозиторийді жүктеу:

```bash
git clone https://github.com/chayhslanaruzhan/chemlab.git
cd chemlab
```

2. Конфигурациялық файлды дайындау:

```bash
cp .env.example .env
```

.env файлындағы үлгілік парольді қауіпсіз парольге ауыстыру қажет.

3. Контейнерлерді іске қосу:

```bash
docker compose up -d --build
```

4. Браузерде ашу:

http://127.0.0.1:8080

## Автоматтандырылған тестілеу

```bash
docker compose run --rm --no-deps -e DATABASE_URL=sqlite:///:memory: web python -m pytest tests/ -v
```

Жергілікті тестілеу нәтижесі: 10/10 тест сәтті өтті.

## Мониторинг

```bash
docker compose ps
docker compose logs
docker stats --no-stream
```

Healthcheck: http://127.0.0.1:8080/health

API: http://127.0.0.1:8080/api/reagents

## Қауіпсіздік

- Non-root appuser пайдаланушысы
- Құпия деректерді .env файлында сақтау
- PostgreSQL ішкі желісін оқшаулау
- Docker Volumes арқылы деректерді тұрақты сақтау
- Веб-серверге жергілікті компьютерден қол жеткізу

## Ескерту

Жоба оқу мақсатында әзірленген. Реактивтердің қауіптілік кластары мен жарамдылық мерзімдері демонстрациялық сипатта.
## Демонстрациялық деректер

Бос деректер қорына 30 реактивті қосу:

```bash
docker compose exec -T db psql -v ON_ERROR_STOP=1 -U chemuser -d chemlab < seed.sql
```

Бұл команданы тек бос деректер қорында орындаңыз.

## Bash автоматтандыру

```bash
./scripts/deploy.sh
./scripts/status.sh
./scripts/backup.sh
```

Деректер қорын қалпына келтіру:

```bash
./scripts/restore.sh backups/filename.sql
```

filename.sql орнына нақты резервтік файл атауын енгізіңіз.

## Тестілеу нәтижелері

- Pytest: 10/10 тест сәтті өтті.
- Flake8: сәтті өтті.
- GitHub Actions: тексерілген барлық workflow орындалуы сәтті аяқталды
- Backup және Restore: 30 жазба қалпына келтірілді.
- Non-root: appuser, UID 999.
- Апатты модельдеу: HTTP 200, HTTP 503, HTTP 200.
- Автоматты бэкап кестесі: әр 6 сағат сайын.

