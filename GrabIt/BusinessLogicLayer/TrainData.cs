using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace GrabIt.BusinessLogicLayer
{
    public class TrainData
    {


        public static List<string> FindFvtCategories(string userweetFile)
        {
            double max = 0, prob;
            string value = null;
            List<string> senti = new List<string>() { "positive", "negative", "neutral" };
            List<string> cats = new List<string>() { "Mobiles","Fashion & Beauty", "Automobiles" };
            List<string> findcats = new List<string>();
            List<string> fvtcats = new List<string>();
            List<string> cattweets = new List<string>();
            //# Test the classifier



            // // *********** Check Category *********** 
            //EngrSharmeen
            string[] usertweets = System.IO.File.ReadAllLines(userweetFile);
            Sentiments cat = new Sentiments();

            cat.OneTimeFileProcessing(HttpContext.Current.Server.MapPath(@"~\data\CatSampleTweets.csv"), HttpContext.Current.Server.MapPath(@"~\data\CatTrainingData.csv"));
            // every time

            // For Naive Bayes
            cat.FillTrainingCorpus(HttpContext.Current.Server.MapPath(@"~\data\CatTrainingData.csv"));
            var a = new Classifier(cat._trainCorpus);
            value = null;
            foreach (string userTweet in usertweets)
            {
                foreach (string item in cats)
                {

                    /// res.Add(item, c.IsInClassProbability(item, processedTweet));
                    if ((prob = a.IsInClassProbability(item, cat.ProcessTweet(userTweet))) > max)
                    {
                        max = prob;
                        value = item;
                    }
                }
                if (value != null)
                {

                    cattweets.Add(userTweet);
                    findcats.Add(value);
                    value = null;
                }

            }



            //foreach (var item in findcats)
            //{
            //    Console.WriteLine("Category: " + item);
            //}


            // *********** Check Sentiment ***********

            // one time
            Sentiments sent = new Sentiments();
            // training material, one time
         //   sent.OneTimeFileProcessing(HttpContext.Current.Server.MapPath(@"~\data\SampleTweets.csv"), HttpContext.Current.Server.MapPath(@"~\data\TrainingData.csv"));

            // every time
            // For Naive Bayes
            sent.FillTrainingCorpus(HttpContext.Current.Server.MapPath(@"~\data\TrainingData.csv"));
            var c = new Classifier(sent._trainCorpus);
            value = null;
            int i = 0;
            max = 0;
            foreach (var userTweet in cattweets)
            {

                foreach (string item in senti)
                {
                    /// res.Add(item, c.IsInClassProbability(item, processedTweet));
                    if ((prob = c.IsInClassProbability(item, sent.ProcessTweet(userTweet))) > max)
                    {
                        max = prob;
                        value = item;
                    }

                }

                if (value != null && value == "positive")
                {
                    fvtcats.Add(findcats[i]);
                }
                value = null;
                i++;
            }


            //Console.WriteLine("Favt Categoies");
            //foreach (var item in fvtcats)
            //{
            //    Console.WriteLine(item);
            //}

            return fvtcats.Distinct().ToList();
        }
    }
}