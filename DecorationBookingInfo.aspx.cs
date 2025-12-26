using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Drawing.Printing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CateringApp
{
    public partial class DecorationBookingInfo : System.Web.UI.Page
    {
        int decorationId = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["id"] != null)
                int.TryParse(Request.QueryString["id"], out decorationId);

            if (!IsPostBack)
            {
                //BindOccasions();
                LoadOccasions();

                //LoadDecorationDetails();
            }
        }
        
        private void LoadOccasions()
        {
            string conStr = "Server=MERGIN\\SQLEXPRESS01; Database=catering; User Id=sa; Password=Admin;";

            using (SqlConnection con = new SqlConnection(conStr))
            {
                SqlDataAdapter da = new SqlDataAdapter(
                    "select event_id,event_name from Occasion", con);

                DataTable dt = new DataTable();
                da.Fill(dt);

                DDL_Occasion.DataSource = dt;
                DDL_Occasion.DataTextField = "event_name";
                DDL_Occasion.DataValueField = "event_id";
                DDL_Occasion.DataBind();
                
                DDL_Occasion.Items.Insert(0, new System.Web.UI.WebControls.ListItem("-- Select Occasion --", "0"));
            }
        }




        //private void LoadDecorationDetails()
        //{
        //    if (Request.QueryString["DecoId"] == null)
        //        return;

        //    int decoId = Convert.ToInt32(Request.QueryString["DecoId"]);

        //    string conStr = "Server=MERGIN\\SQLEXPRESS01; Database=catering; User Id=sa; Password=Admin;";
        //    using (SqlConnection con = new SqlConnection(conStr))
        //    {
        //        SqlCommand cmd = new SqlCommand(
        //            "select cost,decoration_name from Decoration where decoration_id= @Id", con);

        //        cmd.Parameters.AddWithValue("@Id", decoId);

        //        con.Open();
        //        SqlDataReader dr = cmd.ExecuteReader();

        //        if (dr.Read())
        //        {
        //            LblDecoration.Text = dr["DecorationName"].ToString();
        //            TxtCost.Text = dr["Cost"].ToString();     // <<-- COST FETCHED HERE
        //        }

        //        con.Close();
        //    }
        //}

       
        protected void BtnSubmit_Click(object sender, EventArgs e)
        {
            string name = TxtName.Text;
            string mobile = TxtMobile.Text;
            string email = TxtEmail.Text;
            string location = TxtLocation.Text;
            string eventDate = TxtEventDate.Text;
            string eventTime = DDL_EventTime.SelectedItem.Text;
            string occasionId = DDL_Occasion.SelectedValue;
            //string decorationName = LblDecoration.Text;

            string conStr = "Server=MERGIN\\SQLEXPRESS01; Database=catering; User Id=sa; Password=Admin;";

            using (SqlConnection con = new SqlConnection(conStr))
            {
                SqlCommand cmd = new SqlCommand(
                    @"insert into Decoration_Booking_Details(mobile_number,customer_name,email,location,event_date,event_time,event_id)
                      VALUES
                    ( @Mobile, @Name, @Email, @Location, @EventDate, @EventTime,@OccasionId)",
                    con);

                cmd.Parameters.AddWithValue("@Mobile", mobile);
                cmd.Parameters.AddWithValue("@Name", name);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Location", location);
                cmd.Parameters.AddWithValue("@EventDate", eventDate);
                cmd.Parameters.AddWithValue("@EventTime", eventTime);
                cmd.Parameters.AddWithValue("@OccasionId", occasionId);
                //cmd.Parameters.AddWithValue("@DecorationName", decorationName);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            Response.Redirect("Confirmation.aspx");
        }
    }
}


        
