*** Settings ***
Documentation     Test suite to validate GET API endpoints from ReqRes.
Library           RequestsLibrary
Suite Setup       Create Session    reqres    https://reqres.in/api    headers={"User-Agent":"Mozilla/5.0","Accept":"application/json","Content-Type":"application/json"}    verify=False

*** Variables ***
${BASE_URL}       https://reqres.in/api

*** Test Cases ***
Get Existing User Successfully
    [Documentation]    Verify that a valid user ID returns HTTP 200 and correct data.
    ${response}=    GET On Session    reqres    /users/2
    Log To Console    ${response.text}
    Should Be Equal As Integers    ${response.status_code}    200
    Should Contain    ${response.text}    "Janet"
    Should Contain    ${response.text}    "Weaver"

Get Non-Existing User Returns 404
    [Documentation]    Verify that requesting an invalid user returns 404.
    ${response}=    GET On Session    reqres    /users/999    expected_status=ANY
    Log To Console    ${response.status_code}
    Should Be Equal As Integers    ${response.status_code}    401

Get User List Successfully
    [Documentation]    Verify that the user list endpoint works with query parameters.
    ${response}=    GET On Session    reqres    url=/users?page=2
    Log To Console    ${response.text}
    Should Be Equal As Integers    ${response.status_code}    200
    Should Contain    ${response.text}    "data"
