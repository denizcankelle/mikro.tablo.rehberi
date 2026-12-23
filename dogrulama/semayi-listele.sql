-- Veritabanındaki tablo ve alanları listeler. Kayıt içeriği okumaz.
-- SQL Server 2012 ve üstü. Sonucu başlıklarıyla CSV olarak kaydedin.
SELECT t.name AS TABLO,
       c.name AS ALAN,
       CASE WHEN ty.is_user_defined = 1 THEN TYPE_NAME(ty.system_type_id) ELSE ty.name END AS TIP,
       CASE WHEN c.max_length = -1 THEN 'max'
            WHEN TYPE_NAME(ty.system_type_id) IN ('nvarchar', 'nchar') THEN CAST(c.max_length / 2 AS varchar(10))
            WHEN TYPE_NAME(ty.system_type_id) IN ('varchar', 'char', 'varbinary', 'binary') THEN CAST(c.max_length AS varchar(10))
            ELSE '' END AS UZUNLUK,
       CASE WHEN pk.column_id IS NOT NULL THEN 'X' ELSE '' END AS ANAHTAR
FROM sys.tables t
JOIN sys.columns c ON c.object_id = t.object_id
JOIN sys.types ty ON ty.user_type_id = c.user_type_id
LEFT JOIN (
    SELECT ic.object_id, ic.column_id
    FROM sys.index_columns ic
    JOIN sys.indexes i ON i.object_id = ic.object_id AND i.index_id = ic.index_id
    WHERE i.is_primary_key = 1
) pk ON pk.object_id = c.object_id AND pk.column_id = c.column_id
WHERE SCHEMA_NAME(t.schema_id) = 'dbo'
ORDER BY t.name, c.column_id;
