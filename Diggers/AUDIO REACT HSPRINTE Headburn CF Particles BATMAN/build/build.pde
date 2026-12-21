import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.layout.HPolarLayout;
import hype.extended.behavior.HRandomTrigger;
import hype.extended.behavior.HRotate;
import hype.extended.colorist.HColorPool;
import hype.extended.layout.HGridLayout;
import hype.extended.layout.HShapeLayout;
import hype.extended.behavior.HSwarm;
import hype.extended.colorist.HPixelColorist;
import hype.extended.behavior.HFollow;
import hype.extended.behavior.HTimer;
import hype.extended.layout.HCircleLayout;
import hype.extended.layout.HHexLayout;
import hype.extended.layout.HPackingLayout;
import spout.*;

import codeanticode.syphon.*;
SyphonServer server;
// Spout spout;

HGradientCycle  gradient;

int           stageW         = 1920;
int           stageH         = 1080;
color         clrBG          = #000000;
String        pathDATA       = "../../data/";

// *************************************************************************************************************

int     whichAnim = 1;
boolean whichAnimSetup = true;

// ********************************************************************************************************************

import ddf.minim.*;
import ddf.minim.analysis.*;

Minim         minim;
AudioPlayer   myAudioPlayer;
AudioInput    myAudioInput;
boolean       myAudioToggle     = true; // true = myAudioPlayer / false = myAudioInput

FFT           myAudioFFT;

boolean       showVisualizer   = false;

int           myAudioRange     = 32;
int           myAudioMax       = 100;
float         myAudioAmp       = 10.0;
float[]       myAudioData      = new float[myAudioRange];

// *************************************************************************************************************

// BASE GRID SETUP / THESE ARE VARS THAT WILL BE CHANGED ACROSS EACH ANIM

int         layoutC;       // layout COLUMNS
int         layoutR;       // layout ROWS
int         layoutD;       // layout DEPTH / if wanting a 3D grid

float       layoutMarginX; // layout MARGIN / X axis
float       layoutMarginY; // layout MARGIN / Y axis
float       layoutMarginZ; // layout MARGIN / Z axis

float       layoutStartX;  // layout START / X axis
float       layoutStartY;  // layout START / Y axis
float       layoutStartZ;  // layout START / Z axis

int         artW;          // art WIDTH
int         artH;          // art HEIGHT
int         artD;          // art DEPTH / only if using a cube

int         numAssetes;     // this will be layoutC * layoutR * layoutD

// *************************************************************************************************************

//ASSETS
int           numAssets   = 32;

// *************************************************************************************************************

// COLOR FLOWS

String[]      clr_Strings = { "color Luna1.png", "color Luna2.png"};
int[]         clr_Max     = {               500,               500,};
int           clr_Len     = clr_Strings.length;

color[][]     clr_Colors  = new color[clr_Len][];
int           clr_IntLen  = numAssets;
int[][]       clr_Int     = new int[clr_Len][clr_IntLen];

PImage[]      clr_PImage  = new PImage[clr_Len];

int       whichClr    = 0;


// ********************************************************************************************************************

PImage    tex1;

// ********************************************************************************************************************

PVector[] pickedXYZ = new PVector[numAssets];

// ************************************************
// LETS RENDER IMAGES

boolean        letsRender     = false; // true = renders but low res

int            renderModulo   = 400; // how many frames pass until it fires a render ?
int            renderNum      = 0;  // start render num
int            renderMax      = 30; // how many renders do we want ?

String         renderPATH     = "../renders_001/";

// ********************************************************************************************************************

HDrawablePool pool;
HCanvas c1, c2;
HShape d;
HColorPool colors, colors2;
// HPixelColorist colors;
HSwarm swarm;
HFollow mf;
// HPackingLayout layout;
HGridLayout layout;
HImage        img1, img2, img3, img4, img5, img6, img7, img8;

// *************************************************************************************************************

void settings() {
	size(stageW, stageH,P3D);
		// fullScreen(2);
}

void setup() {
	
	H.init(this).background(clrBG).use3D(true).autoClear(false);
	// H.add( new HImage("rayawana.png") ).loc(640, 0);
    server = new SyphonServer(this, "Processing Syphon");
    // spout = new Spout(this);
	  // spout.setSenderName("Spout Processing Sender");

// ********************************************************************************************************************
	//wp
	// colors = new HColorPool(#474747,#A01212,#B91F1D,#626262,#C61212,#CA1819,#CF2D29,#DD2022,#E81312,#EF1A1D,#7C7D7D,#FA1312,#8B8B8B);
	colors = new HColorPool(#030774,#311C6F,#040BA0,#1A2876,#392782,#040CC5,#111BC8,#4A2AA0,#010BE6,#2B2AC8,#0811EA,#121AE8,#010AFF,#0E28E9,#110DFF,#0312FF,#1019FE,#562DC9,#2915FF,#0521FF,#1425FF,#5A3DBB,#2F27FE,#401EFF,#0731FF,#1938FF,#314AD4,#6332E0,#5328FE,#094AFF,#6930FD,#6948DB,#593FFD,#294DFE,#8036FD,#3664FF,#7654FB,#126DFF,#5F9CFF,#56ADFF,#69B7FF,#8DBAFD,#77CBFF,#95DBFF,#D0E9FF);


//COLOR SWITCH BACKGROUND
	// colors2 = new HColorPool (#000000,#000000,#000000,#000000,#000000,#000000,#000000,#893CF5,#8E39EC,#8351FF,#DB1267,#DB1267,#E30E5A,#EA0A4D,#83C6FF,#83D7FF,#8365FF,#9D56F1,#9B62FD,#8376FF,#9976FF,#A773FC,#DB1267,#E30E5A,#EA0A4D,#F20741,#F90334,#FA1642,#FC3C60,#8386FF,#8396FF,#83A6FF,#9B89FF,#83B7FF,#83C6FF,#83D7FF,#83E6FF,#83F4FF,#99C8FF,#9AD8FF,#9BE5FF,#9CF6FF,#B3EEFF);
	// colors2 = new HColorPool(#474747,#A01212,#B91F1D,#626262,#C61212,#CA1819,#CF2D29,#DD2022,#E81312,#EF1A1D,#7C7D7D,#FA1312,#8B8B8B,#193565,#163259,#2D3E72,#252C59,#00008D,#0F0FBC,#5252BF);
colors2 = new HColorPool (#000000,#000000,#000000,#000000,#000000,#000000,#000000);

  // gradient = new HGradientCycle(pathDATA + "color Luna1.png");
  gradient = new HGradientCycle(colors);

  // gradient.xSpeed(1).ySpeed(2.2F).yFrequency(.8F).xFrequency(0.72F);
  //limit the extent to which lighter/darker gradients are picked. Try values between 0-255
  // gradient.darknessDepth(127).lightnessDepth(0);

  gradient.xSpeed(2).ySpeed(.2F).yFrequency(.7F).xFrequency(0.2F);
  //limit the extent to which lighter/darker gradients are picked. Try values between 0-255
  gradient.darknessDepth(255).lightnessDepth(0);
  
  // gradient.darknessDepth(0).lightnessDepth(0);

// ********************************************************************************************************************
	
	colorFlowSetup();  // COLOR FLOWS

  	// c1 = new HCanvas(stageW, stageH, P3D).autoClear(false).fade(80);
  	// H.add(c1); 
	// whichAnimSetup = true;
	
	// noCursor();

// ********************************************************************************************************************

	minim   = new Minim(this);
	if(myAudioToggle) {
		myAudioPlayer = minim.loadFile(pathDATA + "Orange Crickets.mp3");
		myAudioPlayer.loop();

		myAudioFFT = new FFT(myAudioPlayer.bufferSize(), myAudioPlayer.sampleRate());
		myAudioFFT.linAverages(myAudioRange);
		myAudioFFT.window(FFT.NONE);
	} else {
		myAudioInput = minim.getLineIn(Minim.MONO);
		myAudioFFT = new FFT(myAudioInput.bufferSize(), myAudioInput.sampleRate());
		myAudioFFT.linAverages(myAudioRange);
	}	

// ********************************************************************************************************************

}

void draw() {

	switch (whichAnim) {
		case 1 : if(whichAnimSetup) { masterReset(); anim_1_setup(); } anim_1_draw(); break;
		case 2 : if(whichAnimSetup) { masterReset(); anim_2_setup(); } anim_2_draw(); break;
		case 3 : if(whichAnimSetup) { masterReset(); anim_3_setup(); } anim_3_draw(); break;
		case 4 : if(whichAnimSetup) { masterReset(); anim_4_setup(); } anim_4_draw(); break;
		case 5 : if(whichAnimSetup) { masterReset(); anim_5_setup(); } anim_5_draw(); break;
		case 6 : if(whichAnimSetup) { masterReset(); anim_6_setup(); } anim_6_draw(); break;
		case 7 : if(whichAnimSetup) { masterReset(); anim_7_setup(); } anim_7_draw(); break;
		case 8 : if(whichAnimSetup) { masterReset(); anim_8_setup(); } anim_8_draw(); break;
		case 9 : if(whichAnimSetup) { masterReset(); anim_9_setup(); } anim_9_draw(); break;
		case 10 : if(whichAnimSetup) { masterReset(); anim_10_setup(); } anim_10_draw(); break;
		case 11 : if(whichAnimSetup) { masterReset(); anim_11_setup(); } anim_11_draw(); break;
		case 12 : if(whichAnimSetup) { masterReset(); anim_12_setup(); } anim_12_draw(); break;
		case 13 : if(whichAnimSetup) { masterReset(); anim_13_setup(); } anim_13_draw(); break;
		case 14 : if(whichAnimSetup) { masterReset(); anim_14_setup(); } anim_14_draw(); break;

	}

// for(HDrawable d : pool) {
// 	if ( colors.getColor( d.x(),d.y() ) != 0 ) {
// 		// color if NOT black
// 		colors.applyColor(d
// 			//.fill(#000000)
// 			.alpha(245)
// 			);
// 		}
// 	}

// ********************************************************************************************************************
	
//SWITCH BACKGROUNDS
	// if(frameCount%360==0) H.stage().background(colors2.getColor());

// ********************************************************************************************************************

// SWITCH SKETCHS
if(frameCount%280==0) {
		whichAnimSetup = true;
		whichAnim = (int)random(14)+1;
	}

// ********************************************************************************************************************

	hint(DISABLE_DEPTH_TEST);
	// hint(ENABLE_DEPTH_SORT);
	
	surface.setTitle("build - running at: "+(int)frameRate + "FPS"); //CHECK RUNNING AS IT SHOULD BE

	myAudioDataUpdate();

	// background(clrBG);

	// H.drawStage();

  if (frameCount%(renderModulo-1)==0 && letsRender) {
    save(renderPATH + renderNum + ".png");
    saveHiRes(4, renderPATH + renderNum + "_HD.png");
    println("rendering image #" + renderNum);    
    renderNum++;
    if (renderNum>renderMax) exit();
  }

	if (showVisualizer) myAudioDataWidget();

	// camera(mouseX, stageH/2, stageH / tan(PI/3), stageW/2, stageH/2, 0, 0, 1, 0);

	server.sendScreen();
	
	colorFlowUpdate(); // COLOR FLOWS

}
// ********************************************************************************************************************

// COLOR FLOWS

void colorFlowSetup() {
	for (int i = 0; i < clr_Len; ++i) {
		clr_PImage[i] = new PImage();
		clr_PImage[i] = loadImage(pathDATA + clr_Strings[i]);

		color[] tmpArray = new color[clr_Max[i]];
		clr_Colors[i] = tmpArray;

		for (int j = 0; j < clr_Max[i]; j++) {
			float tempPos   = ((float)clr_PImage[i].width / clr_Max[i]) * j;
			clr_Colors[i][j] = clr_PImage[i].get( Math.round(tempPos), 1 );
		}

		for (int j = 0; j < clr_IntLen; j++) {
			clr_Int[i][j] = j%clr_Max[i];
		}
	}
}

void colorFlowUpdate() {
	for (int i = 0; i < clr_Len; ++i) {
		for (int j = 0; j < clr_IntLen; ++j) {
			int _tempNum = clr_Int[i][j];
			_tempNum++;
			if(_tempNum >= clr_Max[i]) _tempNum = 0;
			clr_Int[i][j] = _tempNum;
		}
	}
		// spout.sendTexture();
}



// ********************************************************************************************************************

void keyPressed() {
	switch (key) {
		case 'v': showVisualizer = !showVisualizer; break;
		case 'p': letsRender = true; break;

		case '1': whichAnimSetup = true; whichAnim = 1; break;
		case '2': whichAnimSetup = true; whichAnim = 2; break;
		case '3': whichAnimSetup = true; whichAnim = 3; break;
		case '4': whichAnimSetup = true; whichAnim = 4; break;
		case '5': whichAnimSetup = true; whichAnim = 5; break;
		case '6': whichAnimSetup = true; whichAnim = 6; break;
		case '7': whichAnimSetup = true; whichAnim = 7; break;
		case '8': whichAnimSetup = true; whichAnim = 8; break;
		case '9': whichAnimSetup = true; whichAnim = 9; break;
		case 'q': whichAnimSetup = true; whichAnim = 10; break;
		case 'w': whichAnimSetup = true; whichAnim = 11; break;
		case 'e': whichAnimSetup = true; whichAnim = 12; break;
		case 'r': whichAnimSetup = true; whichAnim = 13; break;
		case 't': whichAnimSetup = true; whichAnim = 14; break;

		case 'j': H.stage().background(colors2.getColor());

		// case '8': whichClr = 0; break;
		// case '9': whichClr = 1; break;
		// case '0': whichClr = 2; break;

	}
}

// ********************************************************************************************************************

void saveHiRes(int scaleFactor, String fileLoc) {
  PGraphics hires = createGraphics(width*scaleFactor, height*scaleFactor, JAVA2D);
  beginRecord(hires);
  hires.scale(scaleFactor);
  image(g, 0, 0);
  endRecord();
  hires.save(fileLoc);
}

// ********************************************************************************************************************




