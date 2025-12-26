using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CateringApp
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadServiceNames();
            }
        }
        private void LoadServiceNames()
        {
            string conStr = "Server=MERGIN\\SQLEXPRESS01; Database=catering; User Id=sa; Password=Admin;";


            using (SqlConnection con = new SqlConnection(conStr))
            {
                SqlDataAdapter da = new SqlDataAdapter(
                "select event_name from Occasion", con);


                DataTable dt = new DataTable();
                da.Fill(dt);


                if (dt.Rows.Count > 0)
                    lblService1.Text = dt.Rows[0]["event_name"].ToString();


                if (dt.Rows.Count > 1)
                    lblService2.Text = dt.Rows[1]["event_name"].ToString();
            }
        }
    }
}