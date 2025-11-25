describe('PetClinic API - Get all pets', () => {
  it('should return a list of pets with status 200', () => {
    cy.request({
      method: 'GET',
      url: 'http://localhost:8080/petclinic/api/pets',
      failOnStatusCode: false
    }).then((response) => {
      expect(response.status).to.eq(200);
      expect(response.body).to.be.an('array');
      if (response.body.length > 0) {
        const pet = response.body[0];
        expect(pet).to.have.all.keys('id', 'name', 'birthDate', 'type', 'owner');
        expect(pet.type).to.have.all.keys('id', 'name');
        expect(pet.owner).to.have.all.keys('id', 'firstName', 'lastName', 'address', 'city', 'telephone');
      }
    });
  });
});
