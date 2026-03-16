set nocount on
GO
declare @startDate datetime,
@endDate datetime;

select @startDate = '20190101',
@endDate = '20220908';
-- select @sDate StartDate,@eDate EndDate
;with myCTE as
(
select 1 as ROWNO,@startDate StartDate,'W - '+convert(varchar(2),
DATEPART( wk, @startDate))+' / D ('+convert(varchar(2),@startDate,106)+')' as 'WeekNumber'
union all
select ROWNO+1 ,dateadd(month, 1, StartDate) ,
'W - '+convert(varchar(2),DATEPART( wk, StartDate))+' / D ('+convert(varchar(2),
dateadd(DAY, 1, StartDate),106)+')' as 'WeekNumber'
FROM myCTE
WHERE dateadd(DAY, 1, StartDate)<= @endDate
)
select ROWNO,dateadd(day,-1,StartDate) as StartDate 
into #Periodos 
from myCTE;



declare @i int,@fec_hasta date

set @i=1;

while @i<= (select count(*) from #Periodos)
begin

	select @fec_hasta=StartDate from 
	#Periodos where ROWNO=@i;

	select @fec_hasta
	--print @fec_hasta
	exec polizas_vigentes_migracion @fec_hasta, 0, 0, 0
	

	set @i=@i+1;
	
end
--
drop table #Periodos

