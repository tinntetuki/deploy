# 统一开发环境部署方案

这是一个基于Docker和Kubernetes的统一开发环境，解决Python和Java开发过程中服务依赖和环境不一致的问题。

## 📋 包含服务

- **MySQL 8.0** - 关系型数据库
- **Redis 7** - 缓存数据库
- **RocketMQ 5.1.4** - 消息队列 (包含Console管理界面)
- **Jenkins LTS** - CI/CD工具
- **MinIO** - 对象存储服务 (S3兼容)
- **Nexus 3** - Maven/npm/Docker仓库管理
- **Portainer** - Docker容器管理和日志查看
- **Nginx** - 反向代理和负载均衡

## 🚀 快速开始

### 第一步：设置域名解析

#### Windows:
```cmd
# 以管理员身份运行
scripts\setup-hosts.bat
```

#### Linux/Mac:
```bash
# 设置hosts文件
sudo ./scripts/setup-hosts.sh
```

### 第二步：启动服务

#### Windows:
```cmd
# 启动所有服务
scripts\start.bat

# 查看服务状态
docker-compose ps

# 查看日志
scripts\logs.bat [service-name]

# 停止服务
scripts\stop.bat
```

#### Linux/Mac:
```bash
# 给脚本执行权限
chmod +x scripts/*.sh

# 启动所有服务
./scripts/start.sh

# 查看服务状态
./scripts/status.sh

# 查看日志
./scripts/logs.sh [service-name]

# 停止服务
./scripts/stop.sh
```

### Kubernetes 方式

```bash
# 部署到K8s集群
./scripts/k8s-deploy.sh

# 端口转发访问服务
kubectl port-forward svc/nginx 8080:80 -n development
kubectl port-forward svc/mysql 3306:3306 -n development
kubectl port-forward svc/redis 6379:6379 -n development
```

## 🌐 服务访问地址

### 🎯 推荐访问方式 (域名)
设置hosts文件后，使用以下域名访问：
- **开发网关**: http://dev.tinntetuki.asia
- **Jenkins**: http://jenkins.tinntetuki.asia
- **RocketMQ Console**: http://rocketmq.tinntetuki.asia
- **MinIO Console**: http://minio.tinntetuki.asia
- **Nexus Repository**: http://nexus.tinntetuki.asia
- **Portainer**: http://portainer.tinntetuki.asia
- **MySQL**: mysql.tinntetuki.asia:3306
- **Redis**: redis.tinntetuki.asia:6379

### 🔗 备用访问方式 (localhost)
- **主网关**: http://localhost
- **Jenkins**: http://localhost:8080 或 http://localhost/jenkins/
- **RocketMQ Console**: http://localhost:8180 或 http://localhost/rocketmq/
- **MinIO Console**: http://localhost:9001 或 http://localhost/minio/
- **Nexus Repository**: http://localhost:8081 或 http://localhost/nexus/
- **Portainer**: http://localhost:9443 或 http://localhost/portainer/
- **MySQL**: localhost:3306 (用户: root, 密码: Cz123456)
- **Redis**: localhost:6379

### 🔑 默认登录信息
- **MinIO**: 用户名 `minioadmin`, 密码 `minioadmin123`
- **Nexus**: 初始密码在容器中 `/nexus-data/admin.password`
- **Portainer**: 首次访问时设置管理员密码

### Kubernetes 环境
需要使用 `kubectl port-forward` 命令进行端口转发访问

## 📁 项目结构

```
deploy/
├── docker-compose.yml          # Docker Compose主配置
├── .env                       # 环境变量配置
├── configs/                   # 服务配置文件
│   ├── mysql/                # MySQL配置
│   ├── nginx/                # Nginx配置
│   └── rocketmq/             # RocketMQ配置
├── k8s/                      # Kubernetes配置文件
│   ├── namespace.yaml
│   ├── mysql.yaml
│   ├── redis.yaml
│   ├── rocketmq.yaml
│   ├── jenkins.yaml
│   └── nginx.yaml
├── scripts/                  # 管理脚本
│   ├── start.sh/bat         # 启动脚本
│   ├── stop.sh/bat          # 停止脚本
│   ├── logs.sh/bat          # 日志查看脚本
│   ├── status.sh            # 状态检查脚本
│   └── k8s-deploy.sh        # K8s部署脚本
├── data/                    # 数据持久化目录
└── logs/                    # 日志文件目录
```

## ⚙️ 配置说明

### 环境变量 (.env)
- `MYSQL_ROOT_PASSWORD`: MySQL root密码 (默认: Cz123456)
- `MYSQL_DATABASE`: 默认数据库名 (默认: dev_db)
- `REDIS_PORT`: Redis端口 (默认: 6379)
- `JENKINS_PORT`: Jenkins端口 (默认: 8080)
- `NGINX_PORT`: Nginx端口 (默认: 80)

### 资源限制
默认配置为轻量级开发环境，可根据系统性能调整：
- MySQL: 512MB内存
- Redis: 256MB内存
- Jenkins: 1GB内存
- RocketMQ: 512MB内存

## 🔧 常用操作

### Docker Compose

```bash
# 启动特定服务
docker-compose up -d mysql redis

# 重启服务
docker-compose restart jenkins

# 查看服务日志
docker-compose logs -f mysql

# 进入容器
docker-compose exec mysql bash

# 清理数据卷 (谨慎操作)
docker-compose down -v
```

### Kubernetes

```bash
# 查看Pod状态
kubectl get pods -n development

# 查看服务
kubectl get svc -n development

# 查看日志
kubectl logs -f deployment/mysql -n development

# 进入Pod
kubectl exec -it deployment/mysql -n development -- bash

# 扩展服务
kubectl scale deployment/jenkins --replicas=2 -n development
```

## 🐛 故障排除

### 常见问题

1. **端口冲突**
   ```bash
   # 检查端口占用
   netstat -tulpn | grep [port]
   # 修改 .env 文件中的端口配置
   ```

2. **服务启动失败**
   ```bash
   # 查看具体错误日志
   docker-compose logs [service-name]
   ```

3. **数据持久化问题**
   ```bash
   # 检查数据卷
   docker volume ls
   # 检查目录权限
   ls -la data/
   ```

4. **内存不足**
   ```bash
   # 查看资源使用
   docker stats
   # 调整 .env 中的内存限制
   ```

### Jenkins 初始密码
```bash
# Docker Compose
docker-compose exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword

# Kubernetes
kubectl exec deployment/jenkins -n development -- cat /var/jenkins_home/secrets/initialAdminPassword
```

## 💡 开发建议

1. **数据备份**: 定期备份重要数据卷
2. **资源监控**: 使用 `docker stats` 或 K8s monitoring 监控资源使用
3. **网络隔离**: 生产环境建议使用独立网络配置
4. **安全设置**: 修改默认密码，启用SSL/TLS
5. **性能优化**: 根据实际负载调整资源限制

## 🆘 支持

如有问题，请检查：
1. Docker/Kubernetes 是否正常运行
2. 端口是否被占用
3. 系统资源是否充足
4. 配置文件是否正确

更多帮助请查看 `CLAUDE.md` 文件中的详细说明。