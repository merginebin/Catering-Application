using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CateringApp
{
    public partial class FoodBooking : System.Web.UI.Page
    {
        string constr = "Server = MERGIN\\SQLEXPRESS01; Database=catering; User Id = sa; Password=Admin;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadFoodNames();
        }

        void LoadFoodNames()
        {
            string ids = Request.QueryString["items"];

            using (SqlConnection con = new SqlConnection(constr))
            {
                SqlCommand cmd = new SqlCommand("select id, food from Food_Items where id IN (" + ids + ")", con);
                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                LblItems.Text = "<b>Selected Items:</b><br/>";

                while (dr.Read())
                    LblItems.Text += dr["id"].ToString() + "<br/>";

                con.Close();
            }
        }

        protected void BtnSubmit_Click(object sender, EventArgs e)
        {
            string ids = Request.QueryString["items"];

            using (SqlConnection con = new SqlConnection(constr))
            {
                SqlCommand cmd = new SqlCommand(@"
               insert  into Food_Booking (customer_name,mobile_number ,email,location,event_date,event_time,number_of_guest,food_items) values (@Name,@Mobile,@Email,@Location,@Date,@Time,@Guests,@Items)", con);

                cmd.Parameters.AddWithValue("@Name", TxtName.Text);
                cmd.Parameters.AddWithValue("@Mobile", TxtMobile.Text);
                cmd.Parameters.AddWithValue("@Email", TxtEmail.Text);
                cmd.Parameters.AddWithValue("@Location", TxtLocation.Text);
                cmd.Parameters.AddWithValue("@Date", TxtDate.Text);
                cmd.Parameters.AddWithValue("@Time", DDLTime.SelectedValue);
                cmd.Parameters.AddWithValue("@Guests", TxtGuests.Text);
                cmd.Parameters.AddWithValue("@Items", ids);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            Response.Redirect("Confirmation.aspx");
        }
    }
}