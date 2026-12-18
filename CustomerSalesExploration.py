import pyodbc
import pandas as pd
import seaborn as sns
import matplotlib.pyplot as plt

connection = pyodbc.connect(
    "DRIVER={ODBC Driver 18 for SQL Server};"
    "SERVER= DARA\\SQLEXPRESS;;"
    "DATABASE=SQL exercises;"
    "Trusted_Connection=yes;"
    "Encrypt=no;"
)

qry = """
with yearlyrevenue as(
SELECT sum(ord.linetotal) as totalrevenue, year(cu.orderdate) as salesyear
FROM dbo.orderline as ord
JOIN dbo.custorder cu ON ord.orderno = cu.orderno
GROUP BY year(cu.orderdate))

SELECT currentyear.salesyear as currentyear, 
        round(currentyear.totalrevenue - previousyear.totalrevenue, 2) as revenuechange,
        round((((currentyear.totalrevenue - previousyear.totalrevenue) / NULLIF(previousyear.totalrevenue, 0)) * 100.0), 2) as percentrevenuechange,
        currentyear.totalrevenue as totalrevenueinyear
from yearlyrevenue as currentyear 
left join yearlyrevenue as previousyear 
on previousyear.salesyear = currentyear.salesyear - 1
order by currentyear.salesyear
"""
df = pd.read_sql(qry, connection)
print(df.head())

sns.catplot(x = "currentyear", y = "totalrevenueinyear", data = df, kind = "bar")
plt.show()

qry2 = """
select sum(ord.linetotal), year(cu.orderdata)
from dbo.orderline as ord 
where month(cu.orderdata) >= "01"
and day(cu.orderdata) >= "01"
and month(cu.orderdata <= "3112"
"""

