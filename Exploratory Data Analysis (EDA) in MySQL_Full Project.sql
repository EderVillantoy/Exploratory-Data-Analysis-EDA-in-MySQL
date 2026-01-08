-- Análisis Exploratorio de Datos
SELECT *
FROM layoffs_staging2;
-- La cantidad maxima de despedidos en una empresa y que porcentaje representa
SELECT MAX(total_laid_off), MAX(percentage_laid_off)
FROM layoffs_staging2;
-- Cuantas empresas han despedido el 100% de sus empleados
SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off = 1;
-- Cuantas empresas han despedido el 100% de sus empleados y ordenamos en orden descendente la cantidad de empleados despedidos
SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off = 1
ORDER BY total_laid_off DESC;
-- Cuantas empresas han despedido el 100% de sus empleados y ordenamos en orden descendente la cantidad de fondos recaudados
SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off = 1
ORDER BY funds_raised_millions DESC;
-- Identificar la suma de total de empleados despedidos, agrupado por compañia, demanera descendente
SELECT company, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company
ORDER BY 2 DESC;
-- Identificaremos la fecha mas antigua y la fecha mas reciente, para poder determinar que pudo haber pasado para que hayan muchos despidos
SELECT MIN(`date`), MAX(`date`)
FROM layoffs_staging2;
-- Identificar la suma de total de empleados despedidos, agrupado por el tipo de industria o sector, demanera descendente
SELECT industry, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY industry
ORDER BY 2 DESC;
-- Identificar la suma de total de empleados despedidos, agrupado por el país, demanera descendente
SELECT country, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY country
ORDER BY 2 DESC;
-- Identificar la suma de total de empleados despedidos, agrupado por años demanera descendente 
SELECT YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY YEAR(`date`)
ORDER BY 1 DESC;
-- Identificaremos el total acumulado de despidos por mes y año
SELECT SUBSTRING(`date`,1,7) AS `Month`, SUM(total_laid_off)
FROM layoffs_staging2
WHERE SUBSTRING(`date`,1,7) IS NOT NULL
GROUP BY `Month`
ORDER BY 1 ASC;
-- Identificaremos la suma acumulada por año y mes del total de empleados despedidos usando CTE
WITH Suma_Acumulada AS
(
SELECT SUBSTRING(`date`,1,7) AS `Month`, SUM(total_laid_off) AS total_off
FROM layoffs_staging2
WHERE SUBSTRING(`date`,1,7) IS NOT NULL
GROUP BY `Month`
ORDER BY 1 ASC
)
SELECT `Month`, total_off, SUM(total_off) 
OVER(ORDER BY `Month`) AS suma_acumulada
FROM Suma_Acumulada;
-- Identificaremos la cantidad de empleados despedidos, por año y por empresa.
SELECT company,YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company, YEAR(`date`)
ORDER BY 3 DESC;
-- usando CTE para un filtro mas detallado
WITH Año_Compañia (empresa, años, total_despedidos) AS
(
SELECT company,YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company, YEAR(`date`)
), Ranking_Compañia_Año AS
(
SELECT *, DENSE_RANK() OVER(PARTITION BY años ORDER BY total_despedidos DESC) AS Ranking
FROM Año_Compañia
WHERE años IS NOT NULL
)
SELECT *
FROM Ranking_Compañia_Año
WHERE Ranking <= 5