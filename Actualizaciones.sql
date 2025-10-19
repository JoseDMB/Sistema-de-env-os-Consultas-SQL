---AJUSTE 5% A RUTAS INTERPROVINCIONALES
UPDATE env
SET env.tarifa_pactada = env.tarifa_pactada * 1.05
FROM dbo.Envio AS env
INNER JOIN dbo.Sucursal AS s_origen
    ON env.sucursal_origen = s_origen.codigo_interno
INNER JOIN dbo.Sucursal AS s_destino
    ON env.sucursal_destino = s_destino.codigo_interno
WHERE s_origen.Provincia <> s_destino.Provincia;

---AJUSTE A LAS PERSONAS SIN PAGOS EN LOS ÚLTIMOS 6 MESES
UPDATE cli
SET cli.Estado = 'Inactivo'
FROM dbo.Cliente cli
WHERE cli.Identificacion NOT IN (
    SELECT env.remitente_identificacion
    FROM dbo.Envio env
    INNER JOIN dbo.Pago pago ON pago.envio_id = env.Envio_id
    WHERE pago.fecha >= DATEADD(MONTH, -6, GETDATE())
);
