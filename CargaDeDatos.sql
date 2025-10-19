---CARGA CONTROLADA DE DATOS

DELETE FROM dbo.Cliente;
DELETE FROM dbo.Empleado;
DELETE FROM dbo.Envio;
DELETE FROM dbo.Movimiento;
DELETE FROM dbo.Pago;
DELETE FROM dbo.Paquete;
DELETE FROM dbo.Sucursal;
DELETE FROM dbo.Sucursal_Empleado;
DELETE FROM dbo.Vehiculo;

insert into dbo.Cliente(Identificacion,Nombre,Apellidos,Telefono,Email,Provincia,Canton,Distrito,Barrio,Estado)
	values
		(1010,'Carlos','Mora'	,'88887777'	,'carlos.mora@example.com','San José','San José','Pavas','Rohrmoser','Activo'),
		(1020, 'María', 'Gómez', '88886666', 'maria.gomez@example.com', 'Heredia', 'Heredia', 'San Francisco', 'Ulloa', 'Activo'),
		(1030, 'Pedro', 'Rojas', '88885555', 'pedro.rojas@example.com', 'Alajuela', 'Alajuela', 'San Antonio', 'Centro', 'Activo');

insert into dbo.Empleado(Codigo_Empleado,Nombre,Apellidos,Puesto,Fecha_contratacion)
	values
		(501, 'José', 'Ramírez', 'Conductor', '2020-05-01'),
		(502, 'Ana', 'Campos', 'Operador de Bodega', '2021-03-15'),
		(503, 'Luis', 'Fernández', 'Coordinador', '2019-08-20');

insert into dbo.Sucursal(codigo_interno,Nombre,Provincia,Ciudad)
	values
		(101, 'Sucursal Central', 'San José', 'San José'),
		(102, 'Sucursal Heredia', 'Heredia', 'Heredia'),
		(103, 'Sucursal Alajuela', 'Alajuela', 'Alajuela');



insert into dbo.Vehiculo(Placa,Modelo,Capacidad_kg,Estado)
	values
		(301, 'Toyota Hiace', 1200, 'Disponible'),
		(302, 'Nissan NV350', 1000, 'En ruta'),
		(303, 'Hyundai H1', 900, 'Mantenimiento');

insert into dbo.Sucursal_Empleado(Codigo_Empleado,sucursal_codigo,Fecha_Inicio,Fecha_Fin,Puesto_en_Periodo)
	values
		(501, 101, '2022-01-01', '', 'Conductor'),
		(502, 102, '2021-06-01', '', 'Operador de Bodega'),
		(503, 103, '2020-01-01', '', 'Coordinador');

insert into dbo.Envio(Sucursal_Origen,Sucursal_Destino,Remitente_Identificacion,Destinatario_Identificacion,Fecha_Creacion,Tarifa_Pactada,Medio_Pago_Previsto,
Prioridad,Estado,Vehiculo_Placa,Conductor_Codigo)
	values
		( 101, 102, 1010, 1020, '2025-10-05 09:00:00', 5000, 'Prepago', 'Estándar', 'Creado', 301, 501),
		( 101, 103, 1020, 1030, '2025-10-10 14:30:00', 8500, 'Contraentrega', 'Exprés', 'En tránsito', 302, 501),
		( 102, 101, 1030, 1010, '2025-09-25 16:45:00', 4200, 'Prepago', 'Estándar', 'Entregado', 301, 501);


insert into dbo.Movimiento(Envio_id,Fecha_Hora,Tipo_Evento,Sucursal_Codigo,Observacion,Conductor_Codigo,Vehiculo_Placa)
	values
		( 1, '2025-01-05 10:00:00', 'Recibido en bodega', 101, 'Ingreso inicial', 501, 301),
		( 1, '2025-01-05 13:00:00', 'Transferido a ruta', 101, 'Salida a entrega', 501, 301),
		( 2, '2025-01-10 15:00:00', 'En tránsito', 102, 'En viaje', 501, 302),
		( 3, '2025-01-12 18:00:00', 'Entregado', 101, 'Cliente recibió el paquete', 501, 301);

insert into dbo.Pago(Envio_id,Monto,Fecha,Metodo_Pago,Estado)
	values
		( 1, 5000, '2025-01-05 09:15:00', 'Tarjeta', 'Registrado'),
		( 2, 8500, '2025-10-10 14:40:00', 'Efectivo', 'Registrado'),
		( 3, 4200, '2025-10-12 17:00:00', 'Transferencia', 'Registrado');


insert into dbo.Paquete(Etiqueta,Envio_id,Peso_kg,Alto_cm,Ancho_cm,Largo_cm,Contenido_Declarado,Valor_Asegurado)
	values
		(9001, 1, 2.5, 20, 15, 10, 'Documentos', 0),
		(9002, 2, 10, 50, 40, 30, 'Electrónicos', 2000),
		(9003, 3, 5, 25, 20, 15, 'Ropa', 500);