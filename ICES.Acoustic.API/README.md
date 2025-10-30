## 🧭 README.md

```markdown
# ICES Acoustic/Biotic File Submission and Validation

This repository provides an **R script** for uploading, validating, and downloading **Acoustic** or **Biotic** dataset files via the [ICES Acoustic API](https://acoustic.ices.dk).

---

## 📁 Files

```

├── ices_submit_validate_xml.R     # Main R script
└── README.md                      # Documentation

````

---

## ⚙️ Requirements

- **R ≥ 4.0**
- R package:
  ```r
  install.packages("httr")
````

---

## 🚀 Usage

### 1️⃣ Get JWT Token

1. Open [https://acoustic.ices.dk/account/GetApiToken](https://acoustic.ices.dk/account/GetApiToken)
2. Sign in with your **ICES Azure AD** account.
3. Copy the **JWT token** shown after login.

---

### 2️⃣ Run Script

Run in terminal or RStudio:

```bash
Rscript ices_submit_validate_xml.R
```

Then follow prompts to:

* Paste your JWT token
* Upload your CSV file
* Trigger validation
* Fetch the validation report
* Download the validated XML (`validated.xml`)

---

## 🧩 API Workflow

| Step | Action        | Method  | Endpoint                                                      |
| ---- | ------------- | ------- | ------------------------------------------------------------- |
| 1    | Get Token     | Browser | `/account/GetApiToken`                                        |
| 2    | Submit File   | POST    | `/services/Submit`                                            |
| 3    | Validate File | POST    | `/services/Validate`                                          |
| 4    | Get Report    | GET     | `/services/Submit/GetValidationReport`                        |
| 5    | Download XML  | GET     | `/services/Submit/GetValidatedXMLFile/<fileId>/<datasetType>` |

---

## 💡 Example cURL

```bash
# Submit
curl -X POST "https://acoustic.ices.dk/services/Submit?datasetType=Acoustic" \
  -H "Authorization: Bearer <your_token>" \
  -F "fileToUpload=@Acoustic3.csv"

# Validate
curl -X POST "https://acoustic.ices.dk/services/Validate?fileId=<fileId>&datasetType=Acoustic" \
  -H "Authorization: Bearer <your_token>"

# Download XML
curl -L "https://acoustic.ices.dk/services/Submit/GetValidatedXMLFile/<fileId>/Acoustic" \
  -H "Authorization: Bearer <your_token>" \
  -o validated.xml
```

---

