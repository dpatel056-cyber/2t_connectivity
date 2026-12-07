using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace _2t_connectivity.users
{
    public partial class Add_Products : System.Web.UI.Page
    {
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd;
        string fnm, nm;

        string s = "Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=\"E:\\WEB PROGRAMMING WITH ASP.NET (PARVEZ SIR)\\2t_connectivity\\2t_connectivity\\App_Data\\emp_info_db.mdf\";Integrated Security=True";

        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }

        void imgupload()
        {
            fnm = "~/Product_Images/" + fimg.FileName;
            fimg.SaveAs(Server.MapPath(fnm));
        }

        void fillcombo()
        {
            getcon();
            da = new SqlDataAdapter("select * from Add_Company_tbl", con);
            ds = new DataSet();
            da.Fill(ds);
            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                drpcid.Items.Add(ds.Tables[0].Rows[i]["Comp_Name"].ToString());
            }
        }

        void clear()
        {
            
            pnm.Text = "";
            pmdl.Text = "";
            pdecs.Text = "";
            twgt.Text = "";
            pconfi.Text = "";
            txtprc.Text = "";
            drpcid.SelectedIndex = -1;
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            getcon();
            imgupload();
            da = new SqlDataAdapter("select * from Add_Company_tbl where Comp_Name='" + drpcid.SelectedItem + "'", con);
            ds=new DataSet();
            da.Fill(ds);

            int cid = Convert.ToInt32(ds.Tables[0].Rows[0][0]);
            ViewState["cid"] = cid;
            cmd = new SqlCommand("insert into Add_Products_tbl(Prod_Comp_id, Prod_Name, Prod_Model, Prod_Desc, Prod_Weight,Prod_Price, Prod_Config, Prod_Img) values('" + ViewState["cid"] + "','" + pnm.Text + "','" + pmdl.Text + "','" + pdecs.Text + "','" + twgt.Text + "','" + txtprc.Text + "','" + pconfi.Text + "','" + fnm + "')", con);
            cmd.ExecuteNonQuery();
            clear();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["admin"] != null)
            {
                getcon();
                da = new SqlDataAdapter("select * from emp_tbl where Email='" +Session["admin"] + "'",con);
                ds = new DataSet();
                da.Fill(ds);
                if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0) { nm = ds.Tables[0].Rows[0]["Name"].ToString(); } else { nm = "Administrator"; }
                Label1.Text = "Welcome " + nm;
                if (!IsPostBack)
                {
                    fillcombo();
                }
            }
            else
            {
                Response.Redirect("~/login.aspx");
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("admin_dashboard.aspx");
        }
    }
}