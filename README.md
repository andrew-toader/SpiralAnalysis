# Spiral Segment App
Segment scanned paper drawn spirals to facilitate their analysis in tremor detection.

This app has 2 parts:

- **Segment** — turn image (`.png`) of spiral into segmented file the computer can analyze.
- **Analyze** — run the tremor-analysis algorithm on completed segmented spirals (using the step above). Will use the `.pkl` file to analyze.

The workflow is to segment all spirals first then to analyze the spirals after segmenting.

---

## Storing data and spiral images

**Expected folder layout.** Naming does not have to be exactly as below, but the structure should be the same. `data` is the folder which holds a folder with each patient (`pXXX` in this example). That folder contains `spiral` (does have to be named this exactly), containing `.png` files to analyze.

```
data/
	pXXX/
  		spiral/
    		preop_spiral.png
    		intraop1_spiral.png
    		...
```

**It is reccomended to name the image files `xxx_spiral.png`**, where 'xxx' is the time point (ex. preop, intraop1, intraop2, postop, pod1, ect.).

**Segmenting**
For segmentation select the **pXXX** folder itself (not the `spiral`
subfolder). The app looks inside `spiral/` for the images automatically and saves the output file to the `pXXX` folder.

**Analysis**
For segmentation select the **pXXX** folder itself (not the `spiral`
subfolder). The app looks inside `spiral/` for the images automatically and saves the output file to the `pXXX` folder.

---

## Instructions for use (Segmentation)

### 1.) Download correct application file
- For Mac users, download and open the `Spiral Analyzer.app` file.
- For Windows users, download and open the `Spiral Analyzer.exe` file.

#### Store these files in a place you can find them in a future date (you will use the same app each time). For Mac users, you can drag into application folder if you would like.

### 2.) Click **Open Folder...** and select the `pXXX` folder you want to analyze, and click open.
- If you haven't pre-processed patient before: you will be asked which of the found `.png` files to
  include, then to set their processing order (drag to reorder). Order them in terms of chronology.
- If you have pre-processed patient before: you will be asked to resume preprocessing (progress is automatically saved) or view pre-processed spirals.

### 3.) Select the trials you want to pre-process. Most of the time, this will be only `preop_spiral` and `postop_spiral`, however more can be analyzed.
- You can use the 'Select None' button to deselct all in the case that too many are selected.

### 4.) Place the files you want in the order of chronology. Drag to reorder.
- For example `preop` generally shows up after `intraopX` on the list due to alphabetical order. Drag it up the list to place it first.

### 5.) Classify the segments on the spiral as belonging to spiral, template, or both. Select all parts of the spiral and template.
- **Green** = Spiral (one click)
- **Red** = template (two clicks)
- **Blue** =  both spiral and template (three clicks)
- *No color* = will be removed from final file. (use for artifact)

#### Methods to classify. You will most commonly use #1, but all methods can be combined in any manner.

**1.) Click to toggle** — click a segment to cycle it through options. Will need to do for each segment until all segements are classified:
	- 1 click = green (spiral)
	- 2 clicks = red (template)
	- 3 clicks = blue (both spiral and template)
	- 4 clicks = no color (remove from template)

**2.) Drag box to bulk-select** — draw a rectangle around segments you want to classify as belonging to same group.
	- Use buttons 'mark selected' to mark it as spiral, template, both, or remove markings.

**3.) Freehand marker** — draw a freehand line across several segments to select them all, then in the same manner as (2), mark them as belonging to one of the categories.

**If you need to 'spilt' a segment (part of the segment is spiral only and the other part is spiral and template), you can click `split segment` which will bring up another dialog box, and you will select the point you want to split the two segments to be able to separately and acurately classify them as belonging to only one class**
- ^^ This is not as common

**4.) Manual classification (fallback)** - will not need to use. instructions are on screen if you would like to try but it is more time consuming using this tool.

### 6.) After you are satisfied with segmentation, click `Accept Segmentation`.

### 7.) Select the center of the spiral. Press `Pick Spiral Center`, and click on the point closest to the center of the spiral (patient drawn).
- The computer will automatically slect the point on the spiral the closest to where you pressed and show a red target.
- If you are satisfied with where the target is, nothing further needs to be done. If you would like to reselect, press `Pick Spiral Center` again and re-select

### 8.) In a similar fashion, select the center of the template. Press `Pick Template Center`, and click on the point closest to the center of the template (not the patient-drawn one).
- The computer will automatically slect the point on the spiral the closest to where you pressed and show a red target.
- If you are satisfied with where the target is, nothing further needs to be done. If you would like to reselect, press `Pick Spiral Center` again and re-select

### 9.) When you are satisfied with the center of the template and spiral, select `Save & Next`. This will save the progress and take you to the next trial to pre-process.
- At this point, progress is saved in a 'spiral_tmp.pkl' file. you can safely close the application and return at a later time if you would like.

### If you would ever like to return to adjust segmentation, there is an `Edit` option, where you would follow these instructions for segmenting again.

---

## Instructions for use (Segmentation)

### 1.) Select the `Analyze` tab at the top

### 2.) Chose `data` folder
- The folder containing a number of `pXXX` folders, which were previously pre-processed. This applicaiton will look into each of the `pXXX` folders for the `.pkl` file and read it.

### 3.) Choose the appropriate `Analysis Mode`.
**!!! MOST COMMONLY, THIS WILL HAVE TO BE CHANGED TO PRE/POST ANALYSIS !!!**
- All trials vs baseline will analyze ever single spiral that was preprocessed (present in the .pkl file) vs. a selected baseline
- Pre vs post analysis will only analyze 2 spirals (compare the post to the pre)

### 4.) Select the 'pre' trial (the one to compare to), and the 'post', if applicable for each patient found.

### 5.) Select `Analyze All`

### 6.) Click on each patient to see the output results. An excel file with the results will automatically be saved in the 'data' folder you selected earlier.

### 7.) You can use the interactive view to see the results of each patient by clicking on the name in the box under 'analysis mode'. You can also view the progression of the spiral images and the unraveled computer spirals.

