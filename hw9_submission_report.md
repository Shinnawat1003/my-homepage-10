=== Student Info ===
Name: ชินวัตร กิตต๊ะ (Shinawat Kitta)
Student ID: 6610301003

=== Website Info ===
Local URL:
http://localhost:8080

Public URL:
https://github.com/Shinnawat1003/my-homepage-10

=== Updated Pages ===

--- Page 1 ---
File Name: Default.aspx
Type: ASPX

Description:
หน้าแรกของเว็บไซต์ถูกแปลงจาก index.html เดิมให้เป็น ASPX เพื่อแสดงเวลาปัจจุบันของเซิร์ฟเวอร์และ IP Address ของผู้เข้าชมแบบ Dynamic ด้วยคำสั่ง <%= DateTime.Now %> และ <%= Request.UserHostAddress %> นอกจากนี้ยังมีปุ่ม JavaScript ให้ผู้ใช้กดแสดง/ซ่อนคำทักทายพิเศษที่เปลี่ยนข้อความตามช่วงเวลาของวัน

Code:
```aspx
<%@ Page Language="C#" %>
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

```

--- Page 2 ---
File Name: About.aspx
Type: ASPX

Description:
หน้าเกี่ยวกับฉันถูกแปลงจาก about.html เดิมเป็น ASPX โดยใช้ Application state (แบบง่าย ไม่ใช้ database) เพื่อนับจำนวนครั้งที่มีผู้เข้าชมหน้านี้ และแสดงผลผ่าน <%= Application["AboutVisitCount"] %> อีกทั้งยังมีปุ่ม JavaScript สำหรับกดอ่านข้อมูลเพิ่มเติมแบบ show/hide

Code:
```aspx
<%@ Page Language="C#" %>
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

```

--- Page 3 ---
File Name: Contact.aspx
Type: ASPX

Description:
หน้าติดต่อถูกแปลงจาก contact.html เดิมให้เป็น ASPX ที่มี HTML form ส่งข้อมูล (action) ไปประมวลผลที่ฝั่งเซิร์ฟเวอร์ผ่าน asp:Button OnClick event ซึ่งจะสร้างข้อความยืนยันพร้อมเวลาที่ส่งและ IP Address ของผู้ส่ง ก่อน submit จะมีการตรวจสอบฟอร์มด้วย JavaScript (validateContactForm) เพื่อป้องกันการส่งข้อมูลที่ไม่ครบถ้วน

Code:
```aspx
<%@ Page Language="C#" %>
<script runat="server">
    // Server-side: รับค่าจากฟอร์มแล้วสร้างข้อความยืนยันการส่ง (ไม่ใช้ database)
    protected string confirmationMessage = "";

    protected void btnSend_Click(object sender, EventArgs e)
    {
        string name = txtName.Text.Trim();
        string email = txtEmail.Text.Trim();
        string message = txtMessage.Text.Trim();

        confirmationMessage = "✅ ขอบคุณ " + Server.HtmlEncode(name) + " ระบบได้รับข้อความของคุณเรียบร้อยแล้ว เมื่อเวลา "
            + DateTime.Now.ToString("dd/MM/yyyy HH:mm:ss") + " จาก IP " + Request.UserHostAddress;
    }
</script>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ติดต่อฉัน | Personal Homepage</title>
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
                <li><a href="Contact.aspx" class="active">Contact</a></li>
                <li><a href="Guestbook.aspx">Guestbook</a></li>
            </ul>
        </div>
    </nav>

    <main class="main-content">
        <section class="contact-section">
            <h1>ส่งข้อความติดต่อ (Contact Me)</h1>
            <div class="form-container">

                <% if (!String.IsNullOrEmpty(confirmationMessage)) { %>
                    <div class="alert-success"><%= confirmationMessage %></div>
                <% } %>

                <form id="contactForm" runat="server" onsubmit="return validateContactForm();">
                    <div class="form-group">
                        <label for="txtName">ชื่อผู้ติดต่อ:</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="กรุณากรอกชื่อของคุณ" />
                    </div>

                    <div class="form-group">
                        <label for="txtEmail">อีเมล:</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="example@email.com" />
                    </div>

                    <div class="form-group">
                        <label for="txtMessage">ข้อความ:</label>
                        <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="5" CssClass="form-control" placeholder="พิมพ์ข้อความที่นี่..." />
                    </div>

                    <asp:Button ID="btnSend" runat="server" Text="ส่งข้อความ" CssClass="btn-submit" OnClick="btnSend_Click" OnClientClick="return validateContactForm();" />
                </form>
            </div>
        </section>
    </main>

    <footer>
        <p>&copy; 2026 เว็บไซต์ส่วนตัวเพื่อการศึกษา. All Rights Reserved.</p>
    </footer>

    <script>
        // JavaScript: ตรวจสอบฟอร์มก่อน submit ไปยัง Server (aspx)
        function validateContactForm() {
            var name = document.getElementById("<%= txtName.ClientID %>").value.trim();
            var email = document.getElementById("<%= txtEmail.ClientID %>").value.trim();
            var message = document.getElementById("<%= txtMessage.ClientID %>").value.trim();

            if (name === "") {
                alert("กรุณากรอกชื่อของคุณ");
                return false;
            }
            if (email === "" || email.indexOf("@") === -1) {
                alert("กรุณากรอกอีเมลให้ถูกต้อง");
                return false;
            }
            if (message === "") {
                alert("กรุณากรอกข้อความ");
                return false;
            }
            return true;
        }
    </script>

</body>
</html>

```

--- Page 4 ---
File Name: cv.html
Type: HTML

Description:
หน้า CV ได้รับการปรับปรุงโดยเพิ่มปุ่ม JavaScript สำหรับแสดง/ซ่อนรายละเอียดทักษะ (toggleSkills) เพื่อให้หน้าดูกระชับขึ้นเมื่อโหลดครั้งแรก และปรับลิงก์เมนูนำทางให้เชื่อมกับหน้า ASPX ใหม่ทั้งหมด (Default.aspx, About.aspx, Contact.aspx, Guestbook.aspx)

Code (ส่วนที่เพิ่ม JavaScript):
```html
                <button type="button" class="btn" onclick="toggleSkills()">แสดง/ซ่อนรายละเอียดทักษะ</button>
                <ul id="skillsList" style="display:none; margin-top:0.75rem;">
                    ...
                </ul>
                ...
    <script>
        // JavaScript: แสดง/ซ่อนรายละเอียดทักษะ
        function toggleSkills() {
            var list = document.getElementById("skillsList");
            list.style.display = (list.style.display === "none" || list.style.display === "") ? "block" : "none";
        }
    </script>
```

--- Page 5 ---
File Name: portfolio.html
Type: HTML

Description:
หน้าผลงานได้รับการปรับปรุงโดยเพิ่ม JavaScript ที่แสดง alert แจ้งเตือนผู้ใช้ทุกครั้งที่กดปุ่มดาวน์โหลดผลงาน และปรับลิงก์เมนูนำทางให้ตรงกับหน้า ASPX ใหม่เช่นเดียวกับหน้าอื่น ๆ ในเว็บไซต์

Code (ส่วนที่เพิ่ม JavaScript):
```html
    <script>
        // JavaScript: alert แจ้งเตือนก่อนดาวน์โหลดไฟล์ผลงาน
        var downloadLinks = document.querySelectorAll(".btn-download");
        downloadLinks.forEach(function (link) {
            link.addEventListener("click", function (e) {
                alert("กำลังดาวน์โหลดไฟล์ผลงาน ขอบคุณที่เข้าชมนะครับ!");
            });
        });
    </script>
```

--- Page 6 ---
File Name: Guestbook.aspx
Type: ASPX

Description:
หน้าใหม่ที่สร้างขึ้นตามข้อกำหนดของฟีเจอร์ Guestbook โดยมีฟอร์มรับชื่อและข้อความจากผู้เยี่ยมชม เมื่อกดส่งข้อมูลจะถูกตรวจสอบด้วย JavaScript ก่อน แล้วจึงถูกส่งไปประมวลผลที่ฝั่งเซิร์ฟเวอร์เพื่อเพิ่มเข้า List<string> ที่เก็บไว้ใน Application state และแสดงผลรายการข้อความทั้งหมดด้านล่างฟอร์มทันที (ดูรายละเอียดในหัวข้อ Guestbook Feature ด้านล่าง)

Code:
```aspx
<%@ Page Language="C#" %>
<%@ Import Namespace="System.Collections.Generic" %>
<script runat="server">
    // Server-side: เก็บข้อความ guestbook แบบง่ายด้วย List<string> ใน Application state (จำลองแทน database)
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Application["GuestbookMessages"] == null)
        {
            List<string> initialMessages = new List<string>();
            initialMessages.Add("คุณ A: เว็บไซต์สวยมาก!");
            initialMessages.Add("คุณ B: ขอชื่นชมผลงาน ทำได้ดีมากครับ");
            Application["GuestbookMessages"] = initialMessages;
        }
    }

    protected void btnSubmitMessage_Click(object sender, EventArgs e)
    {
        string name = txtGuestName.Text.Trim();
        string message = txtGuestMessage.Text.Trim();

        // Server-side ตรวจสอบซ้ำอีกชั้น เผื่อ JavaScript ถูกปิด
        if (name != "" && message != "")
        {
            List<string> messages = (List<string>)Application["GuestbookMessages"];
            string entry = "คุณ " + Server.HtmlEncode(name) + ": " + Server.HtmlEncode(message)
                + " (ส่งเมื่อ " + DateTime.Now.ToString("dd/MM/yyyy HH:mm") + ")";
            messages.Insert(0, entry);
            Application["GuestbookMessages"] = messages;

            txtGuestName.Text = "";
            txtGuestMessage.Text = "";
        }
    }
</script>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>สมุดเยี่ยมชม (Guestbook) | Personal Homepage</title>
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
                <li><a href="Guestbook.aspx" class="active">Guestbook</a></li>
            </ul>
        </div>
    </nav>

    <main class="main-content">
        <section class="guestbook-section">
            <h1>สมุดเยี่ยมชม (Guestbook)</h1>
            <p class="subtitle">ผู้เยี่ยมชมทุกท่านสามารถฝากข้อความไว้ให้เจ้าของเว็บไซต์ได้ที่นี่ ข้อความจะถูกแสดงผลด้านล่างทันทีหลังกดส่ง</p>

            <div class="form-container">
                <form id="guestbookForm" runat="server" onsubmit="return validateGuestbookForm();">
                    <div class="form-group">
                        <label for="txtGuestName">ชื่อ:</label>
                        <asp:TextBox ID="txtGuestName" runat="server" CssClass="form-control" placeholder="ชื่อของคุณ" />
                    </div>

                    <div class="form-group">
                        <label for="txtGuestMessage">ข้อความ:</label>
                        <asp:TextBox ID="txtGuestMessage" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control" placeholder="เขียนข้อความถึงเจ้าของเว็บไซต์..." />
                    </div>

                    <asp:Button ID="btnSubmitMessage" runat="server" Text="ส่งข้อความ" CssClass="btn-submit" OnClick="btnSubmitMessage_Click" OnClientClick="return validateGuestbookForm();" />
                </form>
            </div>

            <div class="guestbook-list">
                <h2>ข้อความจากผู้เยี่ยมชม</h2>
                <ul class="guestbook-messages">
                    <% List<string> messages = (List<string>)Application["GuestbookMessages"];
                       foreach (string msg in messages) { %>
                        <li class="guestbook-item"><%= msg %></li>
                    <% } %>
                </ul>
            </div>
        </section>
    </main>

    <footer>
        <p>&copy; 2026 เว็บไซต์ส่วนตัวเพื่อการศึกษา. All Rights Reserved.</p>
    </footer>

    <script>
        // JavaScript: ตรวจสอบ input ก่อน submit (Guestbook Feature requirement)
        function validateGuestbookForm() {
            var name = document.getElementById("<%= txtGuestName.ClientID %>").value.trim();
            var message = document.getElementById("<%= txtGuestMessage.ClientID %>").value.trim();

            if (name === "") {
                alert("กรุณากรอกชื่อ");
                return false;
            }
            if (message === "") {
                alert("กรุณากรอกข้อความ");
                return false;
            }
            return true;
        }
    </script>

</body>
</html>

```

=== ASP.NET Features ===
Number of ASPX pages: 4 (Default.aspx, About.aspx, Contact.aspx, Guestbook.aspx)

Server-side Commands Used:
- <%= DateTime.Now %> (แสดงเวลาปัจจุบันของเซิร์ฟเวอร์ ใน Default.aspx)
- <%= Request.UserHostAddress %> (แสดง IP Address ผู้เข้าชม ใน Default.aspx และใช้ใน Contact.aspx)
- Application["AboutVisitCount"] (นับจำนวนครั้งเข้าชม ใน About.aspx)
- <script runat="server"> พร้อม Page_Load และ OnClick event handler (ใน About.aspx, Contact.aspx, Guestbook.aspx)
- Application["GuestbookMessages"] เก็บ List<string> ของข้อความ guestbook (ใน Guestbook.aspx)
- asp:TextBox / asp:Button web controls (ใน Contact.aspx, Guestbook.aspx)

=== JavaScript Features ===
Pages using JavaScript:
- Default.aspx
- About.aspx
- Contact.aspx
- Guestbook.aspx
- cv.html
- portfolio.html

Functions:
- toggleGreeting() — แสดง/ซ่อนคำทักทายพิเศษตามช่วงเวลาของวัน (Default.aspx)
- toggleMore() — แสดง/ซ่อนข้อมูลเพิ่มเติมเกี่ยวกับผู้จัดทำ (About.aspx)
- toggleSkills() — แสดง/ซ่อนรายละเอียดทักษะ (cv.html)
- validateContactForm() — ตรวจสอบความครบถ้วนของฟอร์มติดต่อก่อน submit (Contact.aspx)
- validateGuestbookForm() — ตรวจสอบชื่อและข้อความก่อน submit ไปยัง Guestbook (Guestbook.aspx)
- download alert listener — แจ้งเตือนเมื่อกดปุ่มดาวน์โหลดผลงาน (portfolio.html)

=== Guestbook Feature ===
Page:
guestbook.aspx (Guestbook.aspx)

Description:
หน้า Guestbook ให้ผู้เยี่ยมชมกรอกชื่อและข้อความผ่านฟอร์ม ก่อนส่งข้อมูลจะถูกตรวจสอบด้วย JavaScript (validateGuestbookForm) เพื่อป้องกันการส่งค่าว่าง เมื่อผ่านการตรวจสอบแล้วข้อมูลจะถูกส่งไปยัง server-side event (btnSubmitMessage_Click) ซึ่งจะเพิ่มข้อความใหม่เข้าไปใน List<string> ที่เก็บอยู่ใน Application state (จำลองแทนฐานข้อมูล) จากนั้นข้อความทั้งหมด รวมถึงข้อความตัวอย่างเริ่มต้น (คุณ A, คุณ B) จะถูกวนลูปแสดงผลด้านล่างฟอร์มทันทีด้วยคำสั่ง <%= msg %>

Code:
```aspx
<%@ Page Language="C#" %>
<%@ Import Namespace="System.Collections.Generic" %>
<script runat="server">
    // Server-side: เก็บข้อความ guestbook แบบง่ายด้วย List<string> ใน Application state (จำลองแทน database)
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Application["GuestbookMessages"] == null)
        {
            List<string> initialMessages = new List<string>();
            initialMessages.Add("คุณ A: เว็บไซต์สวยมาก!");
            initialMessages.Add("คุณ B: ขอชื่นชมผลงาน ทำได้ดีมากครับ");
            Application["GuestbookMessages"] = initialMessages;
        }
    }

    protected void btnSubmitMessage_Click(object sender, EventArgs e)
    {
        string name = txtGuestName.Text.Trim();
        string message = txtGuestMessage.Text.Trim();

        // Server-side ตรวจสอบซ้ำอีกชั้น เผื่อ JavaScript ถูกปิด
        if (name != "" && message != "")
        {
            List<string> messages = (List<string>)Application["GuestbookMessages"];
            string entry = "คุณ " + Server.HtmlEncode(name) + ": " + Server.HtmlEncode(message)
                + " (ส่งเมื่อ " + DateTime.Now.ToString("dd/MM/yyyy HH:mm") + ")";
            messages.Insert(0, entry);
            Application["GuestbookMessages"] = messages;

            txtGuestName.Text = "";
            txtGuestMessage.Text = "";
        }
    }
</script>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>สมุดเยี่ยมชม (Guestbook) | Personal Homepage</title>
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
                <li><a href="Guestbook.aspx" class="active">Guestbook</a></li>
            </ul>
        </div>
    </nav>

    <main class="main-content">
        <section class="guestbook-section">
            <h1>สมุดเยี่ยมชม (Guestbook)</h1>
            <p class="subtitle">ผู้เยี่ยมชมทุกท่านสามารถฝากข้อความไว้ให้เจ้าของเว็บไซต์ได้ที่นี่ ข้อความจะถูกแสดงผลด้านล่างทันทีหลังกดส่ง</p>

            <div class="form-container">
                <form id="guestbookForm" runat="server" onsubmit="return validateGuestbookForm();">
                    <div class="form-group">
                        <label for="txtGuestName">ชื่อ:</label>
                        <asp:TextBox ID="txtGuestName" runat="server" CssClass="form-control" placeholder="ชื่อของคุณ" />
                    </div>

                    <div class="form-group">
                        <label for="txtGuestMessage">ข้อความ:</label>
                        <asp:TextBox ID="txtGuestMessage" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control" placeholder="เขียนข้อความถึงเจ้าของเว็บไซต์..." />
                    </div>

                    <asp:Button ID="btnSubmitMessage" runat="server" Text="ส่งข้อความ" CssClass="btn-submit" OnClick="btnSubmitMessage_Click" OnClientClick="return validateGuestbookForm();" />
                </form>
            </div>

            <div class="guestbook-list">
                <h2>ข้อความจากผู้เยี่ยมชม</h2>
                <ul class="guestbook-messages">
                    <% List<string> messages = (List<string>)Application["GuestbookMessages"];
                       foreach (string msg in messages) { %>
                        <li class="guestbook-item"><%= msg %></li>
                    <% } %>
                </ul>
            </div>
        </section>
    </main>

    <footer>
        <p>&copy; 2026 เว็บไซต์ส่วนตัวเพื่อการศึกษา. All Rights Reserved.</p>
    </footer>

    <script>
        // JavaScript: ตรวจสอบ input ก่อน submit (Guestbook Feature requirement)
        function validateGuestbookForm() {
            var name = document.getElementById("<%= txtGuestName.ClientID %>").value.trim();
            var message = document.getElementById("<%= txtGuestMessage.ClientID %>").value.trim();

            if (name === "") {
                alert("กรุณากรอกชื่อ");
                return false;
            }
            if (message === "") {
                alert("กรุณากรอกข้อความ");
                return false;
            }
            return true;
        }
    </script>

</body>
</html>

```

Features:
- Form: Yes
- Display Messages: Yes
- Validation: Yes

=== CSS Enhancement ===
Description:
เพิ่ม CSS class ใหม่ในไฟล์ css/style.css เพื่อรองรับองค์ประกอบ Dynamic ที่เพิ่มเข้ามา ได้แก่ .server-info และ .greeting-box สำหรับหน้า Default.aspx, .alert-success และ .form-control สำหรับฟอร์มใน Contact.aspx และ Guestbook.aspx, และ .guestbook-list / .guestbook-messages / .guestbook-item สำหรับจัดวางรายการข้อความใน Guestbook ให้มีสไตล์สม่ำเสมอกับหน้าอื่น ๆ ของเว็บไซต์ ทุกหน้าทั้ง ASPX และ HTML ยังคงเชื่อมโยงกับไฟล์ css/style.css ไฟล์เดียวกัน ทำให้ธีมสี ฟอนต์ และเลย์เอาต์ของทั้งเว็บไซต์สม่ำเสมอกันทั้งหมด

=== Feature Checklist ===
- ASPX Pages: Yes
- JavaScript: Yes
- CSS Improved: Yes
- Pages Modified >= 4: Yes
- Guestbook: Yes

=== Screenshot ===

