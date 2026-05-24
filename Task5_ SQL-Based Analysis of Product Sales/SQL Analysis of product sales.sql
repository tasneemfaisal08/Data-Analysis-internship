--retrieves a list of all user-defined tables
SELECT * FROM sys.tables ;

-- It retrieves all columns and all rows from the Artist table
SELECT * FROM Artist;

-- retrieves the top 10 most sold tracks by counting how many times each track appears in the InvoiceLine table.
select top 10 
    t.name as TrackName,
    count(il.TrackId) as SalesCount
from InvoiceLine il
join Track t on il.TrackId = t.TrackId
group by t.Name
order by SalesCount desc;

--the total revenue generated from each country, sorted from highest to lowest
select c.Country,sum(i.Total) as Revenue
from Invoice i
join Customer c on i.CustomerId = c.CustomerId
group by c.Country
order by Revenue desc;

-- calculate the total revenue for each month
select 
    format(i.InvoiceDate, 'yyyy-MM') as Month,
    sum(i.Total) as MonthlyRevenue
from Invoice i
group by format(i.InvoiceDate, 'yyyy-MM')
order by Month;

-- the top 5 customers who spent the most , including their full name, total amount spent, and their spending rank.
select top 5
    c.FirstName + ' ' + c.LastName as CustomerName,
    sum(i.Total) as TotalSpent,
    rank() over (order by sum(i.Total) desc) as SpendingRank
from Customer c
join Invoice i on c.CustomerId = i.CustomerId
group by c.FirstName, c.LastName
order by TotalSpent desc;

--Top 5 Artists by Total Track Sales
select top 5  ar.name as ArtistName,count(il.TrackId) as TotalTracksSold
from InvoiceLine il
join Track t on il.TrackId = t.TrackId
join Album al on t.AlbumId = al.AlbumId
join Artist ar on al.ArtistId = ar.ArtistId
group by ar.name
order by TotalTracksSold desc;

--Top Selling Genres
select g.name as Genre,count(il.InvoiceLineId)as SalesCount
from InvoiceLine il
join Track t on il.TrackId = t.TrackId
join Genre g on t.GenreId = g.GenreId
group by g.Name
order by SalesCount desc;

--Genre Revenue
select 
    g.name as Genre,
    sum(il.UnitPrice * il.Quantity) as Revenue
from InvoiceLine il
join Track t on il.TrackId = t.TrackId
join Genre g on t.GenreId = g.GenreId
group by g.name
order by Revenue desc;

--The best city in terms of the number of orders
select top 1 
    c.City,
    count(i.InvoiceId) as TotalOrders
from Customer c
join Invoice i on c.CustomerId = i.CustomerId
group by c.City
order by TotalOrders desc;


--Number of customers in each country
select Country,count(CustomerId) as TotalCustomers
from Customer
group by Country
order by TotalCustomers desc;

--The number of songs in each album
select al.Title as AlbumTitle,count(t.TrackId) as NumberOfTracks
from Album al
join Track t on al.AlbumId = t.AlbumId
group by al.Title
order by NumberOfTracks desc;



