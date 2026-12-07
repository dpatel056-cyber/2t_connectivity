
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace _2t_connectivity.users
{
    public partial class oders : System.Web.UI.Page
    {
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd; 
        string paymentmethod, paymentstatus, orderstatus="pending";
        decimal grandtotal;
        string nm;
        int uid;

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
                da = new SqlDataAdapter("select * from emp_tbl where Email='" + Session["admin"].ToString() + "'", con);
                ds = new DataSet();
                da.Fill(ds);

                nm = ds.Tables[0].Rows[0]["Name"].ToString();
                uid = Convert.ToInt32(ds.Tables[0].Rows[0][0]);
                Label4.Text = "Welcome " + nm;
                lblCustomerName.Text = nm;
                lblEmail.Text = ds.Tables[0].Rows[0]["Email"].ToString();
                lblMobile.Text = ds.Tables[0].Rows[0]["Mobile"].ToString();
                lblOrderDate.Text = DateTime.Now.ToString("dd-MM-yyyy");
                LoadCart();
            }
            else
            {
                Response.Redirect("~/login.aspx");
            }
        }

        void LoadCart()
        {
            getcon();

            string userEmail =Session["admin"].ToString();
            da = new SqlDataAdapter("select * from emp_tbl where Email='" + userEmail + "'", con);
            ds = new DataSet();
            da.Fill(ds);

            da = new SqlDataAdapter("select p.Prod_Name,p.Prod_Price,c.Quantity,(p.Prod_Price * c.Quantity) as Total from Add_Products_tbl p INNER JOIN Cart_tbl c ON p.Prod_Id = c.Cart_Prod_Id where c.Cart_User_Id='"+uid+"'", con);
            ds = new DataSet();
            da.Fill(ds);

            GridView1.DataSource = ds;
            GridView1.DataBind();

            decimal subtotal = 0;

            foreach(DataRow row in ds.Tables[0].Rows)
            {
                subtotal += Convert.ToDecimal(row["Total"]);
            }
            lblSubTotal.Text = subtotal.ToString("0.00");

            decimal delivery = 50;
            lblDeliveryCharge.Text = delivery.ToString("0.00");

            grandtotal = subtotal + delivery;

            lblGrandTotal.Text = grandtotal.ToString("0.00");


        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            getcon();
            paymentstatus = "pending";
            string userEmail = Session["admin"].ToString();
            cmd = new SqlCommand("insert into Order_tbl(Order_User_Id,Order_Payment_Status,Order_Payment_Method,Order_Payment_Amount,Order_Date) values('" + uid + "','" + paymentstatus + "','" + RadioButtonList1.SelectedValue + "','" + grandtotal + "',GetDate())", con);
            cmd.ExecuteNonQuery();
        }
    }
}