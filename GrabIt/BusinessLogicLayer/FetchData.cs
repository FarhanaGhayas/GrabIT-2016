using GrabIt.ModelLayer;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace GrabIt.BusinessLogicLayer
{
    public class FetchData
    {
       static  GrabItEntities db = new GrabItEntities();
        // Category

       internal static object FetchCategory()
       {
           var cat = (from c in db.tblCategories
                      select c);
           return cat.ToList();
       }

       internal static void InsertFvtCats(string catName, string UserID)
       {
           tblFavList fav = new tblFavList();
           var query = db.tblCategories.Single(x => x.cat_Name == catName);
           fav.catID = query.cat_ID;
           fav.logID = UserID;
           db.tblFavLists.Add(fav);
           db.SaveChanges();
       }
        
        // Ads
       public static IEnumerable<tblAd> FetchAds()
       {
           var cat = (from c in db.tblAds
                      select c).ToList();
           return cat;
       }
       public static IEnumerable<tblAd> FetchAds(string status)
       {
           var cat = (from c in db.tblAds
                      where c.status == status
                      select c).ToList();
           return cat;
       }
        //ad by cat id
       public static IEnumerable<tblAd> FetchAds(int id)
       {
           var cat = (from c in db.tblAds
                      where c.catID == id
                      select c).ToList();
           return cat;
       }
       public static IEnumerable<tblAd> FetchAdsBySearch(string search)
       {
           var cat = (from c in db.tblAds
                      where c.ad_ProductName.Contains(search)
                      && c.status == "Approve"
                      select c).ToList();
           return cat;
       }
       //ad by cat id and status
       public static IEnumerable<tblAd> FetchAds(int id, string status)
       {
           var cat = (from c in db.tblAds
                      where c.catID == id
                      && c.status == status
                      select c).ToList();
           return cat;
       }
       public static IEnumerable<tblAd> FetchAdsByLogID(int id)
       {
           var cat = (from c in db.tblAds
                      where c.logID == id
                      select c).ToList();
           return cat;
       }

       public static IEnumerable<tblAd> FetchAdsByLogID(int id, string status)
       {
           var cat = (from c in db.tblAds
                      where c.logID == id
                      && c.status == status
                      select c).ToList();
           return cat;
       }
       public static IEnumerable<tblAdImage> FetchAdImages(int id)
       {
           var cat = (from c in db.tblAdImages
                      where c.adID == id
                      select c).ToList();
           return cat;
       }

       public static IEnumerable<vw_SelectAdWithImage> FetchAdsWithImages(int id)
       {
           var cat = (from c in db.vw_SelectAdWithImage
                      where c.catID == id
                      select c).ToList();
           return cat;
       }

       

       internal static vw_SelectAdWithImage FetchAdsWithImagesByAd(int ID)
       {
           var cat = (from c in db.vw_SelectAdWithImage
                      where c.ad_ID == ID
                      select c).FirstOrDefault();
           return cat;
       }

      

       internal static IEnumerable<vw_AdCompleteDetails> FetchAdDetails(string status)
       {

           var query = from c in db.vw_AdCompleteDetails
                       where c.status == status

                       select c;

           return query.ToList();
       }
       internal static object FetchAdsWithImagesByUserid(int userID)
       {
           var cat = (from c in db.vw_SelectAdWithImage
                      where c.logID == userID
                      select c).ToList();
           return cat;
       }


       internal static IEnumerable<tblPricing> FetchPricingList()
       {
           var query = from c in db.tblPricings
                       select c;
           return query.ToList();
       }
        // fvt ads
       internal static void SaveAd(int AdID, string userID)
       {
           tblFavList fav = new tblFavList();
           fav.logID = userID;
           fav.catID = AdID;
           db.tblFavLists.Add(fav);
           db.SaveChanges();
       }

       internal static IEnumerable<vw_fvtads> FetchFvtAds(string p)
       {
           var query = from c in db.vw_fvtads
                       where c.twt_ID == p
                       select c;

           return query.ToList();
       }


        // insert ad
       internal static bool PostAd(string proName, string desc, string price, string quan, string cond, int catid, int logid, int prID, string im1, string im2, string im3)
       {

           db.sp_AdPost(proName, desc, price, quan, cond, catid, logid, prID, im1, im2, im3, 0);
           return true;
       }

        // delete ad
       internal static void DeleteAd(int p)
       {
           var query = db.tblAds.Single(x => x.ad_ID == p);
           db.tblAds.Remove(query);


           var query1 = db.tblAdImages.Where(u => u.adID == p);
           var query2 = db.tblMailBoxes.Where(u => u.adid == p);
          // var query3 = db.tblcon.Where(u => u.adID == p);
           foreach (var u in query1)
           {
               db.tblAdImages.Remove(u);
           }
           db.SaveChanges();
       }

        // update ad
       internal static void UpdateAd(int adid, string status)
       {
           tblAd ad = db.tblAds.Single(c => c.ad_ID == adid);
           ad.status = status;
           ad.date = System.DateTime.Now.Date.ToString();
           db.SaveChanges();
       }



        // User
       public static tblUser ValidateUser(string email, string password)
       {
           //var query = from c in db.tblUsers
           //            where c.log_email == email && c.log_pass == password
           //            select c;
           tblUser query;
           try
           {
               query = db.tblUsers.First(a => a.log_email == email && a.log_pass == password);
               return query;
           }
           catch (Exception e)
           {
               return null;
           }
       }

       public static IEnumerable<tblUser> FetchUser(int id)
       {
           //tblUser query = db.tblUsers.First(a => a.log_ID == id);
           var query = from c in db.tblUsers
                       where c.log_ID == id
                       select c;
           return query.ToList();
               //if (query != null)
               //{
               //    return query.;

               //}
               //else
               //{
               //    return null;
               //}
       }
       public static tblUser FetchSingleUser(int id)
       {
           tblUser query = db.tblUsers.First(a => a.log_ID == id);
           //var query = from c in db.tblUsers
           //            where c.log_ID == id
           //            select c;
           //return query.ToList();
           if (query != null)
           {
               return query;

           }
           else
           {
               return null;
           }
       }
       public static IEnumerable<tblUser> FetchUser()
       {
           var query = from c in db.tblUsers

                       select c;

           return query.ToList();

       }
       public static string FetchPassword(string email)
       {
           var pass = db.tblUsers.Where(u => u.log_email == email).Select(u => u.log_pass).FirstOrDefault();
         
           return pass;
       }

        // insert user
       internal static void RegisterSeller(string gfname, string glname, string gemaile, string gpass, int cityid, string gphone, string ggender, string cmp, string ceo, string address, string desig, string hr, string nic, int Noofc, string year, string cPhone, string web)
       {

           db.sp_RegisterSeller(gemaile, gpass, gfname, glname, ggender, gphone, cityid, cmp, ceo, hr, nic, desig, web, Noofc, cPhone, year, address, 0, 0);
       }

        // updaet user
       public static void UpdateUser(int id,string first, string last, string mbl,string email, string gender,int cityid)
       {
           tblUser user = db.tblUsers.Single(u => u.log_ID == id);
           user.FirstName = first;
           user.LastName = last;
           user.Phone = mbl;
           user.log_email = email;
           user.Gender = gender;
           user.cityID = cityid;
        
           db.SaveChanges();

       }

       public static void UpdateUser(int id,string newp) {
           tblUser user = db.tblUsers.Single(u => u.log_ID == id);
           user.log_pass = newp;
           db.SaveChanges();
       }

       // delete user
       internal static void DeleteUser(int id)
       {
           // Issue of because of fk in 
           db.sp_DeleteUser(id);
           //var query = db.tblUsers.Single(x => x.log_ID == id);
           //db.tblUsers.Remove(query);
           //db.SaveChanges();
       }

        // twitter users
       internal static bool InsertTwtrUser(tblTwtUser user)
       {
           db.tblTwtUsers.Add(user);
           db.SaveChanges();
           return true;
       }


       internal static tblTwtUser FetchTwtUser(string twtid)
       {
           tblTwtUser query;
           try
           {
               query = db.tblTwtUsers.First(a => a.twt_ID == twtid);
               return query;
           }
           catch (Exception e)
           {
               return null;
           }
       }

     

       
        // Messaging

       internal static void SendMessage(tblMailBox msg)
       {
           db.tblMailBoxes.Add(msg);
           db.SaveChanges();
       }

       internal static IEnumerable<vw_MailboxDetails> FetchQueries(int UserID)
       {
           var query =from c in db.vw_MailboxDetails
                       where c.subject == "Query"
                       && c.log_ID == UserID
                       select c;
           return query.ToList();
       }

       internal static IEnumerable<tblMailBox> FetchComplains()
       {
           var query = from c in db.tblMailBoxes
                       where c.subject != "Query"
                       select c;
           return query.ToList();
       }

        // Company
       internal static IEnumerable<tblCompRegistration> FetchComapny(int compID)
       {
           var query = from a in db.tblCompRegistrations
                       where a.cmp_ID == compID
                       select a;
           if (query != null)
           {
               return query.ToList();

           }
           else
           {
               return null;
           }
       }


       internal static IEnumerable<tblCompRegistration> FetchComapny()
       {
           var query = from c in db.tblCompRegistrations
                       select c;

           return query.ToList();

       }

       internal static void DeleteCompany(int id)
       {
           db.sp_DeleteComp(id);
       }

       internal static IEnumerable<vw_UserWithCompanies> FetchComapnyByUserID(int logId)
       {
           var query = from c in db.vw_UserWithCompanies
                       where c.log_ID == logId
                       select c;

           return query.ToList();

       }

       internal static IEnumerable<vw_UserWithCompanies> FetchUserByCmpID(int compID)
       {

           var query = from c in db.vw_UserWithCompanies
                       where c.cmp_ID == compID
                       select c;
           return query.ToList();
       }



        public static IEnumerable<tblCity> FetchCountry() 
        {
            var cat = (from c in db.tblCities
                       where c.cntryName == "0"
                       select c);
            return cat.ToList();
        }

        public static tblCity FetchCountry(int cid)
        {
            var cat = (from c in db.tblCities
                       where c.city_ID == cid
                       select c).FirstOrDefault();
            return cat;
        }
        public static IEnumerable<tblCity> FetchCity(string cid)
        {
            var cat = (from c in db.tblCities
                       where c.cntryName == cid
                       select c);
            return cat.ToList();
        }


        internal static int CountAdRows(int id, string status)
        {
            int count = db.tblAds.Where(c => c.logID == id && c.status == status).Count();
            return count;
        }

       
        internal static int CountQueryRows(int logid, string subject)
        {
            return db.sp_CountBuyerQueries(logid, subject).Count();
            
        }

       
    }
}