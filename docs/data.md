## Data Design

We went into this project knowing that we were doing a flash cards app and so we needed a main class to hold all the individual data of a flashcard. This is our Decks class which stores collections of flashcards. Cards stores individual flashcards and CardDefinitions table stores the definitions associated with a card. All this is stored and managed through Drift in a database that has three tables for Deck, Cards, CardDefinitions. 

```
Decks stores 
id: Is a unique incrementing identifier for decks 
title: Required name of the deck 
description: Optional deck description 
createdAt: timestamp when the deck was created 
updatedAt: timestamp when the deck was updated
```

```
Cards stores
id: Is a unique identifier for cards
deckId: Is a unique identifier for decks connecting it to a flash card
term: required flashcard term 
hint: optional study hint 
createdAt: timestamp when the deck was created 
```

```
CardDefinitions stores
id: Is a unique incrementing identifier for a card definition 
cardId: Is a unique identifier for cards connecting it to a singular term/ definition
content: definition text 
sortOrder: is used when a card has multiple definitions. It keeps track of the order of the definitions for a card.
```


## Data Flow

The application uses Drift and Provider to automatically keep the app's screens up to date. When a user changes a deck, card, or definition, the information is saved in the database. Drift detects the change and sends the updated data to the appropriate Provider. The Provider then notifies any screens that are using that data, causing them to refresh automatically. This allows users to immediately see changes without having to reload the page or restart the app. 
Our provider architecture is as follows:
app_models.dart: is used to make sure a card has the correct associated list of definitions. 
card_provider.dart: This provider manages all card-related database operations along with undo and redo actions. 
deck_provider.dart: This provider manages all deck-related database operations along with undo and redo actions.  
language_provider.dart: Manages the app state's language and provides a way to switch between different languages in the UI. 
theme_provider.dart: Manages the app state's theme and extends a ChangeNotifier so widgets can listen for changes and rebuild
undo_redo_provider.dart: This provider manages the undo and redo stacks for reversible actions across the app.
