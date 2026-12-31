using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public partial class TimKiem : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            string q = Request.QueryString["q"];
            string maCD = Request.QueryString["MaCD"];

            if (!string.IsNullOrEmpty(q))
            {
                txtTuKhoa.Text = q.Trim();
            }
            if (!string.IsNullOrEmpty(maCD) && ddlChuDe.Items.FindByValue(maCD) != null)
            {
                ddlChuDe.SelectedValue = maCD;
            }

            ThucHienTimKiem();
        }
    }

    protected void btnTim_Click(object sender, EventArgs e)
    {
        ThucHienTimKiem();
    }

    private void ThucHienTimKiem()
    {
        string tuKhoa = txtTuKhoa.Text.Trim();
        string maCD = ddlChuDe.SelectedValue;

        string strConn = ConfigurationManager.ConnectionStrings["strVSound"].ConnectionString;
        using (SqlConnection conn = new SqlConnection(strConn))
        {
            string sql = @"SELECT b.MaBH, b.TenBH, c.TenCS, d.TenCD, b.HinhAnh, b.LuotNghe
                           FROM tblBaiHat b
                           INNER JOIN tblCaSi c ON b.MaCS = c.MaCS
                           INNER JOIN tblChuDe d ON b.MaCD = d.MaCD
                           WHERE 1=1 ";

            if (!string.IsNullOrEmpty(tuKhoa))
            {
                sql += " AND (b.TenBH LIKE @TuKhoa OR c.TenCS LIKE @TuKhoa) ";
            }
            if (!string.IsNullOrEmpty(maCD))
            {
                sql += " AND b.MaCD = @MaCD ";
            }
            sql += " ORDER BY b.LuotNghe DESC, b.MaBH DESC";

            SqlDataAdapter da = new SqlDataAdapter(sql, conn);
            if (!string.IsNullOrEmpty(tuKhoa))
            {
                da.SelectCommand.Parameters.AddWithValue("@TuKhoa", "%" + tuKhoa + "%");
            }
            if (!string.IsNullOrEmpty(maCD))
            {
                da.SelectCommand.Parameters.AddWithValue("@MaCD", maCD);
            }

            DataTable dt = new DataTable();
            da.Fill(dt);

            if (dt.Rows.Count > 0)
            {
                rptKetQua.DataSource = dt;
                rptKetQua.DataBind();
                pnlKetQua.Visible = true;
                pnlTrong.Visible = false;
                lblKetQua.Text = string.Format("Tìm thấy <b>{0}</b> bài hát phù hợp.", dt.Rows.Count);
            }
            else
            {
                rptKetQua.DataSource = null;
                rptKetQua.DataBind();
                pnlKetQua.Visible = false;
                pnlTrong.Visible = true;
                lblKetQua.Text = "Tìm thấy <b>0</b> bài hát phù hợp.";
            }
        }
    }
}
