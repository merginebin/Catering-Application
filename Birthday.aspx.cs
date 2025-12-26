using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CateringApp
{
    public partial class Birthday : System.Web.UI.Page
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
                "select servicename from Event_Service", con);


                DataTable dt = new DataTable();
                da.Fill(dt);


                if (dt.Rows.Count > 0)
                    lblService1.Text = dt.Rows[0]["servicename"].ToString();


                if (dt.Rows.Count > 1)
                    lblService2.Text = dt.Rows[1]["servicename"].ToString();

                if (dt.Rows.Count > 2)
                    lblService3.Text = dt.Rows[2]["servicename"].ToString();
            }
        }
    }
}