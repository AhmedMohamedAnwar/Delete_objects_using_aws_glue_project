import sys
from awsglue.transforms import *
from awsglue.utils import getResolvedOptions
from pyspark.context import SparkContext
from awsglue.context import GlueContext
from awsglue.job import Job
 
args  = getResolvedOptions(sys.argv, ["JOB_NAME"])
sc    = SparkContext()
glueContext = GlueContext(sc)
spark = glueContext.spark_session
job   = Job(glueContext)
job.init(args["JOB_NAME"], args)
 
 
glueContext.purge_s3_path("s3://bucket-to-delete-anwar63/",
                          {"retentionPeriod": 0, 
                           "excludeStorageClasses": ["STANDARD_IA"],
                           "manifestFilePath": "s3://bucketmanifest/"}
                          )
 
job.commit()