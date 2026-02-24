<%@ Page Title="View All"
    Language="C#"
    MasterPageFile="~/MasterPage.master"
    AutoEventWireup="true"
    CodeFile="View All.aspx.cs"
    Inherits="View_All" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .grid {
            width: 100%;
            border-collapse: collapse;
        }
        .grid th, .grid td {
            border: 1px solid black;
            padding: 6px;
            text-align: center;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- GridView Table -->
    <asp:GridView ID="GridView1" runat="server"
        CssClass="grid"
        AutoGenerateColumns="False">

        <Columns>
            <asp:BoundField DataField="LoanNo" HeaderText="Loan No" />
            <asp:BoundField DataField="AccountNo" HeaderText="Account No" />
            <asp:BoundField DataField="ActHolderName" HeaderText="Account Holder Name" />
            <asp:BoundField DataField="Profession" HeaderText="Profession" />
            <asp:BoundField DataField="Email" HeaderText="Email" />
            <asp:BoundField DataField="ContactNo" HeaderText="Contact No" />
            <asp:BoundField DataField="LoanCategory" HeaderText="Loan Category" />
            <asp:BoundField DataField="LoanType" HeaderText="Loan Type" />
            <asp:BoundField DataField="IssueDate" HeaderText="Issue Date" />
            <asp:BoundField DataField="Amount" HeaderText="Amount" />
            <asp:BoundField DataField="CurrentAddress" HeaderText="Current Address" />
            <asp:BoundField DataField="LoanRemarks" HeaderText="Loan Remarks" />
        </Columns>

    </asp:GridView>

        <%-- 
    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:DBConnection %>"
        SelectCommand="SELECT * FROM LoanDetails">
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSource2" runat="server"
        ConnectionString="<%$ ConnectionStrings:DBConnection %>"
        SelectCommand="SELECT * FROM LoanDetails">
    </asp:SqlDataSource>
    --%>

    <!-- Label to show total -->
    <p style="text-align:center; font-weight:bold;">
        Total No. of Entries: <asp:Label ID="lblTotal" runat="server" Text="0"></asp:Label>
    </p>

    <!-- Button to calculate total -->
    <div style="text-align:center; margin-bottom:20px;">
        <asp:Button ID="btnGetTotal" runat="server" Text="Get Total"/>
    </div>


</asp:Content>