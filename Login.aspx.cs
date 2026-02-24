using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void ulogin_Click(object sender, EventArgs e)
    {
        if (!string.IsNullOrEmpty(email.Text) && !string.IsNullOrEmpty(password.Text))
        {
            string constr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\Asp.net\PJT\LoanWebsite\App_Data\LoanDatabase.mdf;Integrated Security=True";

            SqlConnection con = new SqlConnection(constr);

            // ✅ SELECT QUERY
            string query = "SELECT COUNT(*) FROM Users WHERE UserEmail=@UserEmail AND Password=@Password";
            SqlCommand cmd = new SqlCommand(query, con);

            cmd.Parameters.AddWithValue("@UserEmail", email.Text);
            cmd.Parameters.AddWithValue("@Password", password.Text);

            con.Open();
            int count = (int)cmd.ExecuteScalar();
            con.Close();

            if (count == 1)
            {
                // store session
                Session["email"] = email.Text;

                Response.Redirect("Homepage.aspx");
            }
            else
            {
                Response.Write("<script>alert('Invalid Email or Password');</script>");
            }
        }
        else
        {
            Response.Write("<script>alert('Please enter Email and Password');</script>");
        }
    }
}