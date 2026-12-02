//2026/12/02- wrong version of the script has now been replaced
//This macro requires an open image stack and a .zip file with hypocotyl ROIs
//IMPORTANT: For best practice, stack needs to median filtered with a 2.0 px kernel

img=getTitle();
dir=getDirectory("image");
File.setDefaultDir(dir);
print("image: " + dir);
getDimensions(width, height, channels, slices, frames);

Dialog.create("Hypocotyl Gradient Measurement");
	Dialog.addChoice("Have you median filtered the image? \n (If not, median filtering with px=2 will be performed)", newArray("No", "Yes"));
	Dialog.addString("Save Excel file as XXX-gradient.xlsx :", "XXX");
Dialog.show();
filter = Dialog.getChoice();
excel = Dialog.getString();

path = File.openDialog("Select .zip file");
  dirZIP = File.getParent(path);
  nameZIP = File.getName(path);
  print("Path:", path);
  print("Name:", nameZIP);

if (endsWith(nameZIP, ".zip")) {


if (filter == "No"){
	run("Median...", "radius=2 stack");
}

run("ROI Manager...");

roiManager("Open", path);	

for (f=1; f<= frames; f++) {
	
run("Clear Results");	

for (i = 0; i < roiManager("Count"); i++) {
A=i+1;
roiManager("Select", i);

selectImage(img);
Stack.setFrame(f);

profile = getProfile(); //warning: do not use Plot profile() before

for (n=0; n<profile.length; n++){
setResult(A, n, profile[n]);
updateResults();
}

}
selectWindow("Results");
//saveAs("Results",dir + f + "-" + img +"Gradient.csv");

run("Read and Write Excel", "file=[" + dir + excel + "-gradient.xlsx] sheet=Frame-" + f);

}
}
else {
waitForUser("The provided ROI file is not in a .zip format \n Please select a correct file");
}

print("All done!");
