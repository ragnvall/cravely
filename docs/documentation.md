# Project Documentation

Cravely — Your ultimate recipe manager. Create, share, and discover amazing recipes with our easy-to-use platform. 

## Table of Contents
- [Webpages](#webpages)
- [Features](#features)
- [API Endpoints](#api-endpoints)
- [Project Structure](#project-structure)
- [Tech Stack](#tech-stack)

## Webpages
>[!NOTE]
> All users **must** be logged in to add recipes, edit recipes, or add ingredients via the ingredients manager. 

### Landing
The landing homepage leading users to the Recipe Collection, Ingredient Manager, and the Share and Discovery features. The navbar includes the same buttons to these pages, along with an about page and the login / signup authentication. 
> <p align="left">
>     <img src="images/home.png" alt="Image of home landing page" width="800px"/>
> </p>

### Recipes
The recipe page allows you to view a list of the recipes with real-time query results. Provides a JSON response. 
> <p align="left">
>     <img src="images/recipes.png" alt="Image of recipe search page" width="800px"/>
> </p>


### Ingredients
> <p align="left">
>     <img src="images/ingredients.png" alt="Image of ingredients manager page" width="800px"/>
> </p>


### About
> <p align="left">
>     <img src="images/about.png" alt="Image of ingredients manager page" width="800px"/>
> </p>

### Login
> <p align="left">
>     <img src="images/login.png" alt="Image of auth login page" width="800px"/>
> </p>


### Sign Up 
> <p align="left">
>     <img src="images/signup.png" alt="Image of auth sign up page" width="800px"/>
> </p>

## Features
Cravely has many features allowing the customization of their own database of recipes, as well as viewing other users' recipes on the public recipes page.

#### List of available features:
1. Search Recipes by name
2. Add new ingredients
3. Sharing ingredients across users
4. Search Recipes by type
5. Create a new recipe
6. Edit your own authored recipe

> [!IMPORTANT]
> To use features that upload or edit data within the database, you **must** be logged in. 

### Feature 1 — Search Recipes by name
1. Click on the Recipes page in the top navbar
> <p align="left"> <img src="./images/navbar_recipes.png" alt="Navbar with recipes button highlighted" width="400px"/> </p>
2. Click on the search bar labeled *"Search recipes by name..."*
> <p align="left"> <img src="./images/recipes_search_by_name.png" alt="Recipes page, search bar for names highlighted" width="800px"/> </p>
3. Enter the name of your recipe
> <p align="left"> <img src="./images/recipes_search_results_carbonara.png" alt="Recipes page, search result for carbonara" width="800px"/> </p>

----
### Feature 2 — Add new ingredients
1. Click on the Ingredients page in the top navbar
> <p align="left"> <img src="./images/navbar_ingredients.png" alt="Navbar, Ingredients button highlighted" width="400px"/> </p>
2. Below the ingredients search bar, view the section labeled *"Add New Ingredient"*
> <p align="left"> <img src="./images/ingredients_add_new_section.png" alt="Ingredients page, add new ingredient section" width="600px"/> </p>
3. In the form, add the following descriptions of the new ingredient: 
    - Name, Unit Type, Description
4. Select a unit from the drop-down menu
> <p align="left"> <img src="./images/ingredients_unit_dropdown.png" alt="Add Ingredient section, unit dropdown menu" width="400px"/> </p>
5. Click the *"Add Ingredient"* button
> <p align="left"> <img src="./images/button_add_ingredient.png" alt="Add Ingredient button" width="150px"/> </p>


----
### Feature 3 — Sharing ingredients across users
1. Click on the Ingredients page in the top navbar
> <p align="left"> <img src="./images/navbar_ingredients.png" alt="Navbar with ingredients button highlighted" width="400px"/> </p>
2. Scroll down to see the many ingredients uploaded to the public database
> <p align="left"> <img src="./images/ingredients_public_list.png" alt="List of a few recipes in the public forum" width="600px"/> </p>

----
### Feature 4 — Search Recipes by type
1. Click on the Recipes page in the top navbar
> <p align="left"> <img src="./images/navbar_recipes.png" alt="Navbar with recipes button highlighted" width="400px"/> </p>
2. Click on the search bar labeled *"Search recipes by type..."*
> <p align="left"> <img src="./images/recipes_search_by_type.png" alt="Recipes page, search bar for types highlighted" width="800px"/> </p>
3. Enter the type of your recipe
> <p align="left"> <img src="./images/recipes_search_results_type.png" alt="Recipes page, search bar results for vegetarian type of recipes" width="800px"/> </p>



----
### Feature 5 — Create a new recipe
1. Click on the Recipes Page in the top navbar
> <p align="left"> <img src="./images/navbar_recipes.png" alt="Navbar with recipes button highlighted" width="400px"/> </p>
2. Click on the "Create New Recipe" Button
> <p align="left"> <img src="./images/button_create_new_recipe.png" alt="Button for creating a new recipe" width="150px"/> </p>
3. Fill in the form with the correct information:
    - Name, Type, Description, Instructions, Servings
    - Upload an Image
> <p align="left"> <img src="./images/recipes_create_new.png" alt="Form for creating a new ingredient" width="400px"/> </p>
4. Add individual ingredients
> <p align="left"> <img src="./images/recipes_add_egg_ingredient.png" alt="add individual ingredients to the recipe" width="600px"/> </p>
5. Click submit a recipe
> <p align="left"> <img src="./images/button_submit_recipe.png" alt="Button to submit the recipes" width="600px"/> </p>



----
### Feature 6 — Edit your own authored recipe
1. On the recipes page, find your recipe by searching or scrolling
> <p align="left"> <img src="./images/recipes_carbonara.png" alt="Image of carbonara" width="400px"/> </p>
2. Click the blue "Edit" button
> <p align="left"> <img src="./images/recipes_edit_delete.png" alt="Image of the edit and delete button on a recipe" width="200px"/> </p>
3. Edit the form to change the recipe 
> <p align="left"> <img src="./images/recipes_edit_carbonara.png" alt="Image of the edit page for carbonara" width="400px"/> </p>
4. Click the blue "Submit Recipe" button

## API Endpoints
#### List of available endpoints:
- 🟢 `GET /api/ingredients`
- 🟨 `POST /api/ingredients`
- 🟢 `GET /api/recipes`
- 🟢 `GET /api/public/recipes`
- 🟨 `POST /api/recipes`
- 🟦 `PUT /api/recipes/<recipe_id:int>`
- 🔻 `DELETE /api/recipes/<recipe_id:int>`
- 🟢 `GET /api/recipes/<recipe_id:int>/calories`

----
### 🟢 `GET /api/ingredients`

**Description**: Obtain a list of ingredients, with an optional feature to filter by name 

**Parameters**: 
- `search` *(optional)*: A string to filter ingredient objects by name. 

**Response Body Example**: 
```json
{
    "success": true,
    "ingredients": [
        {
            "calories_per_unit": 160,
            "created_by": 7,
            "created_on": "2025-06-13 03:58:20",
            "description": "Imported from TheMealDB",
            "id": 2512,
            "is_active": true,
            "modified_by": 7,
            "modified_on": "2025-06-13 03:58:28",
            "name": "Avocado",
            "unit": "piece"
        },
        {
            "calories_per_unit": 0,
            "created_by": 7,
            "created_on": "2025-06-13 03:58:24",
            "description": "Imported from TheMealDB",
            "id": 2530,
            "is_active": true,
            "modified_by": 7,
            "modified_on": "2025-06-13 03:58:24",
            "name": "Bacon",
            "unit": "piece"
        }
    ]
}
```

----
### 🟨 `POST /api/ingredients`

**Description**: Add a new ingredient to the database, given the parameters about the ingredient. Server will check whether the ingredient exists or not. 

**Parameters**: 
- `name`: The ingredient's name
- `unit`: The unit of measurement for the ingredient
- `calories_per_unit`: The number of calories per the given serving units
- `description` *(optional)*: Description of the ingredient

**Request Body Example**:
```json
{ 
    "name": "Guanciale", 
    "unit": "grams", 
    "calories_per_unit": 200, 
    "description": "a type of Italian cured pork made from the cheeks of a pig" 
}
```

**Response Body Example**: 
```json
{
  "success": true,
  "id": 12
}
```

```json
{
  "success": false,
  "errors": "Ingredient already exists"
}
```
>[!CAUTION]
> Upon entering an ingredient that already exists, the API will respond with `success = false` new field called `errors`.


----
### 🟢 `GET /api/recipes`
**Description**: Retrieves a list of recipes, including their associated ingredients. Supports optional filtering by recipe name and type. Data is joined using the py4web DAL for relational access.


**Path Parameters**:
- `name` *(optional)*: Name of the recipe(s)
- `type` *(optional)*: Type of the recipe(s)


**Request Body Example**:
```
GET /api/recipes?name=egg&?type=vegetarian
```


**Response Body Example**:
```json
{
  "recipes": [
    {
      "author": 6,
      "description": "Imported from TheMealDB - Chinese cuisine",
      "id": 536,
      "image": "bf2d58ae-e7e1-4926-b012-c8e39e66b5b5.jpg",
      "name": "Egg Drop Soup",
      "servings": 4,
      "type": "Vegetarian",
      "ingredients": [
        {
          "name": "Chicken Stock",
          "quantity_per_serving": 3.0,
          "unit": "cup"
        },
        {
          "name": "Salt",
          "quantity_per_serving": 1.0,
          "unit": "piece"
        }
      ],
      "instruction_steps": "In a wok add chicken broth and wait for it to boil...",
    }
  ],
  "success": true
}
```

----
## 🟢 `GET /api/public/recipes`
**Description**: Retrieves a list of recipes, including their associated ingredients. Supports optional filtering by recipe name and type. Data is joined using the py4web DAL for relational access.
> [!NOTE]
> This endpoint is functionally the same as `GET api/recipes` with the difference being whether the user is authenticated for the current session.


**Path Parameters**:
- `name` *(optional)*: Name of the recipe(s)
- `type` *(optional)*: Type of the recipe(s)


**Request Body Example**:
```
GET api/public/recipes?name=egg&?type=vegetarian
```


**Response Body Example**:
>[!TIP]
> See **Response Body** from `GET api/recipes`


----
### 🟨 `POST /api/recipes`
**Description**: Adds new recipes to the database, given the user's parameters.
>[!NOTE]
> **Supports the following data validation features**:
> - Missing name field
> - Missing image upload
> - Ingredient does not exist
> - Ingredient quanity is negative or invalid

**Request Body Example**:
- `name` *(required)*: Name of the recipe
- `type` *(required)*: Type or category of the recipe (e.g., breakfast, dessert)
- `description` *(optional)*: A short description of the recipe
- `instruction_steps` *(optional)*: Step-by-step instructions for preparing the dish
- `servings` *(optional, default = 1)*: Number of servings the recipe yields
- `ingredients` *(optional)*: A list of ingredient names or objects used in the recipe
- `image` *(optional)*: An image of the recipe

```json
{
  "name": "Spaghetti Carbonara",
  "type": "Dinner",
  "description": "A classic Roman pasta dish.",
  "instruction_steps": "1. Boil pasta.\n2. Cook guanciale until crisp.\n3. Whisk eggs and cheese, temper with hot pasta water.\n4. Combine everything and serve immediately.",
  "servings": 4,
  "ingredients": [
    {
      "name": "spaghetti",
      "unit": "grams",
      "quantity_per_serving": 100
    },
    {
      "name": "guanciale",
      "unit": "grams",
      "quantity_per_serving": 40
    },
    {
      "name": "parmesan",
      "unit": "grams",
      "quantity_per_serving": 30
    },
    {
      "name": "eggs",
      "unit": "grams",
      "quantity_per_serving": 3
    }
  ],
  "image": "<uploaded via separate request or multipart/form-data>"
}
```

**Response Body Example**:
```json
{
  "success": true,
  "id": 213
}
```

----
### 🟦 `PUT /api/recipes/<recipe_id:int>`
**Description**: Updates the data for the recipe associated with the parameter `recipe_id`. 
>[!NOTE]
> **Supports the following data validation features**:
> - Checks for the correct user associated to the recipe author
> - Missing Recipe or Request data
> - Missing ingredients from the database

>[!CAUTION]
> **`403 Forbidden`** error will be returned if the recipe does not exist / authenticated user is not the author of the recipe.

**Path Parameters**:
- `recipe_id : int` *(required)*: The integer associated with the target recipe to update

**Request Body Example**:
- `name` *(required)*: Name of the recipe
- `type` *(required)*: Type or category of the recipe (e.g., breakfast, dessert)
- `description` *(optional)*: A short description of the recipe
- `instruction_steps` *(optional)*: Step-by-step instructions for preparing the dish
- `servings` *(optional, default = 1)*: Number of servings the recipe yields
- `ingredients` *(optional)*: A list of ingredient names or objects used in the recipe
- `image` *(optional)*: An image of the recipe

```json
{
  "name": "Spicy Chicken Tacos",
  "type": "Dinner",
  "description": "An updated, spicier version of the classic chicken tacos. Now with cilantro!",
  "instruction_steps": "1. Marinate chicken.\n2. Grill chicken and slice.\n3. Warm tortillas.\n4. Assemble tacos with toppings and serve.",
  "servings": 4,
  "ingredients": [
    {
      "name": "chicken breast",
      "unit": "lbs",
      "quantity_per_serving": 0.25
    },
    {
      "name": "corn tortillas",
      "unit": "whole",
      "quantity_per_serving": 2
    },
    {
      "name": "cilantro",
      "unit": "grams",
      "quantity_per_serving": 5
    }
  ],
  "image": "<uploaded via separate request or multipart/form-data>"
}
```



**Response Body Example**:
```json
{ "success": true }
```

----
### 🔻 `DELETE /api/recipes/<recipe_id:int>`
**Description**: Deletes the recipe associated with the given `recipe_id`.


>[!NOTE]
> **Supports the following data validation features**:
> - Checks for the correct user associated to the recipe author
> - Missing Recipe or Request data
> - Missing ingredients from the database

>[!CAUTION]
> **`403 Forbidden`** error will be returned if the recipe does not exist / authenticated user is not the author of the recipe.

**Path Parameters**:
- `recipe_id : int`: The integer associated to the recipe that the authenticated user intends to delete.

**Response Body Example**:
```json
{"success": true}
```


----
### 🟢 `GET /api/recipes/<recipe_id:int>/calories`
**Description**: Retrieves the total calories of the given recipe. Calculates the sum of calories from each ingredient using the `calories_per_unit` and `quantity_per_serving`.

**Parameters**:
- `recipe_id : int`: The integer associated to the recipe.

**Request Body Example**:
```
GET api/recipes/213 HTTP/1.1
```

**Response Body Example**:
```json
{"success": true, "total_calories": 696}
```



## Tech Stack
This project uses a modern full-stack architecture combining frontend interactivity with a lightweight backend framework:

### 🌐 Frontend
- **Vue.js** – Powers dynamic components and reactive interfaces for recipe search, ingredient lists, and upload features.
- **HTML5** – Provides the structural foundation for all rendered pages.
- **CSS3** – Styles the layout and appearance, including custom styles like `landing_page.css`.
- **Vanilla JavaScript** – Enhances interactivity and utility logic outside Vue components.

### 🧠 Backend
- **Py4web** – A Python web framework used for routing, controllers, validation, and integration with frontend APIs.
- **SQLite** – A file-based relational database used locally to persist user-uploaded data, recipes, and ingredients.

## Project Structure
```
apps/
└── Cravely/
    ├── databases/
    │   └── ...
    ├── static/
    │   ├── css/
    │   │   └── landing_page.css
    │   ├── js/
    │   │   ├── ingredient_list.js
    │   │   ├── recipes.js
    │   │   ├── upload.js
    │   │   └── utils.js
    │   └── recipes.html
    ├── templates/
    │   ├── about.html
    │   ├── auth.html
    │   ├── generic.html
    │   ├── index.html
    │   ├── ingredient_list.html
    │   ├── landing.html
    │   ├── layout.html
    │   ├── py4web_layout.html
    │   ├── recipes.html
    │   └── upload.html
    ├── uploads/
    │   └── ...
    ├── __init__.py
    ├── common.py
    ├── controllers.py
    ├── importData.py
    ├── models.py
    ├── scheduler.py
    ├── settings.py
    └── tasks.py
```