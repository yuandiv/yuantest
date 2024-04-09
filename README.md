# YuanTest测试管理平台

## 后端

### 安装部署

```
pip install -r requirements.txt
// 手动选择需要升级的包
pip-review --local --interactive
python manage.py makemigrations
python manage.py migrate
python manage.py init (-Y :表示覆盖)
# 将静态文件收集至独立目录
python manage.py collectstatic
python manage.py runserver 0.0.0.0:8000
```

### RabbitMQ 启动

```
rabbitmq-server
```

### Celery 启动

windows环境下:

```
celery -A application worker --concurrency=4 --loglevel=INFO -P threads
或：
celery -A application worker --loglevel=INFO -P eventlet
或：
celery -A application worker --loglevel=INFO -P gevent
```

### Folwer 启动:

```
celery -A application flower
```

## 前端

### 安装部署

```

yarn install
// 手动选择需要升级的包
yarn upgrade-interactive --latest
yarn dev

```

#### 用于开发环境

```

yarn serve

```

#### 用户生产环境

```

yarn build

```

#### Lints

```

yarn lint

```

#### 其他配置

1.[https://cli.vuejs.org/config/](https://cli.vuejs.org/config/).

```

```
