// GRID

int anim_14_layoutC   = 25;
int anim_14_layoutR   = 12;
int anim_14_layoutD   = 4;
int anim_14_numAssetes = anim_14_layoutC * anim_14_layoutR * anim_14_layoutD ;

// *************************************************************************************************************

void anim_14_setup() {

	layoutC       = anim_14_layoutC; // layout COLUMNS
	layoutR       = anim_14_layoutR; // layout ROWS
	layoutD       = anim_14_layoutD; // layout DEPTH / WERE NOT USING THIS ATM / ONLY FOR 3D STUFF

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
// colors = new HColorPool(#8C0B0C,#56A5A2,#70C9C8,#79F4F2,#6FB8BF,#9BBAC0,#8E989F,#912E2F,#56A5A2,#6FB8BF,#9BBAC0,#6FB8BF,#9BBAC0,#56A5A2,#6FB8BF,#56A5A2 ); 
// colors = new HColorPool(#8C0B0C,#56A5A2,#70C9C8,#79F4F2,#6FB8BF,#9BBAC0,#8E989F,#912E2F,#56A5A2,#6FB8BF,#9BBAC0,#6FB8BF,#9BBAC0,#56A5A2,#6FB8BF,#56A5A2 ); 
// colors = new HColorPool(#893CF5,#8E39EC,#8351FF,#DB1267,#DB1267,#E30E5A,#EA0A4D,#83C6FF,#83D7FF,#8365FF,#9D56F1,#9B62FD,#8376FF,#9976FF,#A773FC,#DB1267,#E30E5A,#EA0A4D,#F20741,#F90334,#FA1642,#FC3C60,#8386FF,#8396FF,#83A6FF,#9B89FF,#83B7FF,#83C6FF,#83D7FF,#83E6FF,#83F4FF,#99C8FF,#9AD8FF,#9BE5FF,#9CF6FF,#B3EEFF);
// colors = new HColorPool(#EDF1F0,#F5FBFA,#D6F3EF,#E7F7F5,#DAF2EF,#C7ECE8,#B8E8E3,#B0E4DF,#AFDEDB,#C1E3E1,#D3EDEC,#DFF3F3,#AED2D2,#B4D8D9,#B4D2D3,#E1EFF2,#C9DEE4,#B7C6CB,#AEC4CC,#B7D7E3,#B7CCD4,#A8CBDA,#97C3D6,#1E85B2,#6BA7C2,#5595B4,#DBEBF3,#8FB5C9,#2879A6,#91A7B9,#4476A1,#546792,#6F7DA0,#8993AD,#B5C2F7,#6A6B92,#BEB5CF,#6C5C85,#9A809D,#430746,#7A4E77,#AF98A9,#611249,#995E7E,#A8728C,#AF8598,#96486B,#861B4A,#963E63,#96254F,#A13E60,#AB4F6D,#A42D53,#B1627B,#A9365A,#A5244B,#B22C51,#B54260,#B43354,#B42A4D);
// colors = new HColorPool(#26657D,#2B6F86,#297F8A,#3D7BAF,#33818E,#BB43C9,#298394,#6971C6,#338C93,#CB4BC1,#DB39C1,#E938AF,#369898,#3296B0,#5494C9,#36A8BE,#45A9BC,#34B2CB,#38BBB2,#31BFCB,#39C6AD,#4BC6AE,#70CAB4,#DEB55D,#F5B456,#E6C35E);
// colors = new HColorPool(#F3557D,#F3687D,#F3777D,#F3897D,#F3987D,#F4C87C,#F6D97A,#F8EC7B,#B1FEEF,#A0F3E4,#98E5D8,#8FD5C9,#88C7BB,#82B9B0,#7BADA5,#75A29A,#AEE8E9,#ABDDEA,#A0CFDA,#9ACDE2,#6C918B);
// colors = new HColorPool(#F6EB02,#EEEB0B,#7C7C74,#A0A091,#B5B5A2,#E5ED16,#DEEA1B,#DAEE24,#CDE32B,#ABAE95,#C9EE39,#858D77,#909688,#96F07A,#6BF4B1,#6FD7AC,#5C7169,#5CE7B9,#61EDBF,#5BF6C5,#61DFBB,#578A7D,#56EBC8,#54A290,#52CBB0,#52F6D2,#50EED1,#4BF7DB,#49E5CD,#47DAC5,#42B2A4,#44ECD9,#3FC6B8,#43F7E5,#3BD7CC,#39F9EF,#39E4DC,#39EDE6,#31FBFC);
// colors = new HColorPool(#85B2B2,#78B2B2,#79AFB2,#79A8B2,#7AA2B2,#7999B2,#83697D,#9C809C,#94748B,#B3829B,#CC8BA4,#E684A6,#D1839C,#E68299);
// colors = new HColorPool(#DEDBBF,#CFCDB5,#8A8B87,#6D7473,#248D33,#24AA3D,#24924D,#24734F,#25BB81,#249A66,#9AD5C8,#71CFC4,#25A5A4,#56ACB5,#2B95A1,#21222D);
		
// ********************************************************************************************************************
				

// c1.autoClear(false).fade(55);
H.autoClear(false);

// ********************************************************************************************************************

	// swarm = new HSwarm()
		// 	.addGoal(H.mouse())
			// .addGoal(stageW/2, stageH/2)
			// .speed(0.05)
			// .turnEase(0)
			// .twitch(0)
		// .speed(2)
		// .turnEase(0.01f)
		// .twitch(40)
		// .speed(0.5)
		// .turnEase(-5)
		// .twitch(50)
		// ;

// ********************************************************************************************************************

// numAssets = 200;
	img1 = new HImage(pathDATA + "particula_1_350.png");
	// img2 = new HImage(pathDATA + "circlespecial_3.png");
	// img3 = new HImage(pathDATA + "cuadrado_black_b_g1.png");
	// img4 = new HImage(pathDATA + "cuadradorombo_gradient.png");
	// img5 = new HImage(pathDATA + "torniquete_3.1.png");
	// img6 = new HImage(pathDATA + "circularpolar350.png");
	// img7 = new HImage(pathDATA + "cuboimposible_blanco_1.png");
	// img8 = new HImage(pathDATA + "circularpolar350.png");


	pool = new HDrawablePool((int)anim_14_numAssetes);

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

		.layout (new HGridLayout().startX(layoutMarginX).startY(layoutMarginY).startZ(layoutMarginZ).spacing(40, 45, 300).cols(anim_12_layoutC).rows(anim_12_layoutR))
		// .layout (new HGridLayout().startX(layoutMarginX).startY(layoutMarginY).spacing(60, 60, 100).cols(anim_13_layoutC).rows(anim_13_layoutR))
			// .layout (new HGridLayout().startX(layoutMarginX).startY(layoutMarginY).startZ(layoutMarginZ).spacing(35, 40).cols(anim_3_layoutC).rows(anim_3_layoutR))


		// .layout (new HPolarLayout(0.6, 5).offset(width/2, height/2).scale(0.005))
		// .layout (new HPolarLayout(0.8, 0.1).offset(width/2, height/2).scale(0.005))

		// HPolarLayout layout = new HPolarLayout(0.5, 0.1).offset(width/2, height/2);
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
						// // .noStroke()
						// .strokeWeight(1)
						.strokeJoin(ROUND)
						.strokeCap(ROUND)
						.strokeWeight(0.5)
						// .stroke(#000000)
						// .stroke(0)
						// .fill(clrBG, 200)
						// .fill(palette[ranIndex], 225)
						// .fill(colors.getColor(), 100)
						//.fill( colors.getColor( d.x(), d.y() ), 150 )
						//.fill( #000000 )
						// .loc( (int)random(stageW), (int)random(stageH) )
						// .loc( stageW/2, stageH/2 )
						//.size( 50+((int)random(2)*50) )
					    .size( (int)random(0,0) )
						// .size( (int)random(20,80) )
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

					new HRotate(d, random(-0.4, 0.4) );
					// new HOscillator().target(d).property(H.SCALE).range(0.5, 1.5).speed(6).freq(1).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.ROTATIONY).range(-360, 360).speed(0.125).freq(1).currentStep(pool.currentIndex());
					//new HOscillator().target(d).property(H.ROTATIONY).range(-360, 360).speed(0.125).freq(1).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.ROTATIONY).range(-360, 360).speed(0.01).freq(5).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.ROTATIONY).range(-360, 360).speed(0.1).freq(1).currentStep(( (int)random(333)) );
					// new HOscillator().target(d).property(H.ROTATIONZ).range(-360, 360).speed(0.01).freq(5).currentStep(pool.currentIndex());
					//new HOscillator().target(d).property(H.SCALE).range(0.5, 1.0).speed(0.3).freq(5).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.Y).relativeVal( d.y() ).range(-20, 20).speed(0.05).freq(8).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.X).relativeVal( d.x() ).range(-100, 100).speed(0.01).freq(10).waveform(H.TRIANGLE).currentStep(pool.currentIndex());


					// new HOscillator().target(d).property(H.SCALE).range(1, 3).speed(0.7).freq(5).waveform(H.SINE).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.ROTATIONZ).range(-360, 360).speed(0.05).freq(3).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.Z).range(-8000, 250).speed(0.1).freq(1.0).waveform(H.SINE).currentStep( (int)random(333) );
					// new HOscillator().target(d).property(H.Z).range(-700, 0).speed(0.05).freq(8).waveform(H.TRIANGLE).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.Z).range(-700, 100).speed(0.5).freq(1).waveform(H.TRIANGLE).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.Z).range(-700, 100).speed(0.5).freq(1).waveform(H.TRIANGLE).currentStep(pool.currentIndex());
           
                        // new HOscillator().target(d).property(H.X).range(5, 1275).speed(0.01).freq(10).waveform(H.TRIANGLE).currentStep(pool.currentIndex());
					// new HOscillator().target(d).property(H.Y).range(5,795 ).speed(0.1).freq(2).waveform(H.SINE).currentStep(pool.currentIndex());
					   new HOscillator().target(d).property(H.Z).range(-100, 100).speed(1).freq(1).currentStep(pool.currentIndex());
					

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
					d.fill(colors.getColor(), 240);

// ********************************************************************************************************************

				}
			}
		)
		.requestAll()
	;
	}

void anim_14_draw() {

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
		else      	fftSize = (int)map(myAudioData[i], 0, myAudioMax, 0, 200); // all others
		
		d.size(fftSize);

		// int fftAlpha = (int)map(myAudioData[i], 0, myAudioMax, 0, 255);
		// d.alpha(fftAlpha);

		// int fftZ       = (int)map(myAudioData[i], 0, myAudioMax, -300, 200);
		// d.z(fftZ);

		// int fftY       = (int)map(myAudioData[i], 0, myAudioMax, 600, 100);
		// d.y(fftY);

		// int fftRotation = (int)map(myAudioData[i], 0, myAudioMax, 0, 50);
		// d.rotation(fftRotation);
	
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