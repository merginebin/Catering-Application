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
    public partial class Food : System.Web.UI.Page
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
                "select food from Food_Category;", con);


                DataTable dt = new DataTable();
                da.Fill(dt);


                if (dt.Rows.Count > 0)
                    lblService1.Text = dt.Rows[0]["food"].ToString();


                if (dt.Rows.Count > 1)
                    lblService2.Text = dt.Rows[1]["food"].ToString();
            }
        }
        protected void BtnVeg_Click(object sender, EventArgs e)
        {
            Response.Redirect("Veg.aspx?cat=1");
        }

        protected void BtnNonVeg_Click(object sender, EventArgs e)
        {
            Response.Redirect("NonVeg.aspx?cat=2");
        }
    }
}