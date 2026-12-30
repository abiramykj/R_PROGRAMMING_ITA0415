# TASK 1: PLATFORM ENQUIRY AND DATA ARCHITECTURE BLUEPRINT

# 1. Platform enquiry
platform_enquiry <- data.frame(
  question = c(
    "Which farms are registered?",
    "How many fields does each farm contain?",
    "Which crop is cultivated in each field?",
    "What are the latest soil moisture and temperature readings?",
    "Which fields require irrigation?"
  ),
  required_data = c(
    "Farm details",
    "Farm ID and field details",
    "Field ID and crop details",
    "Sensor readings",
    "Soil moisture readings"
  ),
  expected_output = c(
    "Farm list",
    "Farm-wise field count",
    "Field-wise crop report",
    "Sensor monitoring report",
    "Irrigation alert"
  ),
  stringsAsFactors = FALSE
)

cat("PLATFORM ENQUIRY\n")
print(platform_enquiry)

# 2. Data architecture blueprint
data_architecture <- data.frame(
  layer = c(
    "Data Collection",
    "Data Input",
    "Data Validation",
    "Data Storage",
    "Data Processing",
    "Data Analysis",
    "Report Generation"
  ),
  description = c(
    "Collect data from farms, fields and sensors",
    "Enter farmer details and receive sensor readings",
    "Check missing values, data types and valid ranges",
    "Store farm, field, crop and sensor information",
    "Clean, organize and combine the data",
    "Calculate crop and field statistics",
    "Display reports, summaries and alerts"
  ),
  example = c(
    "Soil moisture sensor and temperature sensor",
    "Manual entry or CSV upload",
    "Check field area is greater than zero",
    "R data frames",
    "Merge farm and field tables",
    "Calculate average soil moisture",
    "Farm monitoring report"
  ),
  stringsAsFactors = FALSE
)

cat("\nDATA ARCHITECTURE BLUEPRINT\n")
print(data_architecture)

# 3. Main entities
entities <- data.frame(
  entity = c("Farm", "Field", "Crop", "Sensor", "SensorReading"),
  primary_key = c("farm_id", "field_id", "crop_id", "sensor_id", "reading_id"),
  relationship = c(
    "One farm can contain many fields",
    "Each field belongs to one farm",
    "A crop can be cultivated in many fields",
    "A field can contain many sensors",
    "Each reading belongs to one sensor"
  ),
  stringsAsFactors = FALSE
)

cat("\nDATA ENTITIES\n")
print(entities)

# 4. Data flow
cat("\nDATA FLOW\n")
cat("Sensors / Farmer Input\n")
cat("        |\n")
cat("        v\n")
cat("Data Collection\n")
cat("        |\n")
cat("        v\n")
cat("Data Validation\n")
cat("        |\n")
cat("        v\n")
cat("Data Storage\n")
cat("        |\n")
cat("        v\n")
cat("Data Processing and Analysis\n")
cat("        |\n")
cat("        v\n")
cat("Reports and Alerts\n")

# 5. Export architecture tables
write.csv(platform_enquiry, "task1_platform_enquiry.csv", row.names = FALSE)
write.csv(data_architecture, "task1_data_architecture.csv", row.names = FALSE)
write.csv(entities, "task1_data_entities.csv", row.names = FALSE)

cat("\nTask 1 completed successfully.\n")
