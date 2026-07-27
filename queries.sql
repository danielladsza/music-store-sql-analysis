-- Query 1: Top 5 Genres by Revenue
SELECT
    g.Name AS Genre,
    ROUND(SUM(ii.UnitPrice * ii.Quantity),2) AS Revenue
FROM InvoiceLine ii
JOIN Track t
    ON ii.TrackId = t.TrackId
JOIN Genre g
    ON t.GenreId = g.GenreId
GROUP BY g.Name
ORDER BY Revenue DESC
LIMIT 5;

-- Query 2: Top Spending Customers
SELECT
    c.FirstName || ' ' || c.LastName AS Customer,
    c.Country,
    ROUND(SUM(i.Total),2) AS TotalSpent
FROM Customer c
JOIN Invoice i
    ON c.CustomerId = i.CustomerId
GROUP BY c.CustomerId
ORDER BY TotalSpent DESC
LIMIT 10;

-- Query 3: Monthly Revenue Trend
SELECT
    strftime('%Y-%m', InvoiceDate) AS Month,
    ROUND(SUM(Total),2) AS Revenue
FROM Invoice
GROUP BY Month
ORDER BY Month;

-- Query 4: Customers Purchasing Multiple Genres
SELECT
    c.FirstName || ' ' || c.LastName AS Customer,
    COUNT(DISTINCT g.GenreId) AS GenresPurchased
FROM Customer c
JOIN Invoice i
    ON c.CustomerId = i.CustomerId
JOIN InvoiceLine il
    ON i.InvoiceId = il.InvoiceId
JOIN Track t
    ON il.TrackId = t.TrackId
JOIN Genre g
    ON t.GenreId = g.GenreId
GROUP BY c.CustomerId
HAVING COUNT(DISTINCT g.GenreId) > 1
ORDER BY GenresPurchased DESC;

-- Query 5: Best Selling Artists
SELECT
    ar.Name AS Artist,
    SUM(il.Quantity) AS TracksSold
FROM InvoiceLine il
JOIN Track t
    ON il.TrackId = t.TrackId
JOIN Album al
    ON t.AlbumId = al.AlbumId
JOIN Artist ar
    ON al.ArtistId = ar.ArtistId
GROUP BY ar.ArtistId
ORDER BY TracksSold DESC
LIMIT 10;
