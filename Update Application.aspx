<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Update Application.aspx.cs" Inherits="Update_Application" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table style="width:60%; border-collapse:collapse;">
        <tr>
            <td colspan="2" align="center">
                <h2>UPDATE LOAN APPLICATION</h2>
            </td>
        </tr>
        <tr>
            <td>Loan No:</td>
            <td><asp:TextBox ID="TextBox1" runat="server" />&nbsp;&nbsp;
                <asp:Button ID="Button1" runat="server" Text="Get Loan Details" OnClick="Button1_Click" />
            </td>
        </tr>
        <tr>
            <td>Saving Account No:</td>
            <td><asp:TextBox ID="txtAccountNo" runat="server" /></td>
        </tr>

        <tr>
            <td>Account Holder Name:</td>
            <td><asp:TextBox ID="txtName" runat="server" /></td>
        </tr>

        <tr>
            <td>Loan Category:</td>
            <td>
                <asp:DropDownList ID="ddlCategory" runat="server">
                    <asp:ListItem Text="Unbound" />
                    <asp:ListItem Text="Secured" />
                    <asp:ListItem Text="Unsecured" />
                </asp:DropDownList>
            </td>
        </tr>

        <tr>
            <td>Loan Type:</td>
            <td>
                <asp:DropDownList ID="ddlLoanType" runat="server">
                    <asp:ListItem Text="Home Loan" />
                    <asp:ListItem Text="Car Loan" />
                    <asp:ListItem Text="Personal Loan" />
                    <asp:ListItem Text="Education Loan" />
                </asp:DropDownList>
            </td>
        </tr>

        <tr>
            <td>Loan Issue Date:</td>
            <td><asp:TextBox ID="txtDate" runat="server" TextMode="Date" /></td>
        </tr>

        <tr>
            <td>Loan Amount:</td>
            <td><asp:TextBox ID="txtAmount" runat="server" /></td>
        </tr>

        <tr>
            <td>Current Address:</td>
            <td><asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="3" /></td>
        </tr>

        <tr>
            <td>Loan Remarks:</td>
            <td><asp:TextBox ID="txtRemarks" runat="server" TextMode="MultiLine" Rows="3" /></td>
        </tr>

        <tr>
            <td colspan="2" align="center">
                <asp:Button ID="btnUpdate" runat="server" Text="Upadte Application" OnClick="btnUpdate_Click"/><br />
                <asp:Label ID="lblMsg" runat="server" />
            </td>
        </tr>
    </table>
</asp:Content>

