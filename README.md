This project is for demonstrating different ways in which you can navigate through an app.
It is not just limited to the actual navigation component, but the different ways/use cases in which you want to display or 'go to a screen' and 'pass on your data source'
.....
Requirements of sample problem statement:
1. Screen 1 (Home Page), Screen 2 (Product Details), Screen 3 (Order Placed)
2. Screen 1 shows a list of products, tapping any of them takes you to screen 2
3. Screen 2 lets you increment/decrement product count
4. This should reflect in the screen 2 as well as in the list of screen 1
5. On tapping Place order in screen 2, Screen 3 should open
.....
.....
List of approaches used - 
.....
1. Method 1: Singleton for data source + Normal Navigation view (with Navigation Links for presenting screen)
2. Method 2: Passing data source as an Environment Object + Normal Navigation view
3. Method 3: Using the correct property wrappers without keeping data source globally + Normal Navigation view
4. Method 4: Using bindings to be able to manipulate data stored elsehwere (only works for value types, as reference types don't require bindings to be mutable)
5. Method 5: Using publisher-subscriber method to observe value change over time
6. Method 6: Using a custom AppRouter to separate routing functionality inside the app - Using Navigation Stack
7. Method 7: Sheets - Using 'sheets' to present a screen
.....
(More approaches to be added)
