library(httr)

# --- Endpoints ---
token_url   <- "https://acoustic.ices.dk/account/GetApiToken"
submit_url  <- "https://acoustic.ices.dk/services/Submit"
validate_url<- "https://acoustic.ices.dk/services/Validate"
report_url  <- "https://acoustic.ices.dk/services/Submit/GetValidationReport"

# --- Inputs ---
email       <- "ihtsham.minhas@ices.dk"
file_path   <- "D:/test/Acoustic3.csv"
datasetType <- "Acoustic"

# --- Get JWT via Azure AD interactive login ---
utils::browseURL(token_url)
jwt <- trimws(readline("After login, paste the JWT token here: "))
auth <- add_headers(Authorization = paste("Bearer", jwt))

# --- Submit file ---
submit_params <- list(email = email, datasetType = datasetType)
submit_files  <- list(fileToUpload = upload_file(file_path))

submit_response <- POST(submit_url, query = submit_params, body = submit_files, encode = "multipart", auth)
fileId <- trimws(content(submit_response, as = "text", encoding = "UTF-8"))
cat("fileId:", fileId, "\n")

# --- Validate file ---
validate_params <- list(fileId = fileId, datasetType = datasetType)
validate_response <- POST(validate_url, query = validate_params, auth)
cat("Validate response:", content(validate_response, as = "text", encoding = "UTF-8"), "\n")

# --- Get validation report ---
report_params <- list(fileId = fileId, datasetType = datasetType)
report_response <- GET(report_url, query = report_params, auth)
cat("Validation report:\n", content(report_response, as = "text", encoding = "UTF-8"), "\n")

# --- (Optional) Download validated XML ---
xml_url <- paste0("https://acoustic.ices.dk/services/Submit/GetValidatedXMLFile/", fileId, "/", datasetType)# xml_response <- GET(xml_url, auth)
writeBin(content(xml_response, "raw"), "validated.xml")
cat("Saved: validated.xml\n")
