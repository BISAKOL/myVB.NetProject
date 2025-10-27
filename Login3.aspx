<%@ Page Language="VB" AutoEventWireup="false" CodeBehind="Login3.aspx.vb" Inherits="VBLoginProject3.Login3" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Login — Glass Dark</title>
    <style>
        /* Keep consistent dark glass style but different accent (teal) */
        body {
            margin:0;
            height:100vh;
            display:flex;
            align-items:center;
            justify-content:center;
            font-family: 'Segoe UI', Tahoma, sans-serif;
            background: linear-gradient(135deg, #061018 0%, #00111b 100%);
            color:#dff7f2;
        }
        .card {
            width:360px;
            padding:26px;
            border-radius:12px;
            backdrop-filter: blur(6px);
            background: linear-gradient(180deg, rgba(255,255,255,0.02), rgba(255,255,255,0.01));
            border:1px solid rgba(255,255,255,0.04);
            box-shadow: 0 10px 30px rgba(0,0,0,0.65);
        }
        h2 { margin:0 0 14px 0; color:#9ef0df; text-align:center; }
        input[type="text"], input[type="password"] {
            width:100%;
            padding:10px 12px;
            border-radius:8px;
            border:1px solid rgba(255,255,255,0.04);
            background: rgba(255,255,255,0.01);
            color: #eafff6;
            outline:none;
            font-size:14px;
        }
        .btn-login {
            margin-top:14px;
            width:100%;
            padding:10px;
            border-radius:10px;
            border:none;
            cursor:pointer;
            font-weight:700;
            background: linear-gradient(90deg,#00d2b3,#00a3ff);
            color:#002222;
            box-shadow: 0 6px 18px rgba(0,160,200,0.14);
        }
        .nav { margin-top:12px; text-align:center; color:#a9f0df; font-size:13px; }
        .nav a { color:#eafff6; text-decoration:none; font-weight:600; }
        #lblMessage { margin-top:8px; display:block; text-align:center; font-size:13px; color:#ffd1d1; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="card">
            <h2>Sign in to continue</h2>

            <asp:TextBox ID="txtUsername" runat="server" placeholder="Username"></asp:TextBox><br />
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Password"></asp:TextBox>

            <asp:Button ID="btnLogin" CssClass="btn-login" runat="server" Text="Login" OnClick="btnLogin_Click" />
            <asp:Label ID="lblMessage" runat="server"></asp:Label>

            <div class="nav">
                New here? <a href="Register3.aspx">Create an account</a>
            </div>
        </div>
    </form>
</body>
</html>
