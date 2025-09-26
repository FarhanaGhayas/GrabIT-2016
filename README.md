# grabIT (2015)

grabIT is a university project developed in 2016 using **ASP.NET (C#)**, **Angular** and **Microsoft SQL Server**.  
It’s a shopping website that integrates with **Twitter trends** to recommend products based on trending topics and user preferences.

---

## 📌 Features

- 🛒 Browse and search products  
- 📈 Display trending products using Twitter integration  
- 👤 User registration and login  
- ❤️ Save user preferences for personalized suggestions  
- 📊 Admin panel to manage products (if implemented)  

---

## 🛠️ Tech Stack

- **Frontend**: ASP.NET Web Forms (C#), Angular, Bootstrap, HTML, CSS  
- **Backend**: ASP.NET + C#  
- **Database**: Microsoft SQL Server (MSSQL)  
- **External API**: Twitter API (for trending topics)  

---

## ⚙️ Installation & Setup

### 1. Clone the Repository
```bash
git clone https://github.com/FarhanaGhayas/GrabIT-2016
cd GrabIT
```
2. Open in Visual Studio
Open grabIT.sln in Visual Studio.

Restore NuGet packages if required.

3. Database Setup (MSSQL)
Open SQL Server Management Studio (SSMS).

Create a new database (e.g., GrabIT).

Run the script located in /database/grabIT_schema.sql to create tables and sample data.

Update your Web.config connection string:

<connectionStrings>
  <add name="DefaultConnection"
       connectionString="Server=YOUR_SERVER;Database=GrabIT;User Id=USERNAME;Password=PASSWORD;"
       providerName="System.Data.SqlClient" />
</connectionStrings>
    
4. Run the Project
Press F5 in Visual Studio to launch the project in your browser.

## 📷 Screenshots
Availables in Snapshots directory



## 📄 Documentation
Full documentation can be found in the /Docs folder.
Includes the original project report and design details from 2016.

## ⚠️ Notes
This project was built in 2016 as part of a university coursework.

It may not follow modern coding practices.

Twitter API setup may require a valid API key/secret.

## 📜 License
This project is published under the MIT License.
Feel free to use it for learning or reference purposes.

