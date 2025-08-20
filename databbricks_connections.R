library(sparklyr)
library(pysparklyr)

library(usethis)
options(sparklyr.log.console = TRUE)

usethis::edit_r_environ()

# Use an all purpose cluster
sc <- sparklyr::spark_connect(
  cluster_id = "0811-162454-fjtu8wj2",
  method = "databricks_connect", 
  version = "17.1"
)

# Set the database where the table is located
database_name <- "shared_external_volume"

# Use spark_read_table() function to read the table
data_tbl <- spark_read_table(sc, in_database(database_name, "gentoo.csv"))


# Use serverless cluster -

sc <- spark_connect(
  serverless = TRUE,
  method = "databricks_connect", 
  version = "15.4"
)
