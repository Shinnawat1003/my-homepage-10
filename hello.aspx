<%@ Page Language="C#" ResponseEncoding="utf-8" %>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hello ASP.NET | HW10</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <nav class="navbar">
        <div class="nav-container">
            <a href="Default.aspx" class="nav-logo">MyWebsite</a>
            <ul class="nav-links">
                <li><a href="Default.aspx">Home</a></li>
                <li><a href="About.aspx">About</a></li>
                <li><a href="cv.html">CV</a></li>
                <li><a href="portfolio.html">Portfolio</a></li>
                <li><a href="Contact.aspx">Contact</a></li>
                <li><a href="Guestbook.aspx">Guestbook</a></li>
                <li><a href="hello.aspx" class="active">Hello</a></li>
            </ul>
        </div>
    </nav>

    <main class="main-content">
        <section class="hero-section">
            <h1>สวัสดีจาก ASP.NET</h1>
            <p>หน้านี้จัดทำขึ้นเพื่อทดสอบการ Deploy เว็บไซต์ ASP.NET ขึ้น Cloud Hosting (Azure App Service) ตามการบ้าน HW10 โดยแสดงข้อมูลแบบ Dynamic ที่ประมวลผลจากฝั่งเซิร์ฟเวอร์จริง ไม่ใช่ค่าคงที่ที่เขียนตายตัวไว้</p>

            <div class="server-info">
                <p>🕒 เวลาปัจจุบันบนเซิร์ฟเวอร์ (Server Time): <strong><%= DateTime.Now.ToString("dddd, dd MMMM yyyy HH:mm:ss") %></strong></p>
                <p>🌐 IP Address ของคุณ (Your Host Address): <strong><%= Request.UserHostAddress %></strong></p>
                <p>💻 เครื่องเซิร์ฟเวอร์ (Machine Name): <strong><%= Environment.MachineName %></strong></p>
            </div>
        </section>
    </main>

    <footer>
        <p>&copy; 2026 เว็บไซต์ส่วนตัวเพื่อการศึกษา. All Rights Reserved.</p>
    </footer>

</body>
</html>
