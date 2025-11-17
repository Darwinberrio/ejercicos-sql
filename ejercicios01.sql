
-- 1. Obtén los clientes de brasil

select firstname, lastname, country ,
from customers 
where country ='Brazil'

-- 2. Obtén los empleados que son agentes de ventas

select lastname, firstname, title 
from employees 
where title ='Sales Support Agent'

-- 3. Obtén las canciones de ‘AC/DC’

select name 
from tracks 
where composer ='AC/DC'

select name 
from tracks 
where composer 
like '%AC/DC%'

select t.name, t.composer, a.title from tracks as t
join albums as a
on t.albumid = a.albumid

select t.name, t.composer, a.title from tracks as t
join albums as a
on t.albumid = a.albumid where title = 'Let There Be Rock'

select t.name, t.composer, a.title from tracks as t
INNER join albums as a on t.AlbumId = a.albumid
inner JOIN artists as ar ON a.ArtistId = ar.artistid
where ar.name = 'AC/DC'

-- 4. Obtén los campos de los clientes que no sean de USA: Nombre completo, ID, País

select costumers.Id, firstname, lastname,  
from customers 
where Country <> 'USA'

select costumers.Id, firstname, lastname
from costumers 
where country != 'USA'

-- 5. Obtén los empleados que son agentes de ventas: Nombre completo, Dirección
-- (Ciudad, Estado, País) y email

SELECT firstname || '' || lastname 
as Nombre_completo 
FROM employees  
WHERE title = 'Sales Support Agent'

SELECT firstname || '' || lastname 
as Nombre_completo, address 
as Direccion, city ||' ' ||state ||' '||country
AS Direccion
FROM employees  
WHERE title = 'Sales Support Agent'

-- 6. Obtén una lista con los países no repetidos a los que se han emitido facturas
SELECT DISTINCT billingcountry 
FROM invoices

-- 7. Obtén una lista con los estados de USA no repetidos de donde son los clientes y cuántos clientes en cada uno.

SELECT State, COUNT(*) AS NumClientes
FROM customers
WHERE Country = 'USA'
GROUP BY State;

-- 8. Cuántos artículos tiene la factura 37

SELECT COUNT(invoiceid) 
FROM invoice_items 
WHERE invoiceid = 37

-- 9. Cuántas canciones tiene ‘AC/DC’

SELECT COUNT(*) AS tOTAL_CANCIONES, composer 
FROM tracks
WHERE composer = 'AC/DC'

-- 10. Cuántos artículos tiene cada factura

SELECT COUNT(invoiceid) AS CANTIDAD_ARTICULOS, invoiceid
FROM invoice_items 
GROUP BY invoiceid

-- 11. Cuántas facturas hay de cada país

SELECT COUNT(invoiceid) AS CANTIDAD_FACTURAS, billingcountry
FROM invoices 
GROUP BY billingcountry

-- 12. Cuántas facturas ha habido en 2009 y 2011

SELECT COUNT(invoiceid) AS FACTURAS_2009_2011
FROM invoices WHERE invoicedate
NOT BETWEEN '2010-01-01'
AND '2010-31-12'


-- 13. Cuántas facturas ha habido entre 2009 y 2011

SELECT COUNT(invoiceid) AS FACTURAS_2009_2011
FROM invoices WHERE invoicedate
BETWEEN '2009-01-01'
AND '2011-31-12'

-- 14. Cuántas clientes hay de España y de Brasil

SELECT COUNT(*), Country AS NumClientes
FROM customers
WHERE Country IN ('Spain','Brazil')
GROUP BY Country;

-- 15. Obtén las canciones que su título empieza por ‘You

SELECT name AS SONGS, albumid AS TOTAL
FROM tracks
WHERE name like'You%'

--EXTRA CON EL GROUP BY

-- SELECT genres.name, AvG(tracks.UnitPrice) as Precio_medio
-- from tracks 
-- INNER JOIN genres on tracks.GenreId = genres.GenreId
-- GROUP BY tracks.GenreId