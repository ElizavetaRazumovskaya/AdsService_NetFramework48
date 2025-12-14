using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using AdsServiceApp.Models;

namespace AdsServiceApp.Helpers
{
    /// <summary>
    /// Сервис для работы с объявлениями
    /// </summary>
    public static class AdService
    {
        /// <summary>
        /// Получает список всех объявлений с фильтрацией
        /// </summary>
        public static List<Ad> GetAds(string searchText = null, int? cityId = null, 
            int? categoryId = null, int? adTypeId = null, int? adStatusId = null)
        {
            List<Ad> ads = new List<Ad>();

            try
            {
                List<SqlParameter> parameters = new List<SqlParameter>();
                
                parameters.Add(new SqlParameter("@SearchText", (object)searchText ?? DBNull.Value));
                parameters.Add(new SqlParameter("@CityID", (object)cityId ?? DBNull.Value));
                parameters.Add(new SqlParameter("@CategoryID", (object)categoryId ?? DBNull.Value));
                parameters.Add(new SqlParameter("@AdTypeID", (object)adTypeId ?? DBNull.Value));
                parameters.Add(new SqlParameter("@AdStatusID", (object)adStatusId ?? DBNull.Value));

                DataTable dt = DatabaseHelper.ExecuteStoredProcedure("SP_GetAds", parameters.ToArray());

                foreach (DataRow row in dt.Rows)
                {
                    ads.Add(new Ad
                    {
                        AdID = Convert.ToInt32(row["AdID"]),
                        UserID = Convert.ToInt32(row["UserID"]),
                        UserLogin = row["UserLogin"].ToString(),
                        CityID = Convert.ToInt32(row["CityID"]),
                        CityName = row["CityName"].ToString(),
                        CategoryID = Convert.ToInt32(row["CategoryID"]),
                        CategoryName = row["CategoryName"].ToString(),
                        AdTypeID = Convert.ToInt32(row["AdTypeID"]),
                        AdTypeName = row["AdTypeName"].ToString(),
                        AdStatusID = Convert.ToInt32(row["AdStatusID"]),
                        AdStatusName = row["AdStatusName"].ToString(),
                        Title = row["Title"].ToString(),
                        Description = row["Description"].ToString(),
                        PostDate = Convert.ToDateTime(row["PostDate"]),
                        Price = Convert.ToDecimal(row["Price"]),
                        Profit = row["Profit"] != DBNull.Value ? Convert.ToDecimal(row["Profit"]) : (decimal?)null,
                        PhotoPath = row["PhotoPath"] != DBNull.Value ? row["PhotoPath"].ToString() : null
                    });
                }
            }
            catch (Exception ex)
            {
                throw new Exception("Ошибка при загрузке объявлений: " + ex.Message, ex);
            }

            return ads;
        }

        /// <summary>
        /// Получает объявление по ID
        /// </summary>
        public static Ad GetAdById(int adId)
        {
            try
            {
                string query = @"
                    SELECT a.AdID, a.UserID, u.Login AS UserLogin, a.CityID, c.CityName, 
                           a.CategoryID, cat.CategoryName, a.AdTypeID, at.AdTypeName,
                           a.AdStatusID, ast.AdStatusName, a.Title, a.Description, 
                           a.PostDate, a.Price, a.Profit, a.PhotoPath
                    FROM Ads a
                    INNER JOIN Users u ON a.UserID = u.UserID
                    INNER JOIN Cities c ON a.CityID = c.CityID
                    INNER JOIN Categories cat ON a.CategoryID = cat.CategoryID
                    INNER JOIN AdTypes at ON a.AdTypeID = at.AdTypeID
                    INNER JOIN AdStatuses ast ON a.AdStatusID = ast.AdStatusID
                    WHERE a.AdID = @AdID";

                SqlParameter[] parameters = { new SqlParameter("@AdID", adId) };
                DataTable dt = DatabaseHelper.ExecuteQuery(query, parameters);

                if (dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];
                    return new Ad
                    {
                        AdID = Convert.ToInt32(row["AdID"]),
                        UserID = Convert.ToInt32(row["UserID"]),
                        UserLogin = row["UserLogin"].ToString(),
                        CityID = Convert.ToInt32(row["CityID"]),
                        CityName = row["CityName"].ToString(),
                        CategoryID = Convert.ToInt32(row["CategoryID"]),
                        CategoryName = row["CategoryName"].ToString(),
                        AdTypeID = Convert.ToInt32(row["AdTypeID"]),
                        AdTypeName = row["AdTypeName"].ToString(),
                        AdStatusID = Convert.ToInt32(row["AdStatusID"]),
                        AdStatusName = row["AdStatusName"].ToString(),
                        Title = row["Title"].ToString(),
                        Description = row["Description"].ToString(),
                        PostDate = Convert.ToDateTime(row["PostDate"]),
                        Price = Convert.ToDecimal(row["Price"]),
                        Profit = row["Profit"] != DBNull.Value ? Convert.ToDecimal(row["Profit"]) : (decimal?)null,
                        PhotoPath = row["PhotoPath"] != DBNull.Value ? row["PhotoPath"].ToString() : null
                    };
                }
            }
            catch (Exception ex)
            {
                throw new Exception("Ошибка при загрузке объявления: " + ex.Message, ex);
            }

            return null;
        }

        /// <summary>
        /// Добавляет новое объявление
        /// </summary>
        public static int AddAd(Ad ad)
        {
            try
            {
                string query = @"
                    INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, 
                                   Title, Description, PostDate, Price, PhotoPath)
                    VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
                           @Title, @Description, @PostDate, @Price, @PhotoPath);
                    SELECT CAST(SCOPE_IDENTITY() AS INT);";

                SqlParameter[] parameters = {
                    new SqlParameter("@UserID", ad.UserID),
                    new SqlParameter("@CityID", ad.CityID),
                    new SqlParameter("@CategoryID", ad.CategoryID),
                    new SqlParameter("@AdTypeID", ad.AdTypeID),
                    new SqlParameter("@AdStatusID", ad.AdStatusID),
                    new SqlParameter("@Title", ad.Title),
                    new SqlParameter("@Description", ad.Description),
                    new SqlParameter("@PostDate", ad.PostDate),
                    new SqlParameter("@Price", ad.Price),
                    new SqlParameter("@PhotoPath", (object)ad.PhotoPath ?? DBNull.Value)
                };

                object result = DatabaseHelper.ExecuteScalar(query, parameters);
                return Convert.ToInt32(result);
            }
            catch (Exception ex)
            {
                throw new Exception("Ошибка при добавлении объявления: " + ex.Message, ex);
            }
        }

        /// <summary>
        /// Обновляет объявление
        /// </summary>
        public static void UpdateAd(Ad ad)
        {
            try
            {
                string query = @"
                    UPDATE Ads 
                    SET CityID = @CityID, 
                        CategoryID = @CategoryID, 
                        AdTypeID = @AdTypeID, 
                        AdStatusID = @AdStatusID,
                        Title = @Title, 
                        Description = @Description, 
                        Price = @Price,
                        Profit = @Profit,
                        PhotoPath = @PhotoPath
                    WHERE AdID = @AdID";

                SqlParameter[] parameters = {
                    new SqlParameter("@AdID", ad.AdID),
                    new SqlParameter("@CityID", ad.CityID),
                    new SqlParameter("@CategoryID", ad.CategoryID),
                    new SqlParameter("@AdTypeID", ad.AdTypeID),
                    new SqlParameter("@AdStatusID", ad.AdStatusID),
                    new SqlParameter("@Title", ad.Title),
                    new SqlParameter("@Description", ad.Description),
                    new SqlParameter("@Price", ad.Price),
                    new SqlParameter("@Profit", (object)ad.Profit ?? DBNull.Value),
                    new SqlParameter("@PhotoPath", (object)ad.PhotoPath ?? DBNull.Value)
                };

                DatabaseHelper.ExecuteNonQuery(query, parameters);
            }
            catch (Exception ex)
            {
                throw new Exception("Ошибка при обновлении объявления: " + ex.Message, ex);
            }
        }

        /// <summary>
        /// Удаляет объявление
        /// </summary>
        public static void DeleteAd(int adId)
        {
            try
            {
                string query = "DELETE FROM Ads WHERE AdID = @AdID";
                SqlParameter[] parameters = { new SqlParameter("@AdID", adId) };
                DatabaseHelper.ExecuteNonQuery(query, parameters);
            }
            catch (Exception ex)
            {
                throw new Exception("Ошибка при удалении объявления: " + ex.Message, ex);
            }
        }

        /// <summary>
        /// Завершает объявление с указанием прибыли
        /// </summary>
        public static void CompleteAd(int adId, decimal profit)
        {
            try
            {
                SqlParameter[] parameters = {
                    new SqlParameter("@AdID", adId),
                    new SqlParameter("@Profit", profit)
                };

                DatabaseHelper.ExecuteStoredProcedureNonQuery("SP_CompleteAd", parameters);
            }
            catch (Exception ex)
            {
                throw new Exception("Ошибка при завершении объявления: " + ex.Message, ex);
            }
        }

        /// <summary>
        /// Получает список городов
        /// </summary>
        public static DataTable GetCities()
        {
            return DatabaseHelper.ExecuteQuery("SELECT CityID, CityName FROM Cities ORDER BY CityName");
        }

        /// <summary>
        /// Получает список категорий
        /// </summary>
        public static DataTable GetCategories()
        {
            return DatabaseHelper.ExecuteQuery("SELECT CategoryID, CategoryName FROM Categories ORDER BY CategoryName");
        }

        /// <summary>
        /// Получает список типов объявлений
        /// </summary>
        public static DataTable GetAdTypes()
        {
            return DatabaseHelper.ExecuteQuery("SELECT AdTypeID, AdTypeName FROM AdTypes ORDER BY AdTypeName");
        }

        /// <summary>
        /// Получает список статусов объявлений
        /// </summary>
        public static DataTable GetAdStatuses()
        {
            return DatabaseHelper.ExecuteQuery("SELECT AdStatusID, AdStatusName FROM AdStatuses ORDER BY AdStatusName");
        }
    }
}
