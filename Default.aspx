<%@ Page Language="C#" ResponseEncoding="utf-8" %>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>หน้าแรก | Personal Homepage</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <nav class="navbar">
        <div class="nav-container">
            <a href="Default.aspx" class="nav-logo">MyWebsite</a>
            <ul class="nav-links">
                <li><a href="Default.aspx" class="active">Home</a></li>
                <li><a href="About.aspx">About</a></li>
                <li><a href="cv.html">CV</a></li>
                <li><a href="portfolio.html">Portfolio</a></li>
                <li><a href="Contact.aspx">Contact</a></li>
                <li><a href="Guestbook.aspx">Guestbook</a></li>
                <li><a href="hello.aspx">Hello</a></li>
            </ul>
        </div>
    </nav>

    <main class="main-content">
        <section class="hero-section">
            <h1>ยินดีต้อนรับสู่เว็บไซต์ส่วนตัวของฉัน</h1>
            <p>สวัสดี เว็บไซต์นี้จัดทำขึ้นเพื่อนำเสนอข้อมูลส่วนตัว ผลงาน และการบ้านในรายวิชา ตอนนี้เว็บไซต์ถูกอัปเกรดให้ทำงานแบบ Dynamic ด้วย ASP.NET แล้ว</p>
            <a href="About.aspx" class="btn">ทำความรู้จักกันเพิ่มขึ้น</a>

            <div class="server-info">
                <p>🕒 เวลาปัจจุบันบนเซิร์ฟเวอร์ (Server Time): <strong><%= DateTime.Now.ToString("dddd, dd MMMM yyyy HH:mm:ss") %></strong></p>
                <p>🌐 IP Address ของคุณ (Your Host Address): <strong><%= Request.UserHostAddress %></strong></p>
            </div>

            <button type="button" class="btn" onclick="toggleGreeting()">✨ แสดง/ซ่อนคำทักทายพิเศษ</button>
            <div id="greetingBox" class="greeting-box" style="display:none;">
                <p id="greetingText"></p>
            </div>
        </section>
    </main>

    <footer>
        <p>&copy; 2026 เว็บไซต์ส่วนตัวเพื่อการศึกษา. All Rights Reserved.</p>
    </footer>

    <script>
        // JavaScript: แสดง/ซ่อนข้อมูล (interaction) + คำทักทายตามช่วงเวลาของวัน
        function toggleGreeting() {
            var box = document.getElementById("greetingBox");
            var text = document.getElementById("greetingText");
            var hour = new Date().getHours();
            var greeting = "";

            if (hour < 12) {
                greeting = "🌅 อรุณสวัสดิ์! ขอให้เป็นวันที่ดีนะครับ";
            } else if (hour < 18) {
                greeting = "☀️ สวัสดีตอนบ่าย! พักสายตาสักครู่แล้วมาชมผลงานกันต่อ";
            } else {
                greeting = "🌙 สวัสดีตอนเย็น! ขอบคุณที่แวะมาเยี่ยมชมเว็บไซต์นะครับ";
            }

            if (box.style.display === "none") {
                text.innerText = greeting;
                box.style.display = "block";
            } else {
                box.style.display = "none";
            }
        }
    </script>

</body>
</html>
