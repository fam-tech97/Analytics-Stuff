-- ============================================================
-- High-Value Active SaaS Subscriptions
-- ============================================================

-- PROBLEMA
--
-- El equipo de ventas quiere una lista urgente de usuarios que tengan un plan activo y que paguen 1500 dolares o mas
-- para ofrecer una mejora del plan de subscripción. Que el resultado sea ordenado por cantidad que pagan y, en el caso de que haya empate, ordenar por nombre de compañía.
--
-- Teniendo en cuenta que las columnas que tenemos nos dan todos los datos necesarios, aqui solo hay que usar un par de condiciones.
-- Una es que el plan de susbscripción sea activo y el otro es que paguen 1500 dolares o mas.

-- ============================================================
-- SOLUCIÓN
-- ============================================================

SELECT
    subscription_id,
    company_name,
    plan_tier,
    monthly_amount as mrr
FROM subscriptions
    where status = 'active'
    and monthly_amount >= 1500
order by monthly_amount desc, company_name asc


-- ¿Qué está detectando este resultado?
--
-- Identifica las empresas que tienen una suscripción activa y cuyo
-- MRR es igual o superior a 1.500 dólares.
--
-- Proporciona al equipo de ventas un listado de posibles clientes
-- para ofrecerles un cambio a un contrato anual.
--
-- ¿Qué no puedo saber con esto?
--
-- No sabemos cuánto tiempo llevan siendo clientes ni cuándo vence
-- su contrato actual.
--
-- Tampoco sabemos si tienen intención de contratar un plan anual
-- o si realmente les resultaría beneficioso.
--
-- ============================================================
-- ENFOQUE DE NEGOCIO
-- ============================================================
--
-- El equipo de ventas quiere identificar clientes empresariales
-- con suscripciones activas y un MRR elevado para ofrecerles
-- la posibilidad de cambiar a un contrato anual.
--
-- Esta segmentación permite identificar posibles oportunidades
-- comerciales, aunque cumplir los criterios de MRR y estado activo
-- no garantiza que todos los clientes estén interesados en el cambio.
--
-- ============================================================
-- PREGUNTAS ADICIONALES
-- ============================================================
--
-- 1. ¿Qué tipo de plan concentra más clientes que cumplen
--    los requisitos?
--
-- 2. ¿Cuál es el MRR medio de estos clientes?
--
-- 3. ¿Qué clientes están próximos a renovar su contrato y podrían
--    ser candidatos a una oferta anual?
--    (Necesitaríamos información adicional.)
--
-- ============================================================
-- QUÉ APRENDÍ
-- ============================================================
--
-- * Utilizar WHERE para filtrar registros mediante varias
--   condiciones combinadas con AND.
--
-- * Una segmentación permite identificar un grupo de clientes
--   que cumple determinados criterios, pero no garantiza que
--   todos tengan el mismo comportamiento o interés comercial.
--
-- * Cumplir los criterios de una oportunidad comercial no significa
--   necesariamente que el cliente vaya a aceptar una oferta.