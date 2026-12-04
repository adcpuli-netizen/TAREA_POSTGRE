---MOSTRAR DEL 1 AL 10

DO $$
DECLARE
    contador INTEGER := 1;
BEGIN
    WHILE contador <= 10 LOOP
        RAISE NOTICE 'Número: %', contador;
        contador := contador + 1;
    END LOOP;
END $$;

---CONTROLAR INVENTARIO 

DO $$
DECLARE
    stock INTEGER := 5;
BEGIN
    WHILE stock > 0 LOOP
        RAISE NOTICE 'Productos disponibles: %', stock;
        stock := stock - 1;
    END LOOP;

    RAISE NOTICE 'Producto agotado';
END $$;

---Calcular las ventas de una semana

DO $$
DECLARE
    dia INTEGER := 1;
    total_ventas NUMERIC := 0;
    venta NUMERIC;
BEGIN
    WHILE dia <= 7 LOOP
        venta := dia * 10;
        total_ventas := total_ventas + venta;

        RAISE NOTICE 'Día %: venta de %', dia, venta;

        dia := dia + 1;
    END LOOP;

    RAISE NOTICE 'Total de ventas: %', total_ventas;
END $$;

---Generar codigos consecutivos de clientes
DO $$
DECLARE
    codigo INTEGER := 100;
BEGIN
    WHILE codigo <= 105 LOOP
        RAISE NOTICE 'Código de cliente: yavirac-%', codigo;
        codigo := codigo + 1;
    END LOOP;
END $$;

---Calcular el sueldo acumulado de empleados

DO $$
DECLARE
    empleado INTEGER := 1;
    sueldo NUMERIC := 450;
    total_sueldos NUMERIC := 0;
BEGIN
    WHILE empleado <= 5 LOOP
        total_sueldos := total_sueldos + sueldo;

        RAISE NOTICE 'Empleado %: sueldo de %',
        empleado, sueldo;

        empleado := empleado + 1;
    END LOOP;

    RAISE NOTICE 'Total de sueldos: %', total_sueldos;
END $$;

---Simular la atención de turnos de clientes
DO $$
DECLARE
    turno INTEGER := 1;
BEGIN
    WHILE turno <= 5 LOOP
        RAISE NOTICE 'Atendiendo al cliente número %', turno;

        turno := turno + 1;
    END LOOP;

    RAISE NOTICE 'Todos los clientes fueron atendidos';
END $$;

---Clasificar estudiantes por rendimiento
SELECT
    nombre,
    nota,
    CASE
        WHEN nota >= 9 THEN 'Excelente'
        WHEN nota >= 7 THEN 'Bueno'
        WHEN nota >= 5 THEN 'Regular'
        ELSE 'Reprobado'
    END AS rendimiento
FROM (
    VALUES
        ('Juan', 10),
        ('Pedro', 8),
        ('Maria', 6),
        ('Carlos', 4)
) AS estudiantes(nombre, nota);

---Clasificar empleados por antiguedad

SELECT
    nombre,
    anios_trabajados,
    CASE
        WHEN anios_trabajados >= 10 THEN 'Antigüedad alta'
        WHEN anios_trabajados >= 5 THEN 'Antigüedad media'
        ELSE 'Antigüedad baja'
    END AS categoria
FROM (
    VALUES
        ('Luis', 12),
        ('Ana', 7),
        ('Pedro', 2)
) AS empleados(nombre, anios_trabajados);

---Determinar el estado de una factura
SELECT
    numero_factura,
    estado,
    CASE
        WHEN estado = 1 THEN 'Pendiente'
        WHEN estado = 2 THEN 'Pagada'
        WHEN estado = 3 THEN 'Vencida'
        ELSE 'Estado desconocido'
    END AS descripcion
FROM (
    VALUES
        (1001, 1),
        (1002, 2),
        (1003, 3),
        (1004, 4)
) AS facturas(numero_factura, estado);

---Aplicar descuentos según el tipo de cliente
SELECT
    nombre,
    tipo_cliente,
    CASE
        WHEN tipo_cliente = 'VIP' THEN 20
        WHEN tipo_cliente = 'Frecuente' THEN 10
        WHEN tipo_cliente = 'Nuevo' THEN 5
        ELSE 0
    END AS descuento_porcentaje
FROM (
    VALUES
        ('Carlos', 'VIP'),
        ('Maria', 'Frecuente'),
        ('Pedro', 'Nuevo'),
        ('Luis', 'Normal')
) AS clientes(nombre, tipo_cliente);

---Determinar el estado de un pedido de restaurante
SELECT
    codigo_pedido,
    estado,
    CASE
        WHEN estado = 'Pendiente' THEN 'Esperando preparación'
        WHEN estado = 'Preparando' THEN 'En cocina'
        WHEN estado = 'Listo' THEN 'Esperando al mesero'
        WHEN estado = 'Entregado' THEN 'Pedido finalizado'
        ELSE 'Estado no registrado'
    END AS descripcion
FROM (
    VALUES
        (101, 'Pendiente'),
        (102, 'Preparando'),
        (103, 'Listo'),
        (104, 'Entregado')
) AS pedidos(codigo_pedido, estado);


