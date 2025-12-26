using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Drawing.Printing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CateringApp
{
    public partial class Veg : System.Web.UI.Page
    {
        string constr = "Server = MERGIN\\SQLEXPRESS01; Database=catering; User Id = sa; Password=Admin;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadFoods();
        }

        void LoadFoods()
        {
            int cat = Convert.ToInt32(Request.QueryString["cat"]);

            using (SqlConnection con = new SqlConnection(constr))
            {
                SqlDataAdapter da = new SqlDataAdapter(
                    "select id, food from Food_Items where food_category_id=" + cat, con);

                DataTable dt = new DataTable();
                da.Fill(dt);

                RptFoods.DataSource = dt;
                RptFoods.DataBind();
            }
        }

        protected void BtnBook_Click(object sender, EventArgs e)
        {
            string ids = "";

            foreach (RepeaterItem item in RptFoods.Items)
            {
                CheckBox chk = (CheckBox)item.FindControl("ChkFood");
                HiddenField hf = (HiddenField)item.FindControl("HF_Id");

                if (chk.Checked)
                    ids += hf.Value + ",";
            }

            ids = ids.TrimEnd(',');

            Response.Redirect("FoodBooking.aspx?items=" + ids);
        }
    }

}

