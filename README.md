# YuanTest 测试管理平台

## 后端

### 安装部署

```
pip install -r requirements.txt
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

windows 环境下:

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

## 升级依赖

```
// 升级前端依赖
yarn upgrade-interactive --latest
// 升级后台依赖
pip-review --local --interactive
```

#### 镜像源配置

```
// 前端镜像源
// 阿里镜像源
yarn config set registry https://registry.npmmirror.com/
// 官方镜像源
yarn config set registry https://registry.yarnpkg.com/
// 后端镜像源
pip config set global.index-url https://mirrors.aliyun.com/pypi/simple
pip config set install.trusted-host mirrors.aliyun.com

pip config set global.index-url https://pypi.tuna.tsinghua.edu.cn/simple/
pip config set install.trusted-host pypi.tuna.tsinghua.edu.cn
```

#### 断网状态下依赖包下载

```
mkdir /path/to/downloaded_packages
pip download -r requirements.txt -d /path/to/downloaded_packages
cp -r /path/to/old/env /path/to/new/env
cp /path/to/downloaded_packages /path/to/new/downloaded_packages
cp /path/to/old/requirements.txt /path/to/new/
source /path/to/new/env/bin/activate
# --no-index 告诉pip不要使用PyPI，--find-links指向下载的包所在的文件夹，pip将从这个目录查找和安装包。
pip install --no-index --find-links=/path/to/new/downloaded_packages -r /path/to/new/requirements.txt
```

AAA