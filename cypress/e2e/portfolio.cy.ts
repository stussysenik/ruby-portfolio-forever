describe('Portfolio E2E', () => {
  it('loads the homepage with embedded works', () => {
    cy.visit('/')
    cy.title().should('include', 'Stüssy Senik')
    cy.get('iframe').should('have.length', 6)
    cy.contains('Selected Works')
  })

  it('navigates to Works page with embeds', () => {
    cy.visit('/works')
    cy.contains('Works')
    cy.get('article').should('have.length.at.least', 1)
    cy.get('iframe').should('have.length.at.least', 1)
  })

  it('opens a work detail page with full embed', () => {
    cy.visit('/works')
    cy.get('article').first().within(() => {
      cy.get('h3').click()
    })
    cy.url().should('match', /\/works\/\d+/)
    cy.get('iframe').should('be.visible')
  })

  it('navigates through main pages', () => {
    cy.visit('/')
    cy.get('nav').contains('Works').click()
    cy.url().should('include', '/works')
    cy.get('nav').contains('CV').click()
    cy.url().should('include', '/cv')
    cy.get('nav').contains('Process').click()
    cy.url().should('include', '/process')
    cy.get('nav').contains('Blog').click()
    cy.url().should('include', '/blog')
    cy.get('nav').contains('Hire').click()
    cy.url().should('include', '/hire')
  })

  it('admin dashboard loads', () => {
    cy.visit('/admin')
    cy.contains('Dashboard')
    cy.contains('Manage Works')
  })
})
