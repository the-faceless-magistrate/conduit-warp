# Conduit با پشتیبانی Cloudflare WARP

## در راستای مقاومت دیجیتالی مردم ایران 🦁☀️

این رپازیتوری را آماده کردیم تا با استفاده از آن بتوان از **Conduit** (سرور Matrix سبک و سریع) هم به عنوان سرور مستقل و هم پشت شبکه **Cloudflare WARP** استفاده کرد تا احتمال اتصال ایرانیان عزیز را بالا ببریم.

---

## 🎯 هدف پروژه

از آنجایی که **اکثر آی‌پی‌های دیتاسنتری در ایران بسته است**، این پروژه کمک می‌کند که روی سرورهای شما یک **آی‌پی ثانویه برای Conduit** ایجاد شود (پشت شبکه WARP) تا شانس اتصال کاربران ایرانی به شدت افزایش یابد.

### چرا این پروژه مهم است؟

- 🚫 **مسدود بودن IP های معمولی:** اکثر آی‌پی‌های دیتاسنتر و VPS در ایران فیلتر شده‌اند
- 🔓 **دسترسی از طریق WARP:** با استفاده از شبکه Cloudflare WARP، آی‌پی جدیدی از رنج کلادفلر دریافت می‌کنید
- 🔄 **انعطاف‌پذیری بالا:** می‌توانید هم‌زمان هر دو حالت (مستقیم و WARP) را اجرا کنید
- 🌐 **ارتباطات امن:** Matrix پروتکل متن‌باز و رمزنگاری شده‌ای برای ارتباطات است

---

## 📋 پیش‌نیازها

این پروژه علاوه بر سرورها می‌تواند روی **هر محیط داکری** اجرا شود:

- 💻 **سرورهای VPS** (لینوکس)
- 🏠 **Raspberry Pi**
- 🖥️ **کامپیوتر شخصی** (لینوکس، macOS، ویندوز با WSL2)
- ☁️ **سرویس‌های ابری** (AWS، Azure، DigitalOcean و...)

### نرم‌افزارهای مورد نیاز:

- Docker
- Docker Compose

---

## 🏗️ معماری پروژه

این پروژه از **سه سرویس Docker** استفاده می‌کند:

```mermaid
flowchart TB

subgraph DC[Docker Compose]
  subgraph CR[conduit-routed]
    CR1[Conduit Server]
    CR2[IP: Cloudflare WARP]
  end

  subgraph WR[warp-router]
    W1[WARP Client]
    W2[Network Stack / Gateway]
    W1 --> W2
  end

  subgraph CD[conduit]
    CD1[Conduit Server]
    CD2[IP: Direct Server IP]
  end

  CR1 -.->|network_mode: service:warp-router| W2
  W2 --> INET_WARP[Internet via WARP]
  CD1 --> INET_DIRECT[Internet Direct]
end

INET_WARP --> USERS[Iranian Users]
INET_DIRECT --> USERS

style WR fill:#ff9800,stroke:#e65100,stroke-width:2px
style CR fill:#4caf50,stroke:#2e7d32,stroke-width:2px
style CD fill:#2196f3,stroke:#1565c0,stroke-width:2px
style INET_WARP fill:#9c27b0,stroke:#6a1b9a,stroke-width:2px
style INET_DIRECT fill:#9c27b0,stroke:#6a1b9a,stroke-width:2px
style USERS fill:#f44336,stroke:#c62828,stroke-width:2px
```
---

## 🚀 نصب و راه‌اندازی

### پیش‌نیاز: نصب Docker و Docker Compose

برای نصب Docker و Docker Compose، به [مستندات رسمی Docker](https://docs.docker.com/engine/install/) مراجعه کنید.

### اجرای پروژه

```bash
# اجرای تمام سرویس‌ها
docker-compose up -d
```

### دستورات مفید:

```bash
# مشاهده لاگ‌ها
docker-compose logs -f

# بررسی وضعیت سرویس‌ها
docker-compose ps

# توقف سرویس‌ها
docker-compose down
```

---

## 📖 منابع و لینک‌های مفید

- [Conduit - GitLab](https://gitlab.com/famedly/conduit)
- [Matrix Protocol](https://matrix.org)
- [Cloudflare WARP](https://developers.cloudflare.com/warp-client/)
- [Docker Documentation](https://docs.docker.com)
- [Element - کلاینت Matrix](https://element.io)

---

## 📝 لایسنس

این پروژه تحت لایسنس **MIT** منتشر شده است. برای اطلاعات بیشتر به فایل LICENSE مراجعه کنید.

---

## 💬 پشتیبانی

در صورت بروز هرگونه مشکل یا سوال:

- **Issues:** [GitHub Issues](https://github.com/the-faceless-magistrate/conduit-warp/issues)
- **Discussions:** برای بحث و گفتگو از بخش Discussions استفاده کنید

---

## 🙏 تشکر

از تمام کسانی که در راستای آزادی اینترنت و مقاومت دیجیتال تلاش می‌کنند، متشکریم.

**برای ایران آزاد 💚**

---

<div align="center">
ساخته شده با ❤️ برای مردم ایران
</div>
