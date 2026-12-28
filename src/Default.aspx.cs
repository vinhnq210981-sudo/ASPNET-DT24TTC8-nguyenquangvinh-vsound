using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            string maCD = Request.QueryString["MaCD"];
            NapDanhSach(maCD);
        }
    }

    private void NapDanhSach(string maCD)
    {
        string strConn = ConfigurationManager.ConnectionStrings["strVSound"].ConnectionString;
        using (SqlConnection conn = new SqlConnection(strConn))
        {
            string sql = @"SELECT b.MaBH, b.TenBH, c.TenCS, d.TenCD, b.HinhAnh, b.LuotNghe
                           FROM tblBaiHat b
                           INNER JOIN tblCaSi c ON b.MaCS = c.MaCS
                           INNER JOIN tblChuDe d ON b.MaCD = d.MaCD ";
            if (!string.IsNullOrEmpty(maCD))
            {
                sql += " WHERE b.MaCD = @MaCD ";
            }
            sql += " ORDER BY b.MaBH DESC";

            SqlDataAdapter da = new SqlDataAdapter(sql, conn);
            if (!string.IsNullOrEmpty(maCD))
            {
                da.SelectCommand.Parameters.AddWithValue("@MaCD", maCD);
            }

            DataTable dt = new DataTable();
            da.Fill(dt);
            rptBaiHat.DataSource = dt;
            rptBaiHat.DataBind();

            if (!string.IsNullOrEmpty(maCD) && dt.Rows.Count > 0)
            {
                lblTieuDe.Text = "Chủ đề: " + dt.Rows[0]["TenCD"].ToString();
            }
            else
            {
                lblTieuDe.Text = "Bài hát mới nhất";
            }
        }
    }
}
