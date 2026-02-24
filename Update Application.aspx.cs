using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
public partial class Update_Application : System.Web.UI.Page
{
    string constr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\Asp.net\PJT\LoanWebsite\App_Data\LoanDatabase.mdf;Integrated Security=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["email"] == null)
        {
            // Not logged in, redirect to login page
            Response.Redirect("Login.aspx");
        }
    }

    // Get loan details by LoanNo
    protected void Button1_Click(object sender, EventArgs e)
    {
        int loanNo;
        if (!int.TryParse(TextBox1.Text, out loanNo))
        {
            lblMsg.Text = "Enter valid Loan No!";
            lblMsg.ForeColor = System.Drawing.Color.Red;
            return;
        }

        using (SqlConnection con = new SqlConnection(constr))
        {
            con.Open();

            // 1️⃣ FETCH LOAN DETAILS
            string query = "SELECT * FROM Loan WHERE LoanNo=@LoanNo";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@LoanNo", loanNo);

            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                txtAccountNo.Text = dr["AccountNo"].ToString();
                ddlCategory.SelectedValue = dr["LoanCategory"].ToString();
                ddlLoanType.SelectedValue = dr["LoanType"].ToString();
                txtDate.Text = dr["IssueDate"].ToString();
                txtAmount.Text = dr["Amount"].ToString();
                txtAddress.Text = dr["CurrentAddress"].ToString();
                txtRemarks.Text = dr["LoanRemarks"].ToString();
            }

            dr.Close();

            // 2️⃣ FETCH ACCOUNT HOLDER NAME
            string accQuery = "SELECT ActHolderName FROM Account WHERE SavingActNo=@AccNo";
            SqlCommand accCmd = new SqlCommand(accQuery, con);
            accCmd.Parameters.AddWithValue("@AccNo", txtAccountNo.Text);

            SqlDataReader dr2 = accCmd.ExecuteReader();
            if (dr2.Read())
            {
                txtName.Text = dr2["ActHolderName"].ToString();
            }
            dr2.Close();
        }
    }
    // Update loan details
    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        int loanNo;
        decimal accountNo, amount;

        // Validate LoanNo
        if (!int.TryParse(TextBox1.Text, out loanNo))
        {
            lblMsg.Text = "Enter a valid Loan No!";
            lblMsg.ForeColor = System.Drawing.Color.Red;
            return;
        }

        // Validate AccountNo
        if (!decimal.TryParse(txtAccountNo.Text, out accountNo))
        {
            lblMsg.Text = "Enter a valid Account No!";
            lblMsg.ForeColor = System.Drawing.Color.Red;
            return;
        }

        // Validate Amount
        if (!decimal.TryParse(txtAmount.Text, out amount))
        {
            lblMsg.Text = "Enter a valid Amount!";
            lblMsg.ForeColor = System.Drawing.Color.Red;
            return;
        }

        using (SqlConnection con = new SqlConnection(constr))
        {
            string query = @"UPDATE Loan SET
                                AccountNo = @AccountNo,
                                LoanCategory = @LoanCategory,
                                LoanType = @LoanType,
                                IssueDate = @IssueDate,
                                Amount = @Amount,
                                CurrentAddress = @CurrentAddress,
                                LoanRemarks = @LoanRemarks
                             WHERE LoanNo = @LoanNo";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@LoanNo", loanNo);
                cmd.Parameters.AddWithValue("@AccountNo", accountNo);
                cmd.Parameters.AddWithValue("@LoanCategory", ddlCategory.SelectedValue);
                cmd.Parameters.AddWithValue("@LoanType", ddlLoanType.SelectedValue);
                cmd.Parameters.AddWithValue("@IssueDate", txtDate.Text);
                cmd.Parameters.AddWithValue("@Amount", amount);
                cmd.Parameters.AddWithValue("@CurrentAddress", txtAddress.Text);
                cmd.Parameters.AddWithValue("@LoanRemarks", txtRemarks.Text);

                con.Open();
                int rows = cmd.ExecuteNonQuery();
                con.Close();

                if (rows > 0)
                {
                    lblMsg.Text = "Application updated successfully!";
                    lblMsg.ForeColor = System.Drawing.Color.Green;

                }
                else
                {
                    lblMsg.Text = "No record found with this Loan No!";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                }
            }
        }
    }
}
