<%@ Page Language="C#" ResponseEncoding="utf-8" %>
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
                <li><a href="hello.aspx">Hello</a></li>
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
