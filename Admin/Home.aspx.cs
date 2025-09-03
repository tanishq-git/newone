using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using TripleITConnection;
using TripleITTransaction;


public partial class Admin_Default : System.Web.UI.Page
{
    clsfunction objfun = new clsfunction();
    clsDashboard objdash = new clsDashboard();
    clsConnection objcon = new clsConnection();
    protected void Page_Load(object sender, EventArgs e)
    {
       
            if (!IsPostBack)
            {
            lbtotapurchasing.Text = objdash.totapurchasing();
            lbTotalDeposite.Text = objdash.CompanyTurnOver();
            lbTotalWithdrawal.Text = objdash.Totalwithdraw();
            lbpendingwithdraw.Text = objdash.Totalwithdraw();
            lbCompanyNetBalance.Text = (Convert.ToDecimal(lbTotalDeposite.Text) - Convert.ToDecimal(lbTotalWithdrawal.Text)).ToString();
              lbTotalMember.Text = objfun.AllUser("1");
            //lbTodayJoin.Text = objfun.UserStatus("1", "Active");
            lbpaidmember.Text = objfun.UserStatus("0", "Active");
            lbfreemember.Text = objfun.UserStatus("0", "Not Active");
            //income
            lblDirectRefer.Text = objdash.IncomeType("Admin", "LEVEL"); //level
            lbrewardincome.Text = objdash.IncomeType("Admin", "PROMOTION");
          //  lbsalary.Text = objdash.IncomeType("Admin", "SALARY");
            lbbinary.Text = objdash.IncomeType("Admin", "SELF");
            lbroyaltiincome.Text = objdash.IncomeType("Admin", "ROYALTY");
            lbincomereward.Text = objdash.IncomeType("Admin", "REWARD");

            //lbteambusiness.Text = objdash.TotalTeamBusness();
            loadTeam();
           
        }
       
    }
    private void loadTeam()
    {
        try
        {


            string sql = "EXEC [dbo].[BinaryTeam]@UserName ='ADMIN'";
            DataTable dt = objcon.ReturnDataTableSql(sql);
            if (dt.Rows.Count > 0)
            {
              

                lbLeftTeam.Text = dt.Rows[0]["LeftTeam"].ToString();
                lbRightTeam.Text = dt.Rows[0]["RightTeam"].ToString();

                lbActiveleftteam.Text = dt.Rows[0]["LeftActiveTeam"].ToString();
                lbActiveRightteam.Text = dt.Rows[0]["RightActiveTeam"].ToString();

                lbInActiveLeftteam.Text = dt.Rows[0]["LeftInactiveTeam"].ToString();
                lbInActiveRightteam.Text = dt.Rows[0]["RightInactiveTeam"].ToString();


            }

        }
        catch (Exception ex)
        { }
    }
  

}