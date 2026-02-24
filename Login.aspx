<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>User login</h1>
            <tabel> 
                <tr>
                    <td>Email:</td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    <td>
                        <asp:TextBox ID="email" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <br />
                <td>Password:</td>
                <td><asp:TextBox ID="password" runat="server"></asp:TextBox></td>
            </tabel>
            <br />
            <asp:Button ID="ulogin" runat="server" Text="Login" OnClick="ulogin_Click" />
        </div>
    </form>
</body>
</html>
