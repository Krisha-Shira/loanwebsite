using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class View_All : System.Web.UI.Page
{
    string constr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\Asp.net\PJT\LoanWebsite\App_Data\LoanDatabase.mdf;Integrated Security=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadAllRecords();
        }
    }

    private void LoadAllRecords()
    {
        using (SqlConnection con = new SqlConnection(constr))
        {
            string query = @"
            SELECT 
                L.LoanNo,
                L.AccountNo,
                A.ActHolderName,
                A.Professional AS Profession,
                A.Email,
                A.ContactNo,
                L.LoanCategory,
                L.LoanType,
                L.IssueDate,
                L.Amount,
                L.CurrentAddress,
                L.LoanRemarks
            FROM Loan L
            INNER JOIN Account A
            ON A.SavingActNo = L.AccountNo";

            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);

            GridView1.DataSource = dt;
            GridView1.DataBind();

            lblTotal.Text = dt.Rows.Count.ToString();
        }
    }
}