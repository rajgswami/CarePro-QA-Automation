@parallel=false
Feature: Ready to use javascript functions for generic use

@common @ignore @Base
Scenario: Javascript Functions
    
    # Below function selects value from dropdown (select dropdown) with change event
    # Only work for "select" dropdown
    * def selectOption =
    """
        function(x, y, z = "undefined"){
            if(z === "undefined" ){
                select(x,y).script("_.dispatchEvent(new Event('change', { bubbles: true}))")
            }
            else{
                Ele(x,y).select(z).script("_.dispatchEvent(new Event('change', { bubbles: true}))")
            }
            
        }
    """

    # Double click function
    * def doubleClick = 
    """
        function(x, y = "undefined" ){
            if(y === "undefined" ){
                click(x).script("_.dispatchEvent(new Event('dblclick', { bubbles: true}))")
            }
            else{
                Ele(x,y).click().script("_.dispatchEvent(new Event('dblclick', { bubbles: true}))")
            }
            
        }
    """