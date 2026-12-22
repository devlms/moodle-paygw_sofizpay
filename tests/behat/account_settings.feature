@paygw @paygw_sofizpay @javascript
Feature: Set up SofizPay in a payment account
  In order to take course payments through SofizPay
  As an administrator
  I enter the merchant account that payments are checked against

  Background:
    Given the following "core_payment > payment accounts" exist:
      | name     |
      | Account1 |
    And the following config values are set as admin:
      | paygw_plugins_sortorder | paypal,sofizpay |
    And I log in as "admin"
    And I navigate to "Payments > Payment accounts" in site administration
    And I click on "SofizPay" "link" in the "Account1" "table_row"

  @accessibility
  Scenario: The merchant account is saved when it is complete
    Given the page should meet accessibility standards
    When I set the following fields to these values:
      | Merchant account | GSHORT |
      | Enable           | 1      |
    And I press "Save changes"
    Then I should see "Enter your SofizPay merchant account"
    And I set the field "Merchant account" to "GABCDEFGHIJKLMNOPQRSTUVWXYZ234567ABCDEFGHIJKLMNOPQRSTUVW"
    And I press "Save changes"
    And I should see "SofizPay" in the "Account1" "table_row"
    And I should not see "Enter your SofizPay merchant account"
