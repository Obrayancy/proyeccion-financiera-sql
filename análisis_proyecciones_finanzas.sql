use EmpresaDB

create table Proyecciones (
Mes varchar(20),
Ingresos decimal(10,2),
Costos decimal(10,2))

insert into Proyecciones values
('Enero', 10000, 6000),
('Febrero', 12000, 7000),
('Marzo', 14000, 8000),
('Abril', 16000, 9000)

-- calculando la utilidad
select
Mes, Ingresos, Costos, (Ingresos - Costos) as Utilidad from Proyecciones

-- calculando crecimiento %
 select
 Mes, Ingresos, Lag(Ingresos) over(order by case Mes when 'Enero' then 1
                                                     when 'Febrero' then 2
													 when 'Marzo' then 3
													 when 'Abril' then 4
													 end) as IngresoAnterior, round((Ingresos - Lag(Ingresos) over ( order by case Mes when 'Enero' then 1
													                                                                                   when 'Febrero' then 2
																																	   when 'Marzo' then 3
																																	   when 'Abril' then 4
																																	   end )) *100.0 / Lag (Ingresos) over ( order by case Mes when 'Enero' then 1
																																	                                                           when 'Febrero' then 2
																																															   when 'Marzo' then 3
																																															   when 'Abril' then 4
																																															   end ), 2) as Crecimiento from Proyecciones

				-- analisis de tendencia
				select
				Mes, Ingresos, Lag(Ingresos) over(order by case Mes when 'Enero' then 1
				                                                    when 'Febrero' then 2
																	when 'Marzo' then 3
																	when 'Abril' then 4
																	end ) as Anterior, Ingresos - lag(Ingresos) over (order by case Mes when 'Enero' then 1
																	                                                                     when 'Febrero' then 2
																																		 when 'Marzo' then 3
																																		 when 'Abril' then 4
																																		 end) as Diferencia from Proyecciones

-- Porcentaje de ingresos y costos
select 
Mes, Costos *100.0 / Ingresos as PorcentajeCostos from Proyecciones



-- Margen bruto vs utilidad
select
Mes, (Ingresos - Costos) as MargenBruto, (Ingresos - Costos - 2000) as UtilidadSimulada from Proyecciones

-- ranking
select top 1* from Proyecciones order by Ingresos desc
select Mes, Ingresos from Proyecciones order by Ingresos desc




