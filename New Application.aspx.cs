using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class New_Application : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["email"] == null)
        {
            // Not logged in, redirect to login page
            Response.Redirect("Login.aspx");
        }
    }

    protected void txtAccountNo_TextChanged(object sender, EventArgs e)
    {
        string conStr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\Asp.net\PJT\LoanWebsite\App_Data\LoanDatabase.mdf;Integrated Security=True";

        SqlConnection con = new SqlConnection(conStr);

        string query = "SELECT ActHolderName FROM Account WHERE SavingActNo = @SavingActNo";
        SqlCommand cmd = new SqlCommand(query, con);
        cmd.Parameters.AddWithValue("@SavingActNo", txtAccountNo.Text);

        con.Open();
        SqlDataReader dr = cmd.ExecuteReader();
                                                                                                                                                                                                                                            
        if (dr.Read())
        {
            txtName.Text = dr["ActHolderName"].ToString();
        }

        con.Close();
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid)
        {
            return;
        }

        string constr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\Asp.net\PJT\LoanWebsite\App_Data\LoanDatabase.mdf;Integrated Security=True";
        SqlConnection con = new SqlConnection(constr);
        string query = "INSERT INTO Loan (AccountNo, LoanCategory, LoanType, IssueDate, Amount, CurrentAddress, LoanRemarks) VALUES (@AccountNo, @LoanCategory, @LoanType, @IssueDate, @Amount, @CurrentAddress, @LoanRemarks)";
        
        SqlCommand cmd = new SqlCommand(query, con);
        cmd.Parameters.AddWithValue("@AccountNo", txtAccountNo.Text);
        cmd.Parameters.AddWithValue("@LoanCategory", ddlCategory.SelectedValue);
        cmd.Parameters.AddWithValue("@LoanType", ddlLoanType.SelectedValue);
        cmd.Parameters.AddWithValue("@IssueDate", txtDate.Text);
        cmd.Parameters.AddWithValue("@Amount", txtAmount.Text);
        cmd.Parameters.AddWithValue("@CurrentAddress", txtAddress.Text);
        cmd.Parameters.AddWithValue("@LoanRemarks", txtRemarks.Text);

        con.Open();               
        cmd.ExecuteNonQuery();    
        con.Close();

        lblMsg.Text = "Application submitted successfully!";
        lblMsg.ForeColor = System.Drawing.Color.Green;

        txtAccountNo.Text = "";
        txtName.Text = "";
        ddlCategory.SelectedIndex = 0;
        ddlLoanType.SelectedIndex = 0;
        txtDate.Text = "";
        txtAmount.Text = "";
        txtAddress.Text = "";
        txtRemarks.Text = "";
    }
}