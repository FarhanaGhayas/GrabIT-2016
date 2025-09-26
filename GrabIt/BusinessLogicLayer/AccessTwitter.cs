using GrabIt.ModelLayer;
using LinqToTwitter;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;

namespace GrabIt.BusinessLogicLayer
{
    public class AccessTwitter
    {
        public static OAuthHelper oauthhelper;
        public static List<Status> currentTweets;
        public static SingleUserAuthorizer authorizer;
        string file;
  

        public static bool TwtLogin(string oauth_token, string oauth_verifier)
        {
            oauthhelper = new OAuthHelper();
            oauthhelper.GetUserTwAccessToken(oauth_token, oauth_verifier);

            if (string.IsNullOrEmpty(oauthhelper.oauth_error))
            {
                tblTwtUser user = FetchData.FetchTwtUser(oauthhelper.user_id);
                if (user == null)
                {
                    user = new tblTwtUser();
                    user.twt_AccessToken = oauthhelper.oauth_access_token;
                    user.twt_AccessSecret = oauthhelper.oauth_access_token_secret;
                    user.twt_ID = oauthhelper.user_id;
                    user.twt_Name = oauthhelper.screen_name;
                    FetchData.InsertTwtrUser(user);


                    // FetchData tweets and write TooManyFollows file
                    authorizer = new SingleUserAuthorizer
                   {
                       CredentialStore =
                          new SingleUserInMemoryCredentialStore
                          {
                              ConsumerKey =
                                  "9CpFOYlg2SOudEZkoczC2bUgI",
                              ConsumerSecret =
                                 "izbCE8CsjWVZJrxFHSotU2HhzeJSYlKrAeL6e01FUtGtvOhKzR",
                              AccessToken =
                                "2316681709 - rktIyTgsQ5BmBUdbPMT1CjHL82sdmkYDvGUKKre",
                              AccessTokenSecret =
                                 "cPkUFXTVzAJoberh4Ipm42sBuYRU0USA2qmgzj0cblnIe",
                              OAuthToken = oauthhelper.oauth_access_token,
                              OAuthTokenSecret = oauthhelper.oauth_access_token_secret,
                              ScreenName = oauthhelper.screen_name,
                              UserID = Convert.ToUInt64(oauthhelper.user_id),

                          }
                   };
                    string file = HttpContext.Current.Server.MapPath(@"~/data/" + oauthhelper.screen_name + ".txt");
                    GetMostRecent200HomeTimeLine();
                    TweetWriter(currentTweets, file);
                    List<string> fvtcats = TrainData.FindFvtCategories(file);
                    foreach (string item in fvtcats)
                    {
                         FetchData.InsertFvtCats(item,oauthhelper.user_id);
                    }
                   
                    //return fvtcats;
                }
                

                HttpContext.Current.Session["twtoken"] = oauthhelper.oauth_access_token;
                HttpContext.Current.Session["twsecret"] = oauthhelper.oauth_access_token_secret;
                HttpContext.Current.Session["TwtUserID"] = oauthhelper.user_id;
                HttpContext.Current.Session["UserName"] = oauthhelper.screen_name;
               

            }
            //else
            //    Response.Write(oauthhelper.oauth_error);

            return true;
        }


        public static void GetMostRecent200HomeTimeLine()
        {
            var twitterContext = new TwitterContext(authorizer);

            var tweets = from tweet in twitterContext.Status
                         where tweet.Type == StatusType.User &&
                         tweet.Count == 200
                         select tweet;

            currentTweets = tweets.ToList();


        }

        public static void TweetWriter(List<Status> TweetList, string file)
        {
            var writer = new StreamWriter(file, true);
            if (TweetList != null && TweetList.Count() > 0)
            {
                foreach (var tweet in TweetList)
                {
                    writer.WriteLine(tweet.Text);
                }
            }
            writer.Close();
        }
    }
}