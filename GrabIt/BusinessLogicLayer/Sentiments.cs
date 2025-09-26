using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;
using System.Web;

namespace GrabIt.BusinessLogicLayer
{
    class Sentiments
    {
        public List<Document> _trainCorpus = new List<Document>();
        string stopWordListFileName;
        List<string[]> output = new List<string[]>();
        List<string> stopWords = new List<string>();
        List<string> featureVector = new List<string>();
        List<string> featureList = new List<string>();
        List<List<string>> tweets = new List<List<string>>();
        List<string> senti = new List<string>();
        StringBuilder sb = new StringBuilder();

        public Sentiments() {
            stopWordListFileName =HttpContext.Current.Server.MapPath(@"~\data\stopwords.txt");
        }
        int countStopwords = 0;
        public string ProcessTweet(string tweet)
        {
            // process the tweets

            //Convert to lower case
            tweet = tweet.ToLower();
            //Convert www.* or https?://* to URL

            tweet = Regex.Replace(tweet, @"((www.[^\s]+)|(https?://[^\s]+))", "URL");

            //Convert @username to AT_USER
            tweet = Regex.Replace(tweet, @"@[^\s]+", "AT_USER");


            //Remove additional white spaces
            tweet = Regex.Replace(tweet, @"[\s]+", " ");

            //Replace #word with word @"#(\w+)", "*$1*"
            tweet = Regex.Replace(tweet, @"#([^\s]+)+", @"$1");

            //trim

            // tweet = tweet.strip('\'"');
            return tweet;
        }


        public List<string> getStopWordList(string stopWordListFileName)
        {
            stopWords.Clear();
            //read the stopwords file and build a list

            stopWords.Add("AT_USER");
            countStopwords++;
            stopWords.Add("URL");
            countStopwords++;

            string[] lines = System.IO.File.ReadAllLines(stopWordListFileName);
            foreach (string line in lines)
            {

                string word = line.Trim();
                stopWords.Add(word);
                countStopwords++;
                //string processedTweet = ProcessTweet(line);
                //     Console.WriteLine( processedTweet);

            }

            return stopWords;
        }

        //start getfeatureVector
        public List<string> getFeatureVector(string tweet)
        {
            featureVector = new List<string>();

            //split tweet into words
            string[] words = tweet.Split();
            int i = 0;
            foreach (var w in words)
            {
                //replace two or more with two occurrences
                Regex r = new Regex("(.)(?<=\\1\\1\\1)", RegexOptions.IgnoreCase | RegexOptions.CultureInvariant | RegexOptions.Compiled);
                string wo = r.Replace(w, String.Empty);
                //  string wo = replaceTwoOrMore(w);
                //strip punctuation

                wo = Regex.Replace(wo, @"[^\w\s]", "");

                //check if the word stats with an alphabet
                bool val = !String.IsNullOrEmpty(wo) && Char.IsLetter(wo[0]);
                //ignore if it is a stop word
                if (stopWords.Contains(wo) || !val)
                    continue;
                else
                {
                    featureVector.Add(wo.ToLower());
                    i++;
                }

            }

            return featureVector;
        }


        public string[] ReadCSVFile(string FileName)
        {
            string whole_file = System.IO.File.ReadAllText(FileName);
            // Split into lines.
            whole_file = whole_file.Replace('\n', '\r');
            string[] lines = whole_file.Split(new char[] { '\r' },
                StringSplitOptions.RemoveEmptyEntries);
            return lines;
        }

        // take sample file and after preprocessing dstore feature words to output file
        public void OneTimeFileProcessing(string sampleTweetFileName, string outputfile)
        {
            string[] lines = ReadCSVFile(sampleTweetFileName);

            //Read the tweets one by one and process it
            stopWords = getStopWordList(stopWordListFileName);

            foreach (var line in lines)
            {
                // split line of csv file
                var row = line.Split(',');
                string sentiment = row[0];
                sentiment = sentiment.Replace("|", string.Empty);
                string tweet = row[1];


                string processedTweet = ProcessTweet(tweet);
                featureVector = getFeatureVector(processedTweet);
                foreach (var item in featureVector)
                {
                    featureList.Add(item);
                }


                output.Add(new string[] { sentiment, String.Join(" ", featureVector) });


            }

            // write processed sample data in csv file
            foreach (var item in output)
            {
                sb.AppendLine(string.Join(",", item));
                File.WriteAllText(outputfile, sb.ToString());

            }

        }


        // make traincorpus by reading feature word file
        public void FillTrainingCorpus(string TrainingFile)
        {
            var lines = ReadCSVFile(TrainingFile);
            foreach (var line in lines)
            {
                // split line of csv file
                var row = line.Split(',');
                string sentiment = row[0];
                //sentiment = sentiment.Replace("|", string.Empty);
                string tweet = row[1];
                _trainCorpus.Add(new Document(sentiment, tweet));
            }

        }
    }
}
