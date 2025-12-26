using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Net.NetworkInformation;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CateringApp
{
    public partial class BookingHistory : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        string constr = "Server = MERGIN\\SQLEXPRESS01; Database=catering; User Id = sa; Password=Admin;";
        protected void BtnSearch_Click(object sender, EventArgs e)
        {
            string mobile = TxtMobile.Text.Trim();
            if (mobile == "") return;

            DataTable dt = new DataTable();
            dt.Columns.Add("Service Type");
            dt.Columns.Add("Details");
            dt.Columns.Add("Event Date");
            dt.Columns.Add("Event Time");
            dt.Columns.Add("Extra");

            using (SqlConnection con = new SqlConnection(constr))
            {
                con.Open();

                /* =======================
                   FOOD BOOKING DETAILS
                   ======================= */
                SqlCommand foodCmd = new SqlCommand(@"
                    SELECT event_date, event_time, number_of_guest, food_items
                    FROM Food_Booking
                    WHERE mobile_number = @mobile", con);

                foodCmd.Parameters.AddWithValue("@mobile", mobile);

                SqlDataReader fr = foodCmd.ExecuteReader();
                while (fr.Read())
                {
                    dt.Rows.Add(
                        "Food",
                        "Food Item IDs: " + fr["food_items"].ToString(),
                        Convert.ToDateTime(fr["event_date"]).ToString("dd-MMM-yyyy"),
                        fr["event_time"].ToString(),
                        "Guests: " + fr["number_of_guest"].ToString()
                    );
                }
                fr.Close();

                /* =======================
                   DECORATION BOOKING
                   ======================= */
                SqlCommand decoCmd = new SqlCommand(@"
                    SELECT d.event_date, d.event_time, o.occasion_name
                    FROM Decoration_Booking_Details d
                    LEFT JOIN  Occasion o ON d.event_id = o.event_id
                    WHERE d.mobile_number = @mobile", con);

                decoCmd.Parameters.AddWithValue("@mobile", mobile);

                //SqlDataReader dr = decoCmd.ExecuteReader();
                //while (dr.Read())
                //{
                //    dt.Rows.Add(
                //        "Decoration",
                //        dr["occasion_name"] != DBNull.Value ? dr["occasion_name"].ToString() : "Decoration",
                //        Convert.ToDateTime(dr["event_date"]).ToString("dd-MMM-yyyy"),
                //        dr["event_time"].ToString(),
                //        "—"
                //    );
                //}
                //dr.Close();
            }

            if (dt.Rows.Count > 0)
            {
                PnlResult.Visible = true;
                GVHistory.DataSource = dt;
                GVHistory.DataBind();
            }
            else
            {
                PnlResult.Visible = false;
            }
        }
    }
}
