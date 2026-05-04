*** Settings ***
Library  RequestsLibrary
Library  Collections
Resource  ../api/bearer_token.robot

Test Setup  Get Bearer Token

*** Test Cases ***
Get all addresses

    [Documentation]  get all address
    Create Session  address_session  ${BASE_URL}  verify=False

     ${header}=  Create Dictionary  Authorization=Bearer ${token}

    ${response}=  GET On Session  address_session  /shoppers/${SHOPPER_ID}/address  headers=${header}

    Should Be Equal As Integers  ${response.status_code}  200




Add a new address
    [Documentation]   To Add a new address
    Create Session  address_session  ${BASE_URL}  verify=False
    ${header}=  Create Dictionary  Authorization=Bearer ${token}


    ${payload}=  Create Dictionary
    ...   addressId=26
    ...   buildingInfo=nbc
    ...   city=pune
    ...   country=IN
    ...   landmark=jijiji
    ...   name=heheh
    ...   phone=0000011111
    ...   pincode=432102
    ...   state=Maharashtra
    ...   streetInfo=jain
    ...   type=home

    ${response}=  POST On Session  address_session  /shoppers/${SHOPPER_ID}/address  headers=${header}  json=${payload}

    Should Be Equal As Integers  ${response.status_code}  201
    ${body}=  Set Variable  ${response.json()}
    ${address_id}=  Get From Dictionary    ${body}[data]   addressId
    Set Global Variable   ${ADDRESS_ID}   ${address_id}


Get a particular address by addressId
    [Documentation]  GET ADDRESS BY ADDRESS ID
    Create Session  address_session  ${BASE_URL}  verify=False

    ${header}=  Create Dictionary  Authorization=Bearer ${token}

    ${response}=  GET On Session  address_session  /shoppers/${SHOPPER_ID}/address/${ADDRESS_ID}  headers=${header}

    Should Be Equal As Integers  ${response.status_code}  200



Update an added address
   [Documentation]   Update an added address
    Create Session  address_session  ${BASE_URL}  verify=False
    ${header}=  Create Dictionary  Authorization=Bearer ${token}


    ${payload}=  Create Dictionary
    ...   addressId=26
    ...   buildingInfo=komal
    ...   city=pune
    ...   country=IN
    ...   landmark=jijiji
    ...   name=heheh
    ...   phone=0000011111
    ...   pincode=432102
    ...   state=Maharashtra
    ...   streetInfo=jain
    ...   type=home

    ${response}=  POST On Session  address_session  /shoppers/${SHOPPER_ID}/address  headers=${header}  json=${payload}

    Should Be Equal As Integers  ${response.status_code}  201
    ${body}=  Set Variable  ${response.json()}
    ${address_id}=  Get From Dictionary    ${body}[data]   addressId
    Set Global Variable   ${ADDRESS_ID}   ${address_id}


Delete an address
    Create Session    shopper_session    ${BASE_URL}    verify=False

    ${headers}=  Create Dictionary    Authorization=Bearer ${token}

    ${response}=    DELETE On Session    shopper_session    /shoppers/${SHOPPER_ID}/address/${ADDRESS_ID}    headers=${headers}

    Should Be Equal As Integers    ${response.status_code}    204