// ********************************************************************************************************************

// STUFF I MIGHT WANNA RESET FOR EACH ANIMATION

void masterReset() {
	if(pool != null) pool.drain();

	whichAnimSetup = false;

	strokeWeight(0);
	noStroke();
	noFill();

	noLights();

	camera(width/2.0, height/2.0, (height/2.0) / tan(PI*30.0 / 180.0), width/2.0, height/2.0, 0, 0, 1, 0);
}

// ********************************************************************************************************************
