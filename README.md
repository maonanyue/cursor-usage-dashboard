# 📊 Cursor Team Usage Dashboard

一个用于分析和可视化 Cursor Team 使用情况的纯静态网页工具。

[![GitHub Pages](https://img.shields.io/badge/demo-GitHub%20Pages-blue)](https://你的用户名.github.io/cursor-usage-dashboard/)
[![License](https://img.shields.io/badge/license-MIT-green)](LICENSE)

## ✨ 特点

- ✅ **纯静态网页**：无需安装任何软件，无需本地服务器
- ✅ **拖拽上传**：支持点击选择或直接拖拽 CSV 文件
- ✅ **完全本地运行**：数据在浏览器中处理，不上传任何信息
- ✅ **即开即用**：打开网页即可使用
- ✅ **功能完整**：搜索、排序、导出、统计一应俱全
- ✅ **响应式设计**：支持各种屏幕尺寸

## 🚀 在线体验

访问在线演示：[https://你的用户名.github.io/cursor-usage-dashboard/](https://你的用户名.github.io/cursor-usage-dashboard/)

## 📖 使用方法

### 步骤1: 获取 CSV 数据文件

在**已登录 Cursor 的浏览器**中，访问以下链接（将 `teamId` 改为你的团队ID）：

```
https://cursor.com/api/dashboard/export-usage-events-csv?teamId=6846194&strategy=tokens
```

CSV 文件会自动下载。

### 步骤2: 打开 Dashboard

访问 [在线演示地址](https://你的用户名.github.io/cursor-usage-dashboard/) 或下载 `index.html` 在本地打开。

### 步骤3: 上传 CSV 文件

有两种方式：
1. **点击上传区域**：点击页面中的上传区，选择 CSV 文件
2. **拖拽上传**：直接将 CSV 文件拖拽到页面的上传区域

### 步骤4: 查看统计结果

自动生成详细的统计报表！

## 📊 功能说明

### 统计指标

每个用户会显示以下数据：
- **记录数**：API 调用次数
- **Input (w/ Cache Write)**：带缓存写入的输入 Token
- **Input (w/o Cache Write)**：不带缓存写入的输入 Token
- **Cache Read**：缓存读取 Token
- **Output Tokens**：输出 Token
- **Total Tokens**：总 Token 数
- **Cost**：费用（美元）
- **使用的模型**：去重后的模型列表

### 交互功能

1. **🔍 搜索**：在搜索框输入用户邮箱快速过滤
2. **📊 排序**：点击表头任意列标题进行排序（再次点击切换升序/降序）
3. **💾 导出**：点击"导出统计结果"保存为 CSV 文件
4. **📁 重新选择**：点击"重新选择文件"上传新的数据

## 🎨 截图

### 上传界面
![上传界面](https://via.placeholder.com/800x400?text=Upload+Interface)

### 统计报表
![统计报表](https://via.placeholder.com/800x400?text=Statistics+Dashboard)

## 🔧 本地开发

### 克隆项目

```bash
git clone https://github.com/你的用户名/cursor-usage-dashboard.git
cd cursor-usage-dashboard
```

### 本地预览

直接在浏览器中打开 `index.html` 文件即可。

或使用简单的 HTTP 服务器：

```bash
# Python 3
python3 -m http.server 8000

# Node.js (需要安装 http-server)
npx http-server
```

然后访问 `http://localhost:8000`

## 📁 项目结构

```
cursor-usage-dashboard/
├── index.html          # 主页面（包含所有功能）
├── README.md           # 项目说明
└── LICENSE             # 开源协议
```

## 💡 提示

### 如何修改 Team ID？

在获取 CSV 文件的链接中修改 `teamId=` 后面的数字：

```
https://cursor.com/api/dashboard/export-usage-events-csv?teamId=你的TeamID&strategy=tokens
```

### 如何获取不同时间范围的数据？

在链接中添加 `startDate` 和 `endDate` 参数（时间戳格式）：

```
https://cursor.com/api/dashboard/export-usage-events-csv?teamId=6846194&startDate=1704067200000&endDate=1706745599999&strategy=tokens
```

## 🌐 浏览器支持

- ✅ Chrome 90+
- ✅ Edge 90+
- ✅ Firefox 88+
- ✅ Safari 14+

## 🔒 隐私与安全

- ✅ 所有数据处理都在浏览器本地完成
- ✅ 不会上传任何数据到服务器
- ✅ 不使用任何第三方分析服务
- ✅ 完全开源，代码可审查

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

1. Fork 本项目
2. 创建你的特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交你的更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启一个 Pull Request

## 📝 更新日志

### v2.0 (2026-02-04)
- ✅ 纯静态版本发布
- ✅ 添加拖拽上传功能
- ✅ 优化界面交互
- ✅ 简化使用流程

## 📄 开源协议

本项目采用 [MIT License](LICENSE) 开源协议。

## 📞 联系方式

如有问题或建议，请：
- 提交 [Issue](https://github.com/你的用户名/cursor-usage-dashboard/issues)
- 发送邮件至：your-email@example.com

## ⭐ Star History

如果这个项目对你有帮助，请给一个 Star ⭐️

---

**开源免费 | 安全可靠 | 简单易用**

Made with ❤️ by [你的名字]
