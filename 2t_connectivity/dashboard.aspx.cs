using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

namespace _2t_connectivity
{
    public partial class dashboard : System.Web.UI.Page
    {
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd;
        string nm;
        string s = "Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=\"E:\\WEB PROGRAMMING WITH ASP.NET (PARVEZ SIR)\\2t_connectivity\\2t_connectivity\\App_Data\\emp_info_db.mdf\";Integrated Security=True";

        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["admin"] != null)
            {
                getcon();
                da = new SqlDataAdapter("select * from emp_tbl where Email='" + Session["admin"] + "'", con);
                ds = new DataSet();
                da.Fill(ds);
                if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
                {
                    nm = ds.Tables[0].Rows[0]["Name"].ToString();
                }
                else
                {
                    nm = Session["admin"].ToString();
                }
                Label1.Text = "Welcome " + nm;
            }
            else
            {
                Response.Redirect("login.aspx");
            }
        }

        protected void btnlogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("login.aspx");
        }
    }
}
