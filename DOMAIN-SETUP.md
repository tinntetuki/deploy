# 域名配置指南

本文档介绍如何配置 `tinntetuki.asia` 域名来访问开发环境服务。

## 🌐 域名列表

所有服务都配置了独立的域名：

| 服务 | 域名 | 说明 |
|------|------|------|
| 开发网关 | dev.tinntetuki.asia | 主要入口，显示所有服务链接 |
| Jenkins | jenkins.tinntetuki.asia | CI/CD平台 |
| RocketMQ | rocketmq.tinntetuki.asia | 消息队列管理控制台 |
| MinIO | minio.tinntetuki.asia | 对象存储管理界面 |
| Nexus | nexus.tinntetuki.asia | 制品仓库管理 |
| Portainer | portainer.tinntetuki.asia | Docker容器管理 |
| MySQL | mysql.tinntetuki.asia | 数据库连接地址 |
| Redis | redis.tinntetuki.asia | 缓存数据库连接地址 |

## 🛠️ 设置方法

### 自动设置（推荐）

#### Windows:
```cmd
# 以管理员身份运行CMD或PowerShell
cd /path/to/deploy
scripts\setup-hosts.bat
```

#### Linux/Mac:
```bash
# 使用sudo权限运行
cd /path/to/deploy
sudo ./scripts/setup-hosts.sh
```

### 手动设置

1. **找到hosts文件位置**：
   - Windows: `C:\Windows\System32\drivers\etc\hosts`
   - Linux/Mac: `/etc/hosts`

2. **备份原文件**（重要）：
   ```bash
   # Linux/Mac
   sudo cp /etc/hosts /etc/hosts.backup

   # Windows (管理员CMD)
   copy C:\Windows\System32\drivers\etc\hosts C:\Windows\System32\drivers\etc\hosts.backup
   ```

3. **添加域名映射**：
   用文本编辑器打开hosts文件，添加以下内容：
   ```
   # Development Environment - tinntetuki.asia
   127.0.0.1 dev.tinntetuki.asia
   127.0.0.1 jenkins.tinntetuki.asia
   127.0.0.1 rocketmq.tinntetuki.asia
   127.0.0.1 minio.tinntetuki.asia
   127.0.0.1 nexus.tinntetuki.asia
   127.0.0.1 portainer.tinntetuki.asia
   127.0.0.1 mysql.tinntetuki.asia
   127.0.0.1 redis.tinntetuki.asia
   ```

4. **保存文件并刷新DNS缓存**：
   ```bash
   # Windows
   ipconfig /flushdns

   # Mac
   sudo dscacheutil -flushcache

   # Linux
   sudo systemctl restart systemd-resolved
   ```

## 🔍 验证设置

1. **测试域名解析**：
   ```bash
   # 应该返回 127.0.0.1
   ping dev.tinntetuki.asia
   nslookup jenkins.tinntetuki.asia
   ```

2. **访问服务**：
   - 启动开发环境：`docker-compose up -d`
   - 在浏览器中访问：http://dev.tinntetuki.asia
   - 查看所有可用服务链接

## 🚫 撤销设置

如果需要移除域名配置：

### 使用备份恢复：
```bash
# Linux/Mac
sudo cp /etc/hosts.backup /etc/hosts

# Windows (管理员CMD)
copy C:\Windows\System32\drivers\etc\hosts.backup C:\Windows\System32\drivers\etc\hosts
```

### 手动删除：
编辑hosts文件，删除包含 `tinntetuki.asia` 的所有行。

## 🌍 生产环境部署

对于生产环境，你需要：

1. **购买域名**: 在域名注册商购买 `tinntetuki.asia` 域名
2. **配置DNS**: 在DNS提供商添加A记录指向服务器IP
3. **SSL证书**: 为HTTPS访问配置SSL证书
4. **防火墙**: 配置适当的安全规则

### DNS记录示例：
```
A    dev.tinntetuki.asia        → YOUR_SERVER_IP
A    jenkins.tinntetuki.asia    → YOUR_SERVER_IP
A    rocketmq.tinntetuki.asia   → YOUR_SERVER_IP
A    minio.tinntetuki.asia      → YOUR_SERVER_IP
A    nexus.tinntetuki.asia      → YOUR_SERVER_IP
A    portainer.tinntetuki.asia  → YOUR_SERVER_IP
```

## 💡 提示

1. **浏览器缓存**: 如果域名不能立即生效，尝试清除浏览器缓存或使用无痕模式
2. **端口访问**: 即使配置了域名，仍可以使用localhost+端口的方式访问
3. **路径访问**: 也可以通过 `dev.tinntetuki.asia/jenkins/` 等路径访问（兼容模式）
4. **数据库连接**: 在应用程序中可以使用域名连接数据库，如 `mysql.tinntetuki.asia:3306`

## ❓ 常见问题

### Q: 域名访问不了？
A: 检查hosts文件是否正确配置，DNS缓存是否已刷新

### Q: 某个服务域名不工作？
A: 确认Docker服务是否正常启动，查看 `docker-compose ps`

### Q: 如何查看当前hosts配置？
A:
```bash
# Linux/Mac
cat /etc/hosts | grep tinntetuki

# Windows
type C:\Windows\System32\drivers\etc\hosts | findstr tinntetuki
```

### Q: 可以使用其他域名吗？
A: 可以，修改 `.env` 文件中的 `BASE_DOMAIN` 变量，然后重新生成配置