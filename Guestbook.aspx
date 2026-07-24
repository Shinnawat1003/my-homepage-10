<%@ Page Language="C#" ResponseEncoding="utf-8" %>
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
                <li><a href="hello.aspx">Hello</a></li>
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
