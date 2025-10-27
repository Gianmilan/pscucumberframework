Feature: Product Checkout
  As a customer
  I want to purchase items from my cart
  So that I can receive the products I need

  Background:
    Given I am logged in as a customer
    And I am on the inventory page

  Scenario: Successfully complete checkout with a single item
    Given I have added "Sauce Labs Backpack" to my cart
    When I proceed to checkout
    And I provide shipping details:
      | First Name | Last Name | Zip Code |
      | John       | Doe       | 12345    |
    And I confirm my order details
    Then the order should be successfully placed
    And I should see a confirmation message "Thank you for your order!"
    And my cart should be empty

  Scenario: Successfully complete checkout with multiple items
    Given I have added the following items to my cart:
      | Product Name            |
      | Sauce Labs Backpack     |
      | Sauce Labs Bike Light   |
      | Sauce Labs Bolt T-Shirt |
    When I proceed to checkout
    And I provide shipping details:
      | First Name | Last Name | Zip Code |
      | Jane       | Smith     | 67890    |
    And I confirm my order details
    Then the order should be successfully placed
    And my cart should be empty
    And the order confirmation should include 3 items

  Scenario: Checkout flow preserves item details
    Given I have added "Sauce Labs Onesie" priced at "$7.99" to my cart
    When I proceed to checkout
    Then the checkout overview should display:
      | Item Name         | Price |
      | Sauce Labs Onesie | $7.99 |
    When I provide shipping details:
      | First Name | Last Name | Zip Code |
      | Alice      | Johnson   | 54321    |
    And I confirm my order details
    Then the order should be successfully placed

  Scenario: Cannot checkout with empty cart
    Given my cart is empty
    When I attempt to navigate to checkout
    Then I should remain on the cart page
    And I should see a message "Your cart is empty"

  Scenario Outline: Checkout requires all mandatory shipping fields
    Given I have added "Sauce Labs Backpack" to my cart
    When I proceed to checkout
    And I provide incomplete shipping details:
      | First Name   | Last Name   | Zip Code   |
      | <first_name> | <last_name> | <zip_code> |
    And I attempt to continue to order review
    Then I should see an error message
    And I should remain on the shipping information page

    Examples:
      | first_name | last_name | zip_code | scenario           |
      |            | Doe       | 12345    | Missing first name |
      | John       |           | 12345    | Missing last name  |
      | John       | Doe       |          | Missing zip code   |
      |            |           |          | All fields empty   |