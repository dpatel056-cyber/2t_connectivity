//using iTextSharp.text;
//using iTextSharp.text.pdf;
//using System.IO;
//using System.Web;

using CrystalDecisions.CrystalReports.Engine;
using CrystalDecisions.Shared;
using CrystalDecisions.Web;
using CrystalDecisions.Web.Design;
using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace _2t_connectivity.users
{


    public partial class Manage_Order : System.Web.UI.Page
    {
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd;
        string s = "Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=\"E:\\WEB PROGRAMMING WITH ASP.NET (PARVEZ SIR)\\2t_connectivity\\2t_connectivity\\App_Data\\emp_info_db.mdf\";Integrated Security=True";
        string nm;
        int uid;

        private CrystalDecisions.CrystalReports.Engine.ReportDocument cr = new ReportDocument();
        static string Crypath = "";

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
                        uid = Convert.ToInt32(ds.Tables[0].Rows[0][0]);
                    }
                    else
                    {
                        nm = "Administrator";
                        uid = 0;
                    }
                    fillorderadmingrid();
                }

            }
            else
            {
                Response.Redirect("~/login.aspx");
            }
        }

        void fillorderadmingrid()
        {
            getcon();

            string q = @"select o.Order_Id, o.Order_User_Id as Id, e.Name, c.Cart_Id, c.Cart_Prod_Id, p.Prod_Name,c.Quantity,
                 o.Order_Date, o.Order_Payment_Amount, o.Order_Payment_Method, o.Order_Payment_Status, o.Order_Status
                 from Order_tbl o
                 inner join emp_tbl e on o.Order_User_Id = e.Id
                 inner join Cart_tbl c on o.Order_User_Id = c.Cart_User_Id
                 inner join Add_Products_tbl p on c.Cart_Prod_Id = p.Prod_Id
                 order by o.Order_Date desc, o.Order_Id desc";

            da = new SqlDataAdapter(q, con);
            ds = new DataSet();
            da.Fill(ds);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            fillorderadmingrid();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            fillorderadmingrid();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int orderId = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);
            GridViewRow row = GridView1.Rows[e.RowIndex];
            DropDownList paymentStatus = (DropDownList)row.FindControl("ddlPaymentStatus");
            DropDownList orderStatus = (DropDownList)row.FindControl("ddlOrderStatus");

            getcon();
            cmd = new SqlCommand("update Order_tbl set Order_Payment_Status='" + paymentStatus.SelectedValue + "', Order_Status='" + orderStatus.SelectedValue + "' where Order_Id='" + orderId + "'", con);
            cmd.ExecuteNonQuery();

            GridView1.EditIndex = -1;
            fillorderadmingrid();
        }


        protected void btnGenerateReport_Click(object sender, EventArgs e)
        {
            //getcon();

            //string q = "select o.Order_Id, o.Order_User_Id as Id, e.Name, " +
            //           "c.Cart_Id, c.Cart_Prod_Id, p.Prod_Name, c.Quantity, " +
            //           "o.Order_Date, o.Order_Payment_Amount, " +
            //           "o.Order_Payment_Method, o.Order_Payment_Status, " +
            //           "o.Order_Status " +
            //           "from Order_tbl o " +
            //           "inner join emp_tbl e on o.Order_User_Id = e.Id " +
            //           "inner join Cart_tbl c on o.Order_User_Id = c.Cart_User_Id " +
            //           "inner join Add_Products_tbl p on c.Cart_Prod_Id = p.Prod_Id " +
            //           "order by o.Order_Date desc";

            //da = new SqlDataAdapter(q, con);
            //DataTable dt = new DataTable();
            //da.Fill(dt);

            ////create pdf document 
            //Document pdfdoc = new Document(PageSize.A4, 10f, 10f, 10f, 10f);
            //MemoryStream ms = new MemoryStream();
            //PdfWriter.GetInstance(pdfdoc, ms);
            //pdfdoc.Open();

            ////add title
            //pdfdoc.Add(new Paragraph("Manage Order Report"));
            //pdfdoc.Add(new Paragraph(""));

            ////create pdf table
            //PdfPTable pdfPTable = new PdfPTable(dt.Columns.Count);
            //pdfPTable.WidthPercentage = 100;

            ////add headers
            //foreach (DataColumn column in dt.Columns)
            //{
            //    pdfPTable.AddCell(new Phrase(column.ColumnName));
            //}

            ////add data rows
            //foreach (DataRow row in dt.Rows)
            //{
            //    foreach (object cell in row.ItemArray)
            //    {
            //        pdfPTable.AddCell(new Phrase(cell.ToString()));
            //    }
            //}
            //pdfdoc.Add(pdfPTable);
            //pdfdoc.Close();

            ////send pdf to browser
            //Response.ContentType = "application/pdf";
            //Response.AddHeader("Content-Disposition", "attachment; filename=ManageOrderReport.pdf");
            //Response.Cache.SetCacheability(HttpCacheability.NoCache);
            //Response.BinaryWrite(ms.ToArray());
            //Response.End();

            getcon();
            string q = @"select o.Order_Id,
                               isnull(e.Name, 'Customer #' + cast(o.Order_User_Id as varchar)) as Customer_Name,
                               isnull(p.Prod_Name, 'Product') as Prod_Name,
                               isnull(c.Quantity, 1) as Quantity,
                               isnull(o.Order_Payment_Amount, 0) as Amount,
                               isnull(o.Order_Payment_Method, 'COD') as Payment_Method,
                               isnull(o.Order_Status, 'Pending') as Order_Status,
                               convert(varchar, o.Order_Date, 105) as Order_Date
                        from Order_tbl o
                        left join emp_tbl e on o.Order_User_Id = e.Id
                        left join Cart_tbl c on o.Order_User_Id = c.Cart_User_Id
                        left join Add_Products_tbl p on c.Cart_Prod_Id = p.Prod_Id
                        order by o.Order_Date desc, o.Order_Id desc";

            da = new SqlDataAdapter(q, con);
            ds = new DataSet();
            da.Fill(ds);
            string s = Server.MapPath("~/data.xml");
            ds.WriteXmlSchema(s);

            //Now add crystalreportviewer to view the report.
            string path = Server.MapPath("~/CrystalReport1.rpt");
            cr.Load(path);
            cr.SetDataSource(ds.Tables[0]);
            cr.Refresh();
            CrystalReportViewer1.ReportSource = cr;
            cr.ExportToHttpResponse(ExportFormatType.PortableDocFormat, Response, true, "Manage_Orders_Report");
        }
    }
}

