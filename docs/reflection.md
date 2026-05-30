Identify which of the course topics you applied (e.g. secure data persistence) and describe how you applied them. In addition to the list of topics enumerated above, you must also describe how your app design reflects what you learned about the design principles we discussed in our Inclusive Design lecture (Lecture 9: Designing for Accessibility)

- The course topics that we applied would be the usage of using multiple providers that we used manage our app data such as the language, light/dark mode theme, undo/redo functionality, deck and card information. We also applied securing data persistence with our learnings from the Journal App Assignment where we had to use the Drift Database to store our data even when we close the app.
- Our App design additionally included a fetch API to get dictionary terms where we made an HTTP request and parsed the response to provide the user the option to quickly add terms.
- Our design included Inclusive design such as allowing the user freedom to have preferences like light mode/ dark mode. In addition to app localization which so far expands to English, Spanish, and Chinese. Additionally we developed with accessibility in mind rather than added afterward such as in cases when adding text we made sure it was a proper size and there was color contrast with the background so it was highly readable. We provided tooltips when needed in out app such as in our Cards where we have a tooltip of what write into boxes such as 'term' or 'definition'. We additionally added a tooltip for some features such as hint where we tell the user they can long press to view their hint. 

## Resources Used / Citing Sources
Cite anything (website or other resource) or anyone that assisted you in creating your solution to this assignment, Remember to include all resources you used to solve this assignment.
You do not need to include links to lecture/section material or flutter docs. However you do need to mention which Flutter classes or packages you viewed.
You must include links to all StackOverflow, Medium, blogs, or other articles you used.
If you used any Generative AI (ChatGPT, Gemini, CodePilot, or the like), please include the prompt(s) you used and how the result was or was not helpful.
If you did not use any resources beyond classroom/flutter docs, please state so explicitly.

General Usage:
- Used Copilot for assistance in commenting and documenting code. (Ben)

Home Screen:
- Viewed documentation of the AppBar class as that fit close to the design we want for our Home Screen by having a title and having other functional buttons to use. (Toggling Light/Dark Mode and Changing Language of the App UI).
- Viewed Color class.
- Viewed this youtube video tutorial on how to create light and dark mode for all views for our app. Along with viewing the Brightness enum documents. (https://www.youtube.com/watch?v=wucgiFHv6sw)
- Also prompted Perplexity to fix minor problems that I had with the light and dark mode toggles.
- Reused a portion of my Journal App code for the AppBar Home Screen view.

Practice Screen:
- Viewed the AnimationController class flutter doc to create the flashcard flip animation.

Add/Edit Screens:
- Viewed the FormState class documentation. Used for the screen when adding/editing a card and deck.
- Consulted Perplexity for more in depth examples of how to implement the FormState.
- Viewed Snackbar documentation for fetching definitions. When a user inputs a word that has no definitions, this will show a little popup at the bottom of the user's screen saying "No definitions found"
- Reusing some of my base code from my Journal App View along with attaching an image of our design/wireframe into Generative AI to speed up the process of generating the various views.


Accessing Phone Sensors:
- We used the onShake shuffle from the shake gesture package where we used it to shake the phone to shuffle the flashcard deck. (https://pub.dev/packages/shake_gesture)

Dictionary (Querying Web Services Using APIs):
- Used Perplexity in consultation on figuring out how to extract the definitions from the Dictionary API to be put into a list. (For dictionary_api.dart)
- Also viewed documentation of API fetching data even though we went over it in lecture. (https://docs.flutter.dev/cookbook/networking/fetch-data)

Drawing with Canvas:
- Used Generative AI to figure out the best non-intrusive textbox on the screen which then suggested us to use the showDialog. Viewed the showDialog package to incorporate the hint overlay and custom Canvas drawing. (https://api.flutter.dev/flutter/material/showDialog.html)

Gesture Detection:
- Just some basic onTap, onDoubleTap, swipe documentations.

Undo and Redo:
- No outside package used, just implemented a simple undo and redo stack that stores the previous action and redo it.

Database (Data Persistence):
- Reused and slightly modified my Drift Database Code from the Journal Assignment to create our database.dart.
- Viewed this Medium Post about Database Migration with Drift. Used in database.dart for MigrationStrategy. (Lowkey wasn't helpful) (https://medium.com/@tagizada.nicat/migration-with-flutter-drift-c9e21e905eeb)
- So viewed actual documentation of MigrationStrategy with onCreate and onUpgrade Methods. (https://pub.dev/documentation/drift/latest/drift/MigrationStrategy-class.html)
- Prompted Perplexity in help with the Table DAOs in database.dart.
- Viewed this Medium Post about DAOs as well. (https://devmuaz.medium.com/flutter-clean-architecture-series-part-3-cdfbcb8d449b)

Internationalization:
- Viewed this Medium Post and Flutter Doc about setting up Internationlization for multiple languages. (https://medium.com/@punithsuppar7795/internationalization-i18n-and-localization-l10n-in-flutter-supporting-multiple-languages-e83c171ce9c6)
- Used AI to translate the app_en.arb into Spanish (app_es.arb) and Chinese (app_zh.arb).





Discuss how doing this project challenged and/or deepened each of your understanding of the technical methods or topics relevant to your project, including the six (or more) required techniques you used
- This project deepend our understanding of data persistence through Drift where we ran into bugs recovering everything that was deleted. Such was the case with Undo/Redo when a Deck was deleted all the corresponding Cards would be deleted as well and only recovered the Deck title and id. We understood needing to screenshot data before and to await on a pending deletion with the screenshot if user chooses to recover. 
- We learned about Gesture detection using features beyond just buttons to skip to next card or do actions like previous card. We used double tapping, long pressing, and swipe actions to improve the ways a user can interact with our system.
- We also improved the way we did internationalization, our initial design manually added a different language to our code which worked but didn't scale. We transitioned to Flutter's localization framework which discussed later, helped maintain our system. 
- We implemented a dictionary api allowing for dictionary look ups using an external dictionary API instead of say storing a bunch of terms in a database and doing a lookup. We learned to perform HTTP requests and parse the responses which greatly reduced need to rely on locally stored data and allowed for connecting to an online service.
- Throughout the project we kept in mind Accessibility where we added semantic labels when appropriate and did tests with a phone screen reader tool to better understand how to better design descriptors. 
- Lastly, we useed the Canvas tool to design a custom UI component which was the lightbulb for our hint. This helped us understand how to make our own custom icons directly in flutter.

Describe what changed from your original concept to your final implementation and explain why your group made those changes from your original design vision.
- Our original concept included a 'heads-up' game design where if we faced the phone down it would skip to the next card. We agreed that this was added complexity so we focused more on just having basic gestures like tap, double tap, and long press provide the same convience without added complexity. 
- One main change was made for internationalization where originally we had a language provider switch between two languages English and Chinese where it used Text(languageProvider.isChinese ? 'chin' : 'eng'), every time we had text. This approach worked for a small number of strings but continuing to support this as the app grew would be bad design to add every piece of text especially to expand to multiple languages. We used flutter's internationalize package and generated localization files app_localizations_en, es, zh which allows for all translated strings to be stored in one location and accessed through localization methods The new approach improves maintainability, reduces duplicated code, makes adding new languages significantly easier.

Describe two areas of future work for your app.
- An area of future work for our app is to allow users of our app to upload their own images for their flashcards. So instead of having a word and definition, it could be an image of a dog that you can then flip to the definition or the actual word.
- Another area of future work would be maybe having a way for people to import or export their flashcards or notes and automatically format it into flashcards.
- Minor things we could add would be also adding a undo feature for deleting a card as we currently only have it set up where we can undo a deck deletion.
