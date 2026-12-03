INSERT INTO [EVA].[Beneficio](ID, Beneficio, Dia)
VALUES
(1, 'Descuento en restaurantes', 'lunes, martes, miercoles'),
(2, 'Promociones en supermercados', 'lunes, viernes'),
(3, 'Entradas de cine 2x1', 'martes, miercoles'),
(4, 'Descuento en farmacias', 'lunes, martes, jueves'),
(5, 'Happy Hour', 'jueves, viernes, sabado'),
(6, 'Descuento en combustible', 'lunes, miercoles, viernes'),
(7, 'Delivery gratuito', 'martes, jueves, domingo'),
(8, 'Descuento en ropa', 'viernes, sabado'),
(9, 'Promociones en cafeterias', 'lunes, martes, miercoles, jueves, viernes'),
(10, 'Descuento en gimnasios', 'lunes, miercoles, viernes'),
(11, 'Entradas a eventos', 'sabado, domingo'),
(12, 'Descuento en hoteles', 'viernes, sabado, domingo'),
(13, 'Promociones en tecnologia', 'lunes, jueves'),
(14, 'Descuento en peluquerias', 'martes, miercoles, jueves'),
(15, 'Beneficio en transporte', 'lunes, martes, miercoles, jueves, viernes'),
(16, 'Descuento en restaurantes premium', 'sabado, domingo'),
(17, 'Promociones en tiendas deportivas', 'miercoles, viernes'),
(18, 'Descuento en educación', 'lunes, martes'),
(19, 'Beneficio en entretenimiento', 'jueves, viernes, sabado'),
(20, 'Descuento en viajes', 'viernes, sabado, domingo');


select * 
from [EVA].[Beneficio] with (nolock)

WITH DATOS_SEPARADOS_DIA AS (

    SELECT
        b.ID,
        b.Beneficio,
        TRIM(s.value) AS dia
    FROM  [EVA].[Beneficio] b with (nolock) 
    CROSS APPLY STRING_SPLIT(LOWER(TRIM(b.Dia)), ',') s
)
SELECT
    dia,
    COUNT(*) AS total_beneficios
FROM DATOS_SEPARADOS_DIA
GROUP BY dia
ORDER BY total_beneficios DESC