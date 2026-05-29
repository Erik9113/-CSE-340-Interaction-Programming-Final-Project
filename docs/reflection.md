Identify which of the course topics you applied (e.g. secure data persistence) and describe how you applied them. In addition to the list of topics enumerated above, you must also describe how your app design reflects what you learned about the design principles we discussed in our Inclusive Design lecture (Lecture 9: Designing for Accessibility)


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
- Just some basic onTap, onDoubleTap, swipe documentations

Undo and Redo:
- No outside package used, just implemented a simple undo and redo stack that stores the previous action and redo it.

Database (Data Persistence):
- Reused and slightly modified my Drift Database Code from the Journal Assignment to create our database.dart.
- Viewed this Medium Post about Database Migration with Drift. Used in database.dart for MigrationStrategy. (Lowkey wasn't helpful) (https://medium.com/@tagizada.nicat/migration-with-flutter-drift-c9e21e905eeb)
- So viewed actual documentation of MigrationStrategy with onCreate and onUpgrade Methods. (https://pub.dev/documentation/drift/latest/drift/MigrationStrategy-class.html)
- Prompted Perplexity in help with the Table DAOs in database.dart.

Internationalization:
- Viewed this Medium Post and Flutter Doc about setting up Internationlization for multiple languages. (https://medium.com/@punithsuppar7795/internationalization-i18n-and-localization-l10n-in-flutter-supporting-multiple-languages-e83c171ce9c6)
- Used AI to translate the app_en.arb into Spanish (app_es.arb) and Chinese (app_zh.arb).





Discuss how doing this project challenged and/or deepened each of your understanding of the technical methods or topics relevant to your project, including the six (or more) required techniques you used
-

Describe what changed from your original concept to your final implementation and explain why your group made those changes from your original design vision. 

-

Describe two areas of future work for your app.
-
