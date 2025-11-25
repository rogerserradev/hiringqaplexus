Feature: Pet Types API Tests

  Background:
    * url baseUrl + '/api/pets'
    * configure headers = headers

  @create-pet
  Scenario: Add a new pet and retrieve it successfully

    * def newPet =
      """
      {
        "name": "Scooby Doo",
        "birthDate": "1969-09-13",
        "type": {
          "id": 2,
          "name": "dog"
        },
        "owner": {
          "id": 2,
          "firstName": "Betty",
          "lastName": "Davis",
          "address": "638 Cardinal Ave.",
          "city": "Sun Prairie",
          "telephone": "6085551749"
        }
      }
      """

    Given request newPet
    When method post
    Then status 201
    And match response.name == "Scooby Doo"
    And match response.type.name == "dog"
    And match response.owner.id == 2

    * def createdId = response.id

    Given path createdId
    When method get
    Then status 200
    And match response.id == createdId
    And match response.name == "Scooby Doo"