using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class src_ownerdashboard : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Register jQuery
        ScriptManager.ScriptResourceMapping.AddDefinition("jquery",
            new ScriptResourceDefinition
            {
                Path = "https://code.jquery.com/jquery-3.6.0.min.js",
                DebugPath = "https://code.jquery.com/jquery-3.6.0.js",
                CdnPath = "https://code.jquery.com/jquery-3.6.0.min.js",
                CdnDebugPath = "https://code.jquery.com/jquery-3.6.0.js",
                CdnSupportsSecureConnection = true,
                LoadSuccessExpression = "window.jQuery"
            });


    }
    //.
    //protected void btnRegister_Click(object sender, EventArgs e)
    //{
    //    string qry = "INDERT INTO bikeregisterTBL (bikemodel, biketype, hourlyrate, dailyrate, description, drivlicenumb, licenseexpdate, drivinglicenseimaag, bikeimag, location, locationoptio, status) VALUES(@bmodel, @btype, @hrrate, @descp, @drivlnb, @liexp, @drivimag, @bimag, @loc, @locopt, @st)";
    //    if (txtDrivingLicenseNumber.Text == txtDrivingLicenseUpload.Text)
    //    {
    //        try
    //        {
    //            Conn.Open();
    //            SqlCommand cmd = new SqlCommand(qry, conn);
    //            cmd.Parameters.AddWithValue("@bmodel", txtBikeModel.Text);
    //            cmd.Parameters.AddWithValue("@btype", txtbiketype.Text);
    //            cmd.Parameters.AddWithValue("@hrrate", txtHourlyRate.Text);
    //            cmd.Parameters.AddWithValue("@descp", txtDescription.Text);
    //            cmd.Parameters.AddWithValue("@drivlnb", txtdrivinglicensenumber.Text);
    //            cmd.Parameters.AddWithValue("@liexp", txtlicenseexp.Text);
    //            cmd.Parameters.AddWithValue("@drivimag", txtdrivingimage.Text);
    //            cmd.Parameters.AddWithValue("@bimag", txtbikeimage.Text);
    //            cmd.Parameters.AddWithValue("@loc", txtlocation.Text);
    //            cmd.Parameters.AddWithValue("@locopt", txtlicenseopt.Text);
    //            cmd.Parameters.AddWithValue("@st", txtstatus.Text);










    //        }
    //        catch (Exception ex)
    //        {
    //            lblError.Text = ex.Message;

    //        }
    //        finally
    //        {

    //            SqlConnection.Close();
    //        }


    //    }
    
    





}