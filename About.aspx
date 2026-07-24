<%@ Page Language="C#" ResponseEncoding="utf-8" %>
<%@ Import Namespace="System" %>
<script runat="server">
    // Server-side: นับจำนวนครั้งที่มีคนเข้าชมหน้านี้ โดยเก็บค่าไว้ใน Application state (ไม่ใช้ database)
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Application["AboutVisitCount"] == null)
        {
            Application["AboutVisitCount"] = 1;
        }
        else
        {
            Application["AboutVisitCount"] = (int)Application["AboutVisitCount"] + 1;
        }
    }
</script>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>เกี่ยวกับฉัน | Personal Homepage</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <nav class="navbar">
        <div class="nav-container">
            <a href="Default.aspx" class="nav-logo">MyWebsite</a>
            <ul class="nav-links">
                <li><a href="Default.aspx">Home</a></li>
                <li><a href="About.aspx" class="active">About</a></li>
                <li><a href="cv.html">CV</a></li>
                <li><a href="portfolio.html">Portfolio</a></li>
                <li><a href="Contact.aspx">Contact</a></li>
                <li><a href="Guestbook.aspx">Guestbook</a></li>
                <li><a href="hello.aspx">Hello</a></li>
            </ul>
        </div>
    </nav>

    <main class="main-content">
        <section class="about-section">
            <h1>เกี่ยวกับฉัน (About Me)</h1>
            <div class="about-container">
                <img src="images/profile.jpg" alt="รูปภาพนักศึกษา" class="profile-img">
                <div class="about-text">
                    <p>สวัสดี ยินดีต้อนรับสู่หน้าแนะนำตัวอย่างเป็นทางการ ผมนายชินวัตร กิตต๊ะ ผมสนใจในการพัฒนาเว็บไซต์และการเรียนรู้เทคโนโลยีใหม่ๆ บนระบบ Cloud</p>
                    <p>เป้าหมายของเว็บไซต์นี้คือการรวบรวมชิ้นงานและการบ้านในรายวิชา เพื่อสร้างคลังสะสมผลงาน (Portfolio) สำหรับการทำงานในอนาคต</p>

                    <button type="button" class="btn" onclick="toggleMore()">อ่านเพิ่มเติมเกี่ยวกับผม</button>
                    <div id="moreInfo" style="display:none;">
                        <p>นอกจากงานเขียนเว็บไซต์แล้ว ผมยังสนใจเรื่องระบบเซิร์ฟเวอร์ (IIS), การ Deploy ขึ้น Cloud และการนำ AI มาช่วยเขียนโค้ดให้เร็วและเป็นระบบมากขึ้น</p>
                        <p>หน้านี้ถูกเข้าชมไปแล้วทั้งหมด <strong><%= Application["AboutVisitCount"] %></strong> ครั้ง นับตั้งแต่เซิร์ฟเวอร์เริ่มทำงาน</p>
                    </div>
                </div>
            </div>
        </section>
    </main>

    <footer>
        <p>&copy; 2026 เว็บไซต์ส่วนตัวเพื่อการศึกษา. All Rights Reserved.</p>
    </footer>

    <script>
        // JavaScript: แสดง/ซ่อนข้อมูลเพิ่มเติม
        function toggleMore() {
            var box = document.getElementById("moreInfo");
            if (box.style.display === "none" || box.style.display === "") {
                box.style.display = "block";
            } else {
                box.style.display = "none";
            }
        }
    </script>

</body>
</html>
