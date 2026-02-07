# Slooh Explorer

Enhanced Download utility for the Slooh web site (www.slooh.com).

Development plan overview

|Priority	|Issue	|Why	|Dependencies|
|---|---|---|---|
|1st	|#2 |Download Tracking	|Foundation for others	|None|
|2nd	|#6 |Advanced Filtering	|Quick win, no dependencies	|None|
|3rd	|#3 |Deletion Tracking	|Builds on #2	|#2|
|4th	|#5 |Performance	Uses |#2, complements #6|#2|
|5th	|#1 |Server Deletion	|Complex, optional	|Optional: #2, #3|
|Ongoing	|#4 |Documentation	|Document as you build|	All features|

The ultimate goal is to automate or semi-automate the image processing to stack and process multiple missions for the same object, and to add to those images as more are collected. Once enough improvements are made to Slooh.Explorer it will be easy to manage images for multiple objects and add new images for processing.

Slooh includes the JS9 editor, which can be accessed online from the Slooh website to operate on individual images. It does not appear to support stacking of multiple images, only LRGB from the a single set of frames.
https://remoteastrophotography.com/using-slooh-coms-js9-fits-editor-to-create-rgb-images/

An article on processing Slooh images. https://remoteastrophotography.com/processing-slooh-com-png-images-series/

To automate the processing a scripted  process will be needed. Siril is one possibility as scripts can be run from the command line. Examples of automated scripts are in https://remoteastrophotography.com/streamline-your-astrophotography-experience-with-siril-and-siril-scripts/



Status: [![Build status](https://ci.appveyor.com/api/projects/status/igdrqnck6ab363m6/branch/main?svg=true)](https://ci.appveyor.com/project/Calteo/slooh-explorer/branch/main)
