-- 1. Facturas de Clientes de Brasil, Nombre del cliente, Id de factura, fecha de la factura y el país de la factura

SELECT  customers.firstname AS NOMBRE_CLIENTE, 
invoices.InvoiceId as ID_FACTURA, 
invoicedate AS FECHA_FACTURA,
billingcountry AS PAIS_FACTURA, bIllingcountry
FROM invoices 
JOIN customers 
ON invoices.customerid = customers.customerid
WHERE country = 'Brazil'

-- 2. Obtén cada factura asociada a cada agente de ventas con su nombre completo

SELECT employees.firstname || '' || employees.lastname AS Agente_Ventas, invoices.invoiceid 
FROM  invoices
JOIN  Customers ON invoices.customerid = customers.customerid
JOIN  employees ON Customers.supportrepid = employees.employeeid
WHERE employees.title = 'Sales Support Agent'

-- 3. Obtén el nombre del cliente, el país, el nombre del agente y el total de facturas

SELECT customers.firstname AS Nombre_cliente, customers.country AS Pais,  employees.FirstName AS Nombre_Agente, invoices.total
FROM customers, employees, invoices
where employeeid = supportrepid and customers.customerid = invoiceid

-- 4. Obtén cada artículo de la factura con el nombre de la canción

SELECT invoices.invoiceid, tracks.name as Nombre_cancion 
from invoices, invoice_items, tracks
where invoices.invoiceid = invoice_items.invoiceid 
and tracks.trackid = invoice_items.trackid

-- 5. Muestra todas las canciones con su nombre, formato, álbum y género

SELECT tracks.name as Nombre_Cancion, tracks.MediaTypeId as formato, albums.Title, genres.Name
from tracks, genres, albums 
where tracks.albumid = albums.albumid 
and tracks.genreid = genres.genreid

-- 6. Cuántas canciones hay en cada playlist





-- 7. Cuánto ha vendido cada empleado



-- 8. ¿Quién ha sido el agente de ventas que más ha vendido en 2009?



-- 9. ¿Cuáles son los 3 grupos que más han vendido?