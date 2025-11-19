using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class src_payment : System.Web.UI.Page
{
    protected void Application_Start(object sender, EventArgs e)
    {
        // Register jQuery
        ScriptManager.ScriptResourceMapping.AddDefinition("jquery",
        new ScriptResourceDefinition
        {
            Path = "https://ajax.aspnetcdn.com/ajax/jQuery/jquery-3.6.0.min.js",
            DebugPath = "https://ajax.aspnetcdn.com/ajax/jQuery/jquery-3.6.0.js",
            CdnPath = "https://ajax.aspnetcdn.com/ajax/jQuery/jquery-3.6.0.min.js",
            CdnDebugPath = "https://ajax.aspnetcdn.com/ajax/jQuery/jquery-3.6.0.js",
            CdnSupportsSecureConnection = true
        });

    }

}