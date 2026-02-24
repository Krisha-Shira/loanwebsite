<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="New Application.aspx.cs" Inherits="New_Application" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table style="width:60%; border-collapse:collapse;">
        <tr>
            <td colspan="2" align="center">
                <h2>NEW LOAN APPLICATION</h2>
            </td>
        </tr>
        <tr>
            <td>Saving Account No:</td>
            <td><asp:TextBox ID="txtAccountNo" runat="server" AutoPostBack="true" OnTextChanged="txtAccountNo_TextChanged" />
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Account No. is required." ControlToValidate="txtAccountNo" ForeColor="#990000"></asp:RequiredFieldValidator>
            </td>
        </tr>

        <tr>
            <td>Account Holder Name:</td>
            <td><asp:TextBox ID="txtName" runat="server" />
            </td>
        </tr>

        <tr>
            <td>Loan Category:</td>
            <td>
                <asp:DropDownList ID="ddlCategory" runat="server">
                    <asp:ListItem Text="Select" />
                    <asp:ListItem Text="Secured" />
                    <asp:ListItem Text="Unbound" />
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Select loan category." ControlToValidate="ddlCategory" ForeColor="#990000" EnableViewState="True" InitialValue="Select"></asp:RequiredFieldValidator>
            </td>
        </tr>

        <tr>
            <td>Loan Type:</td>
            <td>
                <asp:DropDownList ID="ddlLoanType" runat="server">
                    <asp:ListItem Text="Select" />
                    <asp:ListItem Text="Home Loan" />
                    <asp:ListItem Text="Car Loan" />
                    <asp:ListItem Text="Personal Loan" />
                    <asp:ListItem Text="Education Loan" />
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="Select loan type." ControlToValidate="ddlLoanType" ForeColor="#990000" EnableViewState="True" InitialValue="Select"></asp:RequiredFieldValidator>
            </td>
        </tr>

        <tr>
            <td>Loan Issue Date:</td>
            <td><asp:TextBox ID="txtDate" runat="server" TextMode="Date" />
                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="Issue date is required." ControlToValidate="txtDate" ForeColor="#990000"></asp:RequiredFieldValidator>
            </td>
        </tr>

        <tr>
            <td>Loan Amount:</td>
            <td><asp:TextBox ID="txtAmount" runat="server" />
                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ErrorMessage="Amount is required." ControlToValidate="txtAmount" ForeColor="#990000"></asp:RequiredFieldValidator><br />
                <asp:RangeValidator ID="RangeValidator1" runat="server" ErrorMessage="Amount must be within 50000 to 2000000." ControlToValidate="txtAmount" ForeColor="#990000" MaximumValue="2000000" MinimumValue="50000" Type="Integer"></asp:RangeValidator>
            </td>
        </tr>

        <tr>
            <td>Current Address:</td>
            <td><asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="3" />
                <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ErrorMessage="Address is required." ForeColor="#990000" ControlToValidate="txtAddress"></asp:RequiredFieldValidator>
            </td>
        </tr>

        <tr>
            <td>Loan Remarks:</td>
            <td><asp:TextBox ID="txtRemarks" runat="server" TextMode="MultiLine" Rows="3" />
                <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ErrorMessage="Loan remarks is required." ControlToValidate="txtRemarks" ForeColor="#990000"></asp:RequiredFieldValidator>
            </td>
        </tr>

        <tr>
            <td colspan="2" align="center">
                <asp:Button ID="btnSubmit" runat="server" Text="Submit Application" OnClick="btnSubmit_Click"/><br />
                <asp:Label ID="lblMsg" runat="server" />
            </td>
        </tr>
    </table>
</asp:Content>

