# YuanTest

## backend

### Project setup

```
pip install -r requirements.txt
// 手动选择需要升级的包
pip-review --local --interactive
python manage.py makemigrations
python manage.py migrate
python manage.py init (-Y :表示覆盖)
python manage.py runserver 0.0.0.0:8000
```

### RabbitMQ setup

```
rabbitmq-server
```

### Celery setup

windows:

```
celery -A application worker --concurrency=4 --loglevel=INFO -P threads
或：
celery -A application worker --loglevel=INFO -P eventlet
或：
celery -A application worker --loglevel=INFO -P gevent
```

folwer:

```
celery -A application flower
```

## frontend

### Project setup

```

yarn install
// 手动选择需要升级的包
yarn upgrade-interactive --latest
yarn dev

```

#### Compiles and hot-reloads for development

```

yarn serve

```

#### Compiles and minifies for production

```

yarn build

```

#### Lints and fixes files

```

yarn lint

```

#### Customize configuration

See [Configuration Reference](https://cli.vuejs.org/config/).

```

```
