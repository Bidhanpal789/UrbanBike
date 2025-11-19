using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class src_Register : System.Web.UI.Page
{
    SqlConnection conn = new SqlConnection(@"Data Source=AKASHPATHAK\SQLEXPRESS;Initial Catalog=UrbanBikeDB;Integrated Security=True;");
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnRegister_Click(object sender, EventArgs e)
    {
        string qry = "INSERT INTO credentialTBL (user_email, user_firstname, user_lastname, user_mobile, user_pass) VALUES(@email, @fname, @lname, @mob, @pass)";
        if (txtPassword.Text == txtConfirmPassword.Text)
        {
            try
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(qry, conn);
                cmd.Parameters.AddWithValue("@email", txtEmail.Text);
                cmd.Parameters.AddWithValue("@fname", txtFirstName.Text);
                cmd.Parameters.AddWithValue("@lname", txtLastName.Text);
                cmd.Parameters.AddWithValue("@mob", txtPhone.Text);
                cmd.Parameters.AddWithValue("@pass", txtPassword.Text);
                cmd.ExecuteNonQuery();
                lblError.ForeColor = System.Drawing.Color.Green;
                lblError.Text = "Registered successfull.";
            }
            catch (Exception ex)
            {
                lblError.Text = ex.Message;

            }
            finally
            {
                
                conn.Close();
            }

        }
        else
        {
            lblError.Text = "Confirm Password Mismatch!!!";
        }

    }
}