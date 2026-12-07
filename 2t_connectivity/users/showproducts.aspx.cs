using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace _2t_connectivity.users
{
    public partial class showproducts : System.Web.UI.Page
    {
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd;
        string nm;
        int uid;
        string s = "Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=\"E:\\WEB PROGRAMMING WITH ASP.NET (PARVEZ SIR)\\2t_connectivity\\2t_connectivity\\App_Data\\emp_info_db.mdf\";Integrated Security=True";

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
                    uid = Convert.ToInt32(ds.Tables[0].Rows[0]["Id"]);
                }
                else
                {
                    nm = "User";
                    uid = 0;
                }
                Label3.Text = "Welcome " + nm;
                filldatalist();
            }
            else
            {
                Response.Redirect("~/login.aspx");
            }
        }

        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }

        void filldatalist()
        {
            getcon();
            if (Request.QueryString["cid"] != null)
            {
                da = new SqlDataAdapter("select * from Add_Products_tbl where Prod_Comp_id='" + Request.QueryString["cid"] + "'", con);
            }
            else
            {
                da = new SqlDataAdapter("select * from Add_Products_tbl", con);
            }
            ds = new DataSet();
            da.Fill(ds);
            DataList1.DataSource = ds;
            DataList1.DataBind();
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            if (Request.QueryString["cid"] != null)
            {
                Response.Redirect("showcompany.aspx");
            }
            else
            {
                Response.Redirect("~/dashboard.aspx");
            }
        }

        protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
        {
            if (e.CommandName == "cmd_vdlt")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                ViewState["pid"] = id;
                Response.Redirect("~/users/viewDetails.aspx?pid=" + ViewState["pid"]);
            }
            else
            {
                int prid = Convert.ToInt32(e.CommandArgument);
                ViewState["prid"] = prid;
                getcon();
                int quantity = 1;
                cmd = new SqlCommand("insert into Cart_tbl(Cart_User_Id, Cart_Prod_Id, Quantity, AddedDate) values('" + uid + "', '" + prid + "', '" + quantity + "', GetDate())", con);
                cmd.ExecuteNonQuery();
            }
        }
    }
}
