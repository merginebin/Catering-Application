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
    public partial class Decoration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDecorationItems();
            }
        }
        private void LoadDecorationItems()
        {
            string conStr = "Server=MERGIN\\SQLEXPRESS01; Database=catering; User Id=sa; Password=Admin;";


            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();

                string query = "select decoration_name,cost,decoration_id from Decoration";
                SqlCommand cmd = new SqlCommand(query, con);
                SqlDataReader dr = cmd.ExecuteReader();

                while (dr.Read())
                {
                    int id = Convert.ToInt32(dr["decoration_id"]);
                    string name = dr["decoration_name"].ToString();
                    string cost = dr["cost"].ToString();

                    if (id == 1)
                    {
                        LblName1.Text = name;
                        LblCost1.Text = cost;
                    }
                    else if (id == 2)
                    {
                        LblName2.Text = name;
                        LblCost2.Text = cost;
                    }
                    else if (id == 3)
                    {
                        LblName3.Text = name;
                        LblCost3.Text = cost;
                    }
                    else if (id == 4)
                    {
                        LblName4.Text = name;
                        LblCost4.Text = cost;
                    }
                }
            }
        }
    }
}