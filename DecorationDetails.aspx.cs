using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CateringApp
{
    public partial class DecorationDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadDetails();
        }
        private void LoadDetails()
        { 


            
            if (Request.QueryString["id"] != null)
            {
                int decorId = Convert.ToInt32(Request.QueryString["id"]);
             string conStr = "Server=MERGIN\\SQLEXPRESS01; Database=catering; User Id=sa; Password=Admin;";


                using (SqlConnection con = new SqlConnection(conStr))
                {
                    con.Open();
                    string query = "select decoration_name,cost,decoration_id,imageurl from Decoration where decoration_id=@id";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@id", decorId);
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        LblName.Text = dr["decoration_name"].ToString();
                        LblCost.Text = dr["cost"].ToString();
                        ImgDecoration.ImageUrl = dr["imageurl"].ToString();
                    }
                }
            }
        }
    }
}