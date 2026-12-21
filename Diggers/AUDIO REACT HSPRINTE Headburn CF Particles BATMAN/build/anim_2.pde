// GRID

int anim_2_layoutC   = 360;
int anim_2_layoutR   = 12;
int anim_2_layoutD   = 1;
int anim_2_numAssetes = anim_2_layoutC * anim_2_layoutR * anim_2_layoutD ;

// *************************************************************************************************************

void anim_2_setup() {

	layoutC       = anim_2_layoutC; // layout COLUMNS
	layoutR       = anim_2_layoutR; // layout ROWS
	layoutD       = anim_2_layoutD; // layout DEPTH / WERE NOT USING THIS ATM / ONLY FOR 3D STUFF

	layoutMarginX = 0; // layout MARGIN / X axis
	layoutMarginY = 0; // layout MARGIN / Y axis
	layoutMarginZ = 0;  // layout MARGIN / Z axis / WERE NOT USING THIS ATM / ONLY FOR 3D STUFF

	artW          = 10; // art width
	artH          = 10; // art height
	artD          = 0;  // art depth / WERE NOT USING THIS ATM / ONLY FOR 3D STUFF


	gridSetup();

// ********************************************************************************************************************

// colors = new HPixelColorist(pathDATA + "1turquesa-rohos.png")//.fillOnly()
// 	// .strokeOnly()
// 	.fillAndStroke()
// 	;
 

                     // v 1                      v 4                                                                   
// colors = new HColorPool(#8C0B0C,#56A5A2,#70C9C8,#79F4F2,
											  // v 8
						// #6FB8BF,#9BBAC0,#8E989F,#912E2F,#56A5A2,#6FB8BF,#9BBAC0,#6FB8BF,#9BBAC0,#56A5A2,#6FB8BF,#56A5A2 ); 
				
                     // v 1                      v 4             				v 8                                                      
	// colors = new HColorPool(#474747,#A01212,#B91F1D,#626262,#C61212,#CA1819,#CF2D29,#DD2022,#E81312,#EF1A1D,#7C7D7D,#FA1312,#8B8B8B,#030774,#040BA0,#1A2876);

				
// ********************************************************************************************************************

// c1.autoClear(true).fade(55);
H.autoClear(false);

// ********************************************************************************************************************

	// swarm = new HSwarm()
		// 	.addGoal(H.mouse())
			// .addGoal(stageW/2, stageH/2)
			// .speed(0.05)
			// .turnEase(0)
			// .twitch(0)
			// .speed(0.5)
			// .turnEase(0.005f)
			// .twitch(10)
			// ;

// ********************************************************************************************************************

// numAssets = 200;

	
	img1 = new HImage(pathDATA + "particula_1_350.png");
	// img2 = new HImage(pathDATA + "circlespecial_3.png");
	// img3 = new HImage(pathDATA + "cuadrado_black_b_g1.png");
	// img4 = new HImage(pathDATA + "cuadradorombo_gradient.png");
	// img5 = new HImage(pathDATA + "torniquete_2.png");
	// img6 = new HImage(pathDATA + "circularpolar350.png");
	// img7 = new HImage(pathDATA + "cuboimposible_blanco_1.png");
	// img8 = new HImage(pathDATA + "circularpolar350.png");

// ********************************************************************************************************************
  // gradient = new HGradientCycle(pathDATA + "color Luna1.png");

  // gradient.xSpeed(1).ySpeed(2.2F).yFrequency(.8F).xFrequency(0.72F);
  // gradient.darknessDepth(0).lightnessDepth(0);

  // gradient.xSpeed(1).ySpeed(1.2F).yFrequency(.2F).xFrequency(0.72F);
  // gradient.darknessDepth(0).lightnessDepth(255);
  
  // gradient.xSpeed(2).ySpeed(.2F).yFrequency(.7F).xFrequency(0.2F);
  // gradient.darknessDepth(255).lightnessDepth(0);

  // gradient.xSpeed(10.5).ySpeed(.5F).yFrequency(.17F).xFrequency(0.67F);
  // gradient.darknessDepth(255).lightnessDepth(255);

// ********************************************************************************************************************

	pool = new HDrawablePool((int)anim_2_numAssetes);

	// pool.autoParent(c1)
	pool.autoAddToStage()

		.add(new HSprite(0).texture(img1))
		// .add(new HSprite(0).texture(img2))
		// .add(new HSprite(0).texture(img3))
		// .add(new HSprite(0).texture(img4))
		// .add(new HSprite(0).texture(img5))
		// .add(new HSprite(0).texture(img6))
		// .add(new HSprite(0).texture(img7))
		// .add(new HSprite(0).texture(img8))


// ********************************************************************************************************************

//LAYOUT
		.layout (new HGridLayout().startX(layoutMarginX).startY(layoutMarginY).startZ(layoutMarginZ).spacing(5, 100).cols(anim_2_layoutC).rows(anim_2_layoutR))

		// .layout (new HPolarLayout(0.6, 5).offset(width/2, height/2).scale(0.005))
		// .layout (new HPolarLayout(0.7, 0.1).offset(width/2, height/2).scale(0.005))
		// .layout (new HGridLayout().startX(60).startY(30).spacing(20, 20).cols(anim_1_layoutC))

		// .add(new HPath().polygon(6).size(50,50).strokeWeight(1).fill(#181818).anchor(25,-100))
		// .layout(layout)
// ********************************************************************************************************************

		.onCreate (
			new HCallback() {
				public void run(Object obj) {
					int ranIndex = (int)random(myAudioRange); //DESBLOQUEAR PARA COLORES
		


					// HShape d = (HShape) obj;
					HDrawable d = (HDrawable) obj;

					d	
						// .enableStyle(false)
						// .noStroke()
						// .strokeWeight(0.1)
						// .strokeJoin(ROUND)
						// .strokeCap(ROUND)
						// // .strokeWeight(0.5)
						// .stroke((colors.getColor(), 245))
						// .stroke(0)
						// .fill(clrBG, 200)
						// .fill(palette[ranIndex], 225)
						// .fill(colors.getColor(), 245)
						//.fill( colors.getColor( d.x(), d.y() ), 150 )
						//.fill( #000000 )
						// .loc( (int)random(stageW), (int)random(stageH) )
						// .loc( stageW/2, stageH/2 )
						//.size( 50+((int)random(2)*50) )
					    .size( (int)random(0,0) )
						// .size( (int)random(10,20) )
						.anchorAt(H.CENTER)
						.extras( new HBundle().num("i", ranIndex) )
						// .rotate( (int)random(360) )

						;

  		    gradient.addTarget(d).xStep(ranIndex*22).yStep(ranIndex*13); //apply the gradient
				

					//ColorArray
					// int _i = pool.currentIndex();
					// int _clr = (int)random(3); // which color to flow? pick random
					// d.extras( new HBundle().num("i", _i).num("clr", _clr) );


// ********************************************************************************************************************

					// new HRotate(d, random(-0.4, 0.4) );
					// new HOscillator().target(d).property(H.SCALE).range(0.5, 1.5).speed(6).freq(1).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.ROTATIONY).range(-360, 360).speed(0.125).freq(1).currentStep(pool.currentIndex());
					 //new HOscillator().target(d).property(H.ROTATIONY).range(-360, 360).speed(0.125).freq(1).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.ROTATIONY).range(-360, 360).speed(0.01).freq(5).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.ROTATIONY).range(-360, 360).speed(0.5).freq(1).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.ROTATIONZ).range(-360, 360).speed(0.01).freq(5).currentStep(pool.currentIndex());
					//new HOscillator().target(d).property(H.SCALE).range(0.5, 1.0).speed(0.3).freq(5).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.Y).relativeVal( d.y() ).range(-200, 200).speed(0.01).freq(40).waveform(H.TRIANGLE).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.X).relativeVal( d.x() ).range(-100, 100).speed(0.01).freq(10).waveform(H.TRIANGLE).currentStep(pool.currentIndex());


					// new HOscillator().target(d).property(H.SCALE).range(1, 3).speed(0.7).freq(5).waveform(H.SINE).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.ROTATIONZ).range(-360, 360).speed(0.05).freq(3).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.Z).range(-600, 100).speed(2).freq(1).waveform(H.SAW).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.Z).range(-700, 100).speed(2).freq(1).waveform(H.TRIANGLE).currentStep(pool.currentIndex());

					// new HOscillator().target(d).property(H.X).range(5, 1275).speed(0.01).freq(10).waveform(H.TRIANGLE).currentStep(pool.currentIndex());
					   new HOscillator().target(d).property(H.Y).range(5,1080).speed(0.2).freq(0.6).waveform(H.SINE).currentStep(pool.currentIndex());
					   new HOscillator().target(d).property(H.Z).range(0, 300).speed(0.6).freq(1).waveform(H.TRIANGLE).currentStep(pool.currentIndex());


					// new HOscillator().target(d).property(H.Z).range(0, 100).speed(1).freq(1).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.ROTATION).range(-360, 360).speed(0.05).freq(3).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.ROTATIONX).range(-360, 360).speed(0.3).freq(1).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.ROTATIONY).range(-360, 360).speed(0.3).freq(1).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.ROTATIONZ).range(-360, 360).speed(0.5).freq(1).currentStep(pool.currentIndex());


// ********************************************************************************************************************

//FUNCTIONS
					// d.randomColors(colors.fillOnly());
					// colors.applyColor(d);
					// swarm.addTarget(d);
					d.fill(colors.getColor(),240);

// ********************************************************************************************************************

				}
			}
		)
		.requestAll()
	;
	}

void anim_2_draw() {
	
	pushMatrix();
		translate(layoutMarginX, layoutMarginY, 0);
		// rotateX(radians(mouseY));
  //       rotateY(radians(mouseX));
		// rotateY( radians(frameCount/2) );
		H.drawStage();
	popMatrix();

// ********************************************************************************************************************

//AUDIO REACT

// HColorPool
		for (HDrawable d : pool) {
		HBundle tempExtra = d.extras();
		int i = (int)tempExtra.num("i");

// ColorArray
		// HBundle obj = d.extras();
		// int _i   = (int) obj.num("i");
		// int _clr = (int) obj.num("clr");


		int fftSize;
		if (i==0 ) 	fftSize = (int)map(myAudioData[i], 0, myAudioMax, 0, 1600); //  subitem 0
		if (i==6) 	fftSize = (int)map(myAudioData[i], 0, myAudioMax, 0, 2600); // subitem 4
		// if (i==16)	fftSize = (int)map(myAudioData[i], 0, myAudioMax, 10, 200); // base and snare  / subitem 0 & 4
		else      	fftSize = (int)map(myAudioData[i], 0, myAudioMax, 0, 400); 
		d.size(fftSize);

		// int fftAlpha = (int)map(myAudioData[i], 0, myAudioMax, 0, 255);
		// d.alpha(fftAlpha);

		// int fftZ       = (int)map(myAudioData[i], 0, myAudioMax, 0, 100);
		// d.z(fftZ);

		// int fftY       = (int)map(myAudioData[i], 0, myAudioMax, 600, 100);
		// d.y(fftY);

// ********************************************************************************************************************
	// 	switch (_clr) {
	// 		case 0 :
	// 			color c1 = clr_Colors[0][clr_Int[0][_i%clr_Max[0]]]; // 50
	// 			d.fill(c1, 127);
	// 		break;

	// 		case 1 :
	// 			color c2 = clr_Colors[1][clr_Int[1][_i%clr_Max[1]]]; // 500
	// 			d.fill(c2, 127);
	// 		break;
	// }
// ********************************************************************************************************************

	}

}