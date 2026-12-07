using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace _2t_connectivity.users
{
    public partial class addtocart : System.Web.UI.Page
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
                if (!IsPostBack)
                {
                    getcon();
                    da = new SqlDataAdapter("select * from emp_tbl where Email='" + Session["admin"] + "'", con);
                    ds = new DataSet();
                    da.Fill(ds);
                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        nm = ds.Tables[0].Rows[0]["Name"].ToString();
                        uid = Convert.ToInt32(ds.Tables[0].Rows[0]["Id"]);
                        Label1.Text = "Welcome " + nm;
                        ViewState["uid"] = uid;
                    }
                    fillGridCart();
                }
                else
                {
                    if (ViewState["uid"] != null)
                    {
                        uid = Convert.ToInt32(ViewState["uid"]);
                    }
                }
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

        void fillGridCart()
        {
            getcon();
            da = new SqlDataAdapter("select c.Cart_Id , p.Prod_Id , p.Prod_Name , p.Prod_Price , p.Prod_Img ,c.Quantity from Add_Products_tbl p INNER JOIN Cart_tbl c ON p.Prod_Id = c. Cart_Prod_Id where Cart_User_Id='" + uid + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            GridView1.DataSource = ds;
            GridView1.DataBind();

            decimal total = 0;
            foreach (DataRow row in ds.Tables[0].Rows) {
                decimal price = Convert.ToDecimal(row["Prod_Price"]);
                int quantity = Convert.ToInt32(row["Quantity"]);
                total += price * quantity;
            }
            Label5.Text = total.ToString();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            fillGridCart();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            fillGridCart();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int prdid = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value.ToString());
            GridViewRow row = (GridViewRow)GridView1.Rows[e.RowIndex];
            DropDownList ddlqty = (DropDownList)row.FindControl("DropDownList1");
            int qty = int.Parse(ddlqty.SelectedValue);
            getcon();
            cmd = new SqlCommand("update Cart_tbl set Quantity='" + qty + "' where Cart_Prod_Id='" + prdid + "' and Cart_User_Id='" + uid + "'", con);
            cmd.ExecuteNonQuery();
            GridView1.EditIndex = -1;
            fillGridCart();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("orders.aspx");
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "rmv")
            {
                getcon();
                cmd = new SqlCommand("delete from Cart_tbl where Cart_Id='" + e.CommandArgument + "' and Cart_User_Id='" + uid + "'", con);
                cmd.ExecuteNonQuery();
                fillGridCart();
            }
        }

      
    }
}