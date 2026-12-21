void myAudioDataUpdate() {
	if (myAudioToggle) myAudioFFT.forward(myAudioPlayer.mix);
	else               myAudioFFT.forward(myAudioInput.mix);	

	for (int i = 0; i < myAudioRange; ++i) {
		float tempIndexAvg = ( float(i+1) / float(myAudioRange) ) * exp(1.0) ;
		tempIndexAvg *= myAudioFFT.getAvg(i);
		tempIndexAvg *= myAudioAmp;
		float tempIndexCon = constrain(tempIndexAvg, 0, myAudioMax);
		myAudioData[i]    = tempIndexCon;

	}
}

void myAudioDataWidget() {
	perspective(PI/3.0, (float)width/height, 0.1, 1000000);
	noLights();
	hint(DISABLE_DEPTH_TEST);

	strokeWeight(0);
	noStroke();
	fill(#000000,200);
	rect(0, height-100, width, 100);

	// EQ ZERO BASELINE
	strokeWeight(1.0);
	pushMatrix();
		translate(10, (height-50), 0);
		stroke(#FFFFFF, 127);
		line(0, 0, 159, 0);
	popMatrix();

	// 32 EQ BARS
	strokeWeight(0);
	noStroke();
	for (int i = 0; i < myAudioRange; ++i) {
		fill(#FFFFFF);
		pushMatrix();
			translate( 10+(i*5), (height-50)-(myAudioData[i]/2), 0);
			rect(0, 0, 3, myAudioData[i] );
		popMatrix();
}
}

void stop() {
	if (myAudioToggle) myAudioPlayer.close();
	else               myAudioInput.close();
	
	minim.stop();  
	super.stop();
}