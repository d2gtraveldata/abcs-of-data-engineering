# Databricks notebook source
# MAGIC %md
# MAGIC # Step 2 — Working in Databricks
# MAGIC This notebook belongs to **Chapter 1**. It shows Python, SQL and Markdown cells side by side.

# COMMAND ----------

# c01_s02_notebook_basics · cell 2a.4
print("Hello from Data2Gear Travel")
display(spark.table("samples.wanderbricks.destinations").limit(5))

# COMMAND ----------

# MAGIC %sql
# MAGIC -- c01_s02_notebook_basics · cell 2a.5
# MAGIC SELECT * FROM samples.wanderbricks.destinations LIMIT 5;

# COMMAND ----------

# c01_s02_notebook_basics · cell 2b.1
dbutils.widgets.text("table_name", "bookings", "Table name")

# COMMAND ----------

# c01_s02_notebook_basics · cell 2b.2
table_name = dbutils.widgets.get("table_name")
row_count = spark.table(f"samples.wanderbricks.{table_name}").count()
print(f"Rows in {table_name}: {row_count:,}")

# COMMAND ----------

# c01_s02_notebook_basics · cell 2b.4
dbutils.help()

# COMMAND ----------

# c01_s02_notebook_basics · cell 2c.1
from databricks.sdk import WorkspaceClient
w = WorkspaceClient()
wh = [x for x in w.warehouses.list() if x.enable_serverless_compute][0]
print(wh.name, "| auto-stop now:", wh.auto_stop_mins, "min")
