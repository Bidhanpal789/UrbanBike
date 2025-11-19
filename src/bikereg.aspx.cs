using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class src_bikereg : System.Web.UI.Page
{
    SqlConnection conn = new SqlConnection("Data Source=AKASHPATHAK\\SQLEXPRESS;Initial Catalog=UrbanBikeDB;Integrated Security=True;Encrypt=False;TrustServerCertificate=True;");
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        SqlCommand cmd = new SqlCommand("insert into bikeregister (bikemodel, byketype, hourlyrate, dailyrate, description, licensenumber, licenseexp, licenseimage, bikeimage, location ) values (@model, @type, @hrate, @drate, @description, @lnumber, @lexp, @limage, @bimage, @location)", conn);
        cmd.Parameters.AddWithValue("@model", txtBikeModel.Text);
        cmd.Parameters.AddWithValue("@type", ddlBikeType.Text);
        cmd.Parameters.AddWithValue("@hrate", txtHourlyRate.Text);
        cmd.Parameters.AddWithValue("@drate", txtDailyRate.Text);
        cmd.Parameters.AddWithValue("@description", txtBikeDescription.Text);
        cmd.Parameters.AddWithValue("@lnumber", txtLicenseNumber.Text);
        cmd.Parameters.AddWithValue("@lexp",txtLicenseExpiry.Text);
        cmd.Parameters.AddWithValue("@location", txtSpecificLocation.Text);




        byte[] imagedata = null;
        byte[] imagedatalicense = null;
        // Bike Image
        if (fuBikeImage.HasFile)
        {
            using (System.IO.BinaryReader br = new System.IO.BinaryReader(fuBikeImage.PostedFile.InputStream))
            {
                imagedata = br.ReadBytes(fuBikeImage.PostedFile.ContentLength);
            }
            cmd.Parameters.Add("@bimage", SqlDbType.VarBinary).Value = imagedata;
        }
        else
        {
            cmd.Parameters.Add("@bimage", SqlDbType.VarBinary).Value = DBNull.Value;
        }

        // License Image (Fix Applied)
        if (fuDrivingLicense.HasFile)
        {
            using (System.IO.BinaryReader br = new System.IO.BinaryReader(fuDrivingLicense.PostedFile.InputStream))
            {
                imagedatalicense = br.ReadBytes(fuDrivingLicense.PostedFile.ContentLength);
            }
            cmd.Parameters.Add("@limage", SqlDbType.VarBinary).Value = imagedatalicense;
        }
        else
        {
            cmd.Parameters.Add("@limage", SqlDbType.VarBinary).Value = DBNull.Value;
        }


        conn.Open();
        cmd.ExecuteNonQuery();
        conn.Close();
        lblError.ForeColor = System.Drawing.Color.Green;
        lblError.Text = "Data inserted successfully.";
    }
}