---REPORTE DE CANTIDAD DE ENVÍOS POR SUCURSAL

SELECT 
    suc.Nombre AS NombreSucursal,
    COUNT(env.Envio_id) AS CantidadEnvios,
    SUM(env.tarifa_pactada) AS TotalEnvios
FROM dbo.Envio AS env
INNER JOIN dbo.Sucursal AS suc
    ON env.sucursal_origen = suc.codigo_interno
WHERE 
     MONTH(env.fecha_creacion) = (SELECT MONTH(MAX(fecha_creacion)) FROM dbo.Envio)
GROUP BY 
    suc.Nombre
---			 

--- REPORTE DE ENVÍOS DE LOS ÚLTIMOS 30 DÍAS

SELECT env.Envio_id,
	   COUNT(paq.Envio_id) as Cantidad_Paquetes,
	   SUM(paq.peso_kg) as Peso_Total_KG,
	   SUM(env.tarifa_pactada) as Ingreso_Proyectado
FROM dbo.Envio env INNER JOIN dbo.Paquete paq
	ON env.Envio_id = paq.Envio_id
WHERE
	env.fecha_creacion >= DATEADD(DAY,-30,GETDATE())

GROUP BY
	env.Envio_id

---REPORTE DE CLIENTES CON PAGOS RECIENTES

SELECT
	cli.Identificacion, 
	cli.Nombre + ' ' + cli.Apellidos AS Nombre_Completo,
	pago.monto AS MontoPagado, 
	pago.metodo_pago, 
	pago.fecha
	
FROM dbo.Pago pago
INNER JOIN dbo.Envio env 
	ON pago.Envio_id = env.Envio_id
INNER JOIN dbo.Cliente cli
	ON env.remitente_identificacion = cli.Identificacion
WHERE pago.fecha >= DATEADD(DAY, -30, GETDATE());


---REPORTE INGRESOS POR RUTA

SELECT 
    s_origen.Nombre + '-' + s_destino.Nombre AS Ruta,
    COUNT(*) AS Veces_Enviada,
    SUM(env.tarifa_pactada) AS Ingreso_Total_CRC
FROM dbo.Envio AS env
INNER JOIN dbo.Sucursal AS s_origen
    ON env.sucursal_origen = s_origen.codigo_interno
INNER JOIN dbo.Sucursal AS s_destino
    ON env.sucursal_destino = s_destino.codigo_interno
GROUP BY 
    s_origen.Nombre + '-' + s_destino.Nombre
ORDER BY 
    Ingreso_Total_CRC DESC;