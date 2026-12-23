-- Veritabanındaki tabloların sütunlarını listeler (yalnızca okuma).
-- Yalnızca tablo adı, sütun adı ve tip okur; belge, müşteri veya çalışan kaydı OKUMAZ.
-- Sonucu başlıklarıyla CSV olarak kaydedin.
SELECT c.TABLE_NAME AS tablo, c.COLUMN_NAME AS alan, c.DATA_TYPE AS tip,
       c.CHARACTER_MAXIMUM_LENGTH AS uzunluk, c.ORDINAL_POSITION AS sira
FROM INFORMATION_SCHEMA.COLUMNS c
JOIN INFORMATION_SCHEMA.TABLES t ON t.TABLE_SCHEMA = c.TABLE_SCHEMA AND t.TABLE_NAME = c.TABLE_NAME
WHERE t.TABLE_TYPE = 'BASE TABLE' AND c.TABLE_SCHEMA = 'dbo'
ORDER BY c.TABLE_NAME, c.ORDINAL_POSITION;
