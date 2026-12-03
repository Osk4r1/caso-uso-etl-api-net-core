CREATE PROCEDURE EVA.SP_BENEFICIOS_DIA_DETALLE
AS
BEGIN
    SET NOCOUNT ON;

        SELECT
            b.ID,
            b.Beneficio,
            TRIM(s.value) AS dia,
            getdate() as fechaCarga
        FROM EVA.Beneficio b
        CROSS APPLY STRING_SPLIT(
            LOWER(TRIM(b.Dia)), ','
        ) s
END;