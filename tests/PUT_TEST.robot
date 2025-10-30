*** Settings ***
Library    RequestsLibrary

*** Variables ***
${BASE_URL}    https://reqres.in/api
${API_KEY}     reqres-free-v1
${HEADERS}     {"x-api-key": "${API_KEY}", "Content-Type": "application/json"}

*** Test Cases ***
Update Existing User Successfully
    [Documentation]    Verify that an existing user can be updated with valid data
    Create Session    reqres    ${BASE_URL}    headers=${HEADERS}
    ${data}=    Create Dictionary    name=John Updated    job=Manager
    ${response}=    PUT On Session    reqres    /users/2    json=${data}
    Log To Console    ${response.status_code}
    Log To Console    ${response.text}
    Should Be Equal As Integers    ${response.status_code}    200
    Should Contain    ${response.text}    "Manager"

Update Non-Existing User
    [Documentation]    Verify that updating a non-existing user returns 200 (mock) or 404 (real)
    Create Session    reqres    ${BASE_URL}    headers=${HEADERS}
    ${data}=    Create Dictionary    name=Ghost    job=None
    ${response}=    PUT On Session    reqres    /users/999    json=${data}
    Log To Console    ${response.status_code}
    Should Be True    ${response.status_code} == 404 or ${response.status_code} == 200

Update With Invalid Data
    [Documentation]    Verify that invalid data returns 400 Bad Request or similar
    Create Session    reqres    ${BASE_URL}    headers=${HEADERS}
    ${invalid_data}=    Set Variable    {"name": 12345, "job": True}
    ${response}=    PUT On Session    reqres    /users/2    data=${invalid_data}    expected_status=400
    Log To Console    ${response.status_code}
    Should Be Equal As Integers    ${response.status_code}    400
