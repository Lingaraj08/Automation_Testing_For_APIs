# 🧪 API Automation Testing using Robot Framework

## 📘 Overview
This project is an **API Automation Testing Assignment** developed using the **Robot Framework** to validate RESTful API endpoints (GET, POST, PUT) from the public testing API [ReqRes](https://reqres.in).

The goal was to automate functional and negative test scenarios for multiple API endpoints, ensure correct request handling, and validate authentication and response codes.  

---

## 🎯 Objectives
- Automate API testing using Robot Framework.  
- Test at least **three HTTP methods:** GET, POST, and PUT.  
- Cover **positive and negative scenarios** for each API.  
- Maintain **clean and readable code** with clear documentation.  
- Generate **detailed reports** showing test execution results.

---

## ⚙️ Setup Process

### 1️⃣ Environment Setup
```bash
# Create project folder
mkdir Automation_Testing_For_APIs
cd automation_testing_for_apis

# Create virtual environment
py -3 -m venv venv

# Activate the environment
venv\Scripts\activate

pip install robotframework
pip install robotframework-requests

${API_KEY}     reqres-free-v1
${HEADERS}     {"x-api-key": "${API_KEY}", "Content-Type": "application/json"}

Automation_Testing_For_APIs/
│
├── tests/
│   ├── GET_TEST.robot      # Contains GET API test cases
│   ├── POST_TEST.robot     # Contains POST API test cases
│   └── PUT_TEST.robot      # Contains PUT API test cases
│
├── venv/                   # Virtual environment
└── README.md

# Run all tests:
robot tests/

# Run a specific suite:
robot tests/GET_TEST.robot
robot tests/POST_TEST.robot
robot tests/PUT_TEST.robot

# 🧾 Reports Generated:
# After every execution, Robot Framework generates:
report.html # Summary of all test results
log.html # Detailed step-by-step log
output.xml # Raw machine-readable results

# Sample Output:
==============================================================================
Tests                                                                 | PASS |
9 tests, 9 passed, 0 failed
==============================================================================
Output:  C:\Users\lingr\automation_testing_for_apis\output.xml
Log:     C:\Users\lingr\automation_testing_for_apis\log.html
Report:  C:\Users\lingr\automation_testing_for_apis\report.html