@echo %time%
for %%G in (*.sql) do (
 sqlcmd /S AVSASRVDB /d MUNDIAL_ESA_MIGRA -U sa -P s3cadm$1 -i"%%G"
@echo %time%
)