using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Net;
using System.Data.SqlClient;
using System.Data;
using TripleITConnection;
using TripleITTransaction;
public partial class User_WalletRecharge : System.Web.UI.Page
{
    clsTimeZone objtime = new clsTimeZone();
    clsConnection objcon = new clsConnection();
    clsValidation objValidation = new clsValidation();
    clsAMD objamd = new clsAMD();
    clsList objlist = new clsList();
    string Tid = "";
    protected void Page_Load(object sender, EventArgs e)
    {
        if (SessionData.Get<string>("Newuser") == null && SessionData.Get<string>("Newuser") == "")
        {
            Response.Redirect("Logout.aspx");
        }
        else
        {
            if (!IsPostBack)
            {

                
              
                lbusername.Text = SessionData.Get<string>("newuser");
            }
            if (IsPostBack && FileUpload1.PostedFile != null)
            {

                if (FileUpload1.PostedFile.FileName.Length > 0)

                {
                    if (FileUpload1.HasFile)
                    {
                        string extension = System.IO.Path.GetExtension(FileUpload1.FileName).ToLower();
                        if (extension != ".png" && extension != ".jpg" && extension != ".jpeg")
                        {
                            Page.ClientScript.RegisterClientScriptBlock(typeof(Page), "Alert", "alert('file should be Png Or Jpg.')", true);
                            return;
                        }
                        if (!objValidation.IsExtenstion(FileUpload1, "Image"))
                        {
                            string UploadedImageType = FileUpload1.PostedFile.ContentType.ToString().ToLower();
                            string UploadedImageFileName = FileUpload1.PostedFile.FileName;

                            //Create an image object from the uploaded file
                            System.Drawing.Image UploadedImage = System.Drawing.Image.FromStream(FileUpload1.PostedFile.InputStream);

                            string ThumbnailImage = System.IO.Path.GetFileName(FileUpload1.PostedFile.FileName);
                            string extenion = System.IO.Path.GetExtension(FileUpload1.PostedFile.FileName);
                            string imgurl = SessionData.Get<string>("Newuser") + "DRBReceiptAmount" + txtmobilenumber.Text;
                            imgurl += ThumbnailImage;
                            string imgPath = "../SoftImg/Wallet/" + imgurl;
                            FileUpload1.SaveAs(Server.MapPath(imgPath.Trim()));
                            Image1.ImageUrl = imgPath;

                            hndurl.Value = imgPath;


                        }
                     
                    }
                }
            }
        }
    }
   
    
    protected void bntsubmit_Click(object sender, EventArgs e)
    {
        try
        {
            if (hndurl.Value != "")
            {
                int a = objamd.RepuchaseRequestPromotion(0, SessionData.Get<string>("Newuser"), txtmobilenumber.Text, hndurl.Value, "",txtname.Text, txtaddress.Text, "Repurchase", "N");
                if (a > 0)
                {
                    lbsuccess.Text = "Fund Request sent successfully !!!";
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Script", "Successclick(); ", true);
                    success.Visible = true;
                    danger.Visible = false;

                    txtmobilenumber.Text = "";
                    txtname.Text = "";
                    txtaddress.Text = "";

                }
                else if (a == -1)
                {
                    lbdanger.Text = "Fund Request already Sent !!!";
                    danger.Visible = true;
                    success.Visible = false;
                }
                else
                {
                    lbdanger.Text = "Unable to send Fund Request !!! Please Try Again";
                    danger.Visible = true;
                    success.Visible = false;
                }
            }
            else
            {
                lbdanger.Text = "Please Upload Transaction Reciept !!!";
                danger.Visible = true;
                success.Visible = false;
                return;

            }





        }
        catch (Exception ex)
        {
            //Response.Redirect("../error.aspx?error=" + ex.Message);
        }



    }
 
   
}