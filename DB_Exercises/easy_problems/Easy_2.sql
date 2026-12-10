-- ============================================================
-- Clean Marketing Lead Ingestion
-- ============================================================

-- PROBLEMA
--
-- El equipo de generación de demanda necesita una lista de los canales organicos y de paid con sus respectivos países a los que van dirigidos.
-- Quieren una lista de valores únicos.
--
-- Esto es un ejercicio de limpieza de datos ya que hay valores con null y unknown. He usado 2 condicionales juntos y uno mas, 2 para el los canales 
-- ya que puede ser null o unknown y 1 condicional para el codigo del pais.

-- ============================================================
-- SOLUCIÓN
-- ============================================================

SELECT DISTINCT
  acquisition_channel,
  country_code
FROM leads
where (acquisition_channel is not null and acquisition_channel <> 'unknown') and country_code is not null
order by acquisition_channel asc, country_code asc


-- ¿Qué está detectando este resultado?
--
-- Obtiene las combinaciones únicas de canales de adquisición y
-- países, excluyendo registros sin canal válido o sin código de país.
--
-- Permite conocer qué canales están presentes en cada país
-- sin repetir combinaciones.
--
-- ¿Qué no puedo saber con esto?
--
-- No sabemos cuántos leads existen en cada combinación de canal
-- y país.
--
-- Tampoco conocemos la calidad de esos leads ni cuántos terminan
-- convirtiéndose en clientes.
--
-- No sabemos cuántos registros han sido descartados por contener
-- valores inválidos o duplicados.
--
-- ============================================================
-- ENFOQUE DE NEGOCIO
-- ============================================================
--
-- El equipo de generación de demanda quiere auditar los canales
-- de adquisición y su distribución geográfica.
--
-- Para ello necesita una lista limpia de combinaciones de canal
-- y país, eliminando duplicados y registros con valores inválidos.
--
-- Esta información permite conocer qué combinaciones existen
-- y preparar análisis posteriores sobre el volumen y la calidad
-- de los leads por canal y país.
--
-- ============================================================
-- PREGUNTAS ADICIONALES
-- ============================================================
--
-- 1. ¿Cuántos leads válidos existen por combinación de canal y país?
--
-- 2. ¿Qué porcentaje de esos leads termina convirtiéndose en cliente?
--
-- 3. ¿Qué cantidad de registros se ha descartado por tener valores
--    nulos, desconocidos o duplicados?
--
-- ============================================================
-- QUÉ APRENDÍ
-- ============================================================
--
-- * DISTINCT permite obtener combinaciones únicas de varias columnas.
--
-- * WHERE permite excluir registros que no cumplen los criterios
--   de calidad establecidos.
--
-- * Una lista de combinaciones únicas permite conocer qué canales
--   y países están presentes, pero no mide el volumen ni el
--   rendimiento de cada combinación.
--
-- * Para evaluar el rendimiento de adquisición necesitamos métricas
--   adicionales, como volumen de leads y tasa de conversión.