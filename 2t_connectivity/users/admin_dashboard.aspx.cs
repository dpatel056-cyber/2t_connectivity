using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace _2t_connectivity.users
{
    public partial class admin_dashboard : System.Web.UI.Page
    {
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd;
        string s = "Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=\"E:\\WEB PROGRAMMING WITH ASP.NET (PARVEZ SIR)\\2t_connectivity\\2t_connectivity\\App_Data\\emp_info_db.mdf\";Integrated Security=True";
        string nm;

        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["admin"] != null)
            {
                if (!IsPostBack)
                {
                    getcon();
                    da = new SqlDataAdapter("select * from emp_tbl where Email='" + Session["admin"].ToString() + "'", con);
                    ds = new DataSet();
                    da.Fill(ds);
                    if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
                    {
                        nm = ds.Tables[0].Rows[0]["Name"].ToString();
                    }
                    else
                    {
                        nm = "Administrator";
                    }
                    lblWelcomeAdmin.Text = nm;

                    totalcompanies();
                    totalproducts();
                    totalusers();
                    totalrevenue();
                    totalorders();
                    pendingorders();
                    completedorders();
                    cancelorders();
                    LoadRecentOrders();
                }
            }
            else
            {
                Response.Redirect("~/login.aspx");
            }
        }

        void totalcompanies()
        {
            getcon();
            cmd = new SqlCommand("select count(*) from Add_Company_tbl", con);
            int i = Convert.ToInt16(cmd.ExecuteScalar());
            lblTotalCompanies.Text = i.ToString();
        }

        void totalproducts()
        {
            getcon();
            cmd = new SqlCommand("select count(*) from Add_Products_tbl", con);
            int i = Convert.ToInt16(cmd.ExecuteScalar());
            lblTotalProducts.Text = i.ToString();
        }

        void totalusers()
        {
            getcon();
            cmd = new SqlCommand("select count(*) from emp_tbl", con);
            int i = Convert.ToInt16(cmd.ExecuteScalar());
            lblTotalUsers.Text = i.ToString();
        }

        void totalrevenue()
        {
            getcon();
            cmd = new SqlCommand("select isnull(sum(cast(Order_Payment_Amount as int)), 0) from Order_tbl", con);
            int i = Convert.ToInt32(cmd.ExecuteScalar());
            lblTotalRevenue.Text = i.ToString();
        }

        void totalorders()
        {
            getcon();
            cmd = new SqlCommand("select count(*) from Order_tbl", con);
            int i = Convert.ToInt16(cmd.ExecuteScalar());
            lblTotalOrders.Text = i.ToString();
        }

        void pendingorders()
        {
            getcon();
            cmd = new SqlCommand("select count(*) from Order_tbl where Order_Status='pending' or Order_Status is null", con);
            int i = Convert.ToInt16(cmd.ExecuteScalar());
            lblPendingOrders.Text = i.ToString();
        }

        void completedorders()
        {
            getcon();
            cmd = new SqlCommand("select count(*) from Order_tbl where Order_Status='completed' or Order_Status='delivered'", con);
            int i = Convert.ToInt16(cmd.ExecuteScalar());
            lblCompletedOrders.Text = i.ToString();
        }

        void cancelorders()
        {
            getcon();
            cmd = new SqlCommand("select count(*) from Order_tbl where Order_Status='cancel' or Order_Status='cancelled'", con);
            int i = Convert.ToInt16(cmd.ExecuteScalar());
            lblCancelledOrders.Text = i.ToString();
        }

        void LoadRecentOrders()
        {
            getcon();
            string q = "select top 6 o.Order_Id, e.Name as CustomerName, o.Order_Payment_Amount, o.Order_Payment_Status, o.Order_Status from Order_tbl o inner join emp_tbl e on o.Order_User_Id = e.Id order by o.Order_Id desc";
            da = new SqlDataAdapter(q, con);
            ds = new DataSet();
            da.Fill(ds);
            gvRecentOrders.DataSource = ds;
            gvRecentOrders.DataBind();
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/login.aspx");
        }
    }
}
