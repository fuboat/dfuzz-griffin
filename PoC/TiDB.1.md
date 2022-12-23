## PoC

```sql
SET sql_mode="";
GRANT ALL PRIVILEGES ON *.* to '???';
```

## 复现步骤

使用 TiDB Client 连接 TiDB Server v6.1.0，随后

TiDB Server 协程抛出 runtime error 错误并异常退出。
