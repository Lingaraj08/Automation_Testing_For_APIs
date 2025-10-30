*** Settings ***
Library    RequestsLibrary

*** Variables ***
${BASE_URL}    https://reqres.in/api
${API_KEY}     reqres-free-v1
${HEADERS}     {"x-api-key": "${API_KEY}", "Content-Type": "application/json"}

*** Test Cases ***
Create User With Valid Data
    [Documentation]    Verify creating a new user with valid data
    Create Session    reqres    ${BASE_URL}    headers=${HEADERS}
    ${data}=    Create Dictionary    name=John    job=Engineer
    ${response}=    POST On Session    reqres    /users    json=${data}
    Log To Console    ${response.status_code}
    Log To Console    ${response.text}
    Should Be Equal As Integers    ${response.status_code}    201

Create User With Missing Fields
    [Documentation]    Verify creating a user with missing fields still gives valid response
    Create Session    reqres    ${BASE_URL}    headers=${HEADERS}
    ${data}=    Create Dictionary    name=    job=
    ${response}=    POST On Session    reqres    /users    json=${data}
    Log To Console    ${response.status_code}
    Log To Console    ${response.text}
    Should Be Equal As Integers    ${response.status_code}    201

Create User With Invalid Data Type
    [Documentation]    Verify how API behaves when data types are incorrect
    Create Session    reqres    ${BASE_URL}    headers=${HEADERS}
    ${data}=    Create Dictionary    name=12345    job=True
    ${response}=    POST On Session    reqres    /users    json=${data}
    Log To Console    ${response.status_code}
    Log To Console    ${response.text}
    Should Be True    ${response.status_code} == 400 or ${response.status_code} == 201
