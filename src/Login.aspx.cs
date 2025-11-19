using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class src_Login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
   protected void btnLogin_Click(object sender, EventArgs e)
    {
        if (txtEmail.Text == "admin@gmail.com" && txtPassword.Text == "Admin@123")
        {
            Response.Redirect("../src/Dash/Dashboard.aspx");
            Session.Clear();
        }
    }
    
}