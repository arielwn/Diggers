/*
 * Tested using processing 3.0.X
 *
 * HYPE_Processing
 * http://www.hypeframework.org/ & https://github.com/hype/HYPE_Processing
 *
 * Copyright (c) 2013-2016 Joshua Davis
 *
 * Distributed under the BSD License. See LICENSE.txt for details.
 *
 * All rights reserved.
 *
 */


import hype.interfaces.HConstants;

public class HGradientCycle extends HBehavior {
    public ArrayList<HOscillator> ox;
    public ArrayList<HOscillator> oy;
    private HLinkedHashSet<HDrawable> targets;
    private boolean fillFlag, strokeFlag;
    private int w = 1200;
    private int h = 511; // original color, expanded for 255 (lightness) + 255 (darkess)
    public int[][] gradientTable = new int[w][h];
    private int[] sliceTable = new int[w]; //to hold a single gradient slice on the x-axis, which is then expanded on the y-axis based on lightness/darkness
    private PImage img;
    private float xSpeed = 1.0F;
    private float ySpeed = 1.0F;
    private float xFrequency = 1.0F;
    private float yFrequency = 1.0F;
    private int darknessDepth = 255;
    private int lightnessDepth = 255;
    private int xWaveform = HConstants.SINE;
    private int yWaveform = HConstants.SINE;
    private float xCurrentStep = 0.0F;
    private float yCurrentStep = 0.0F;

    public HGradientCycle(HColorPool colors) {
        ox = new ArrayList<HOscillator>();
        oy = new ArrayList<HOscillator>();
        targets = new HLinkedHashSet<HDrawable>();
        fillAndStroke();
        createColorGradient(colors);
        explodeGradient();
    }

    public HGradientCycle(Object imgArg) {
        img = H.getImage(imgArg);
        ox = new ArrayList<HOscillator>();
        oy = new ArrayList<HOscillator>();
        targets = new HLinkedHashSet<HDrawable>();
        fillAndStroke();
        createImageGradient(img);
        explodeGradient();
    }

    //FILL, STROKE ETC
    public HGradientCycle fillOnly() {
        fillFlag = true;
        strokeFlag = false;
        return this;
    }

    public HGradientCycle strokeOnly() {
        fillFlag = false;
        strokeFlag = true;
        return this;
    }

    public HGradientCycle fillAndStroke() {
        fillFlag = strokeFlag = true;
        return this;
    }

    //Gradient from image...
    public HGradientCycle image(Object imgArg) {
        img = H.getImage(imgArg);
        createImageGradient(img);
        return this;
    }

    private void createImageGradient(PImage img) {
        int clr;
        float imgIndex;
        for (int i = 0; i < w; i++) {
            imgIndex = map(i, 0, w, 0, img.width); //regardless of image size, this will map to fill a standard array
            clr = img.get((int) imgIndex, 0);
            sliceTable[i] = clr;
        }
    }

    //Gradient from HColorPool
    private void createColorGradient(HColorPool colors) {
        for (int i = 0; i < w; i++) {
            int steps = colors.size() - 1;
            float stepLength = w / steps;
            int index = i / (int) stepLength;
            int index1 = min(index, steps - 1);
            int index2 = index + 1;

            int tempc1 = (int) colors.getColorAt(index1);
            int tempc2 = (int) colors.getColorAt(index2);

            int start = index1 * (int) stepLength;
            int end = index2 * (int) stepLength;
            float interval = map(i, start, end, 0, 1);
            int clr = lerpColor(tempc1, tempc2, interval, RGB);
            sliceTable[i] = clr;
        }
    }

    //creates 'exploded' gradient map based on lightness/darkness values
    private void explodeGradient() {
        for (int i = 0; i < w; i++) {
            int clr = sliceTable[i];
            int vh = h / 2;
            for (int j = 0; j <= vh; j++) {
                float intervalVertical = map(j, 0, vh, 0, 1);
                int darkcolor = lerpColor(H.BLACK, clr, intervalVertical, RGB);
                gradientTable[i][j] = darkcolor;
                int lightcolor = lerpColor(clr, H.WHITE, intervalVertical, RGB);
                gradientTable[i][vh + j] = lightcolor;
            }
        }
    }

    //VARIABLES

    public int gradientWidth() {
        return w;
    }

    public int gradientHeight() {
        return h;
    }

    public float xSpeed() {
        return xSpeed;
    }

    public HGradientCycle xSpeed(float f) {
        xSpeed = abs(f);
        return this;
    }

    public HGradientCycle ySpeed(float f) {
        ySpeed = abs(f);
        return this;
    }

    public float ySpeed() {
        return ySpeed;
    }

    public HGradientCycle xFrequency(float f) {
        xFrequency = abs(f);
        return this;
    }

    public float xFrequency() {
        return xFrequency;
    }

    public HGradientCycle yFrequency(float f) {
        yFrequency = abs(f);
        return this;
    }

    public float yFrequency() {
        return yFrequency;
    }


    public HGradientCycle xWaveform(int w) {
        xWaveform = w;
        return this;
    }

    public int xWaveform() {
        return xWaveform;
    }

    public HGradientCycle yWaveform(int w) {
        yWaveform = w;
        return this;
    }

    public int yWaveform() {
        return yWaveform;
    }

    public HGradientCycle lightnessDepth(int i) {
        lightnessDepth = constrain(abs(i), 0, 255);
        return this;
    }

    public float lightnessDepth() {
        return lightnessDepth;
    }

    public HGradientCycle darknessDepth(int i) {
        darknessDepth = constrain(abs(i), 0, 255);
        return this;
    }

    public float darknessDepth() {
        return darknessDepth;
    }

    public HGradientCycle xStep(float f) {
        xCurrentStep = f;
        if (ox.size() > 0) {
            int index = ox.size()-1;
            ox.get(index).currentStep(f);
        }
        return this;
    }

    public HGradientCycle yStep(float f) {
        yCurrentStep = f;
        if (oy.size() > 0) {
            int index = oy.size()-1;
            oy.get(index).currentStep(f);
        }

        return this;
    }

    //END VARIABLES

    public HGradientCycle addTarget(HDrawable d) {
        if (targets.size() == 0) register();
        HOscillator x = new HOscillator();
        HOscillator y = new HOscillator();
        x.range(0, w).speed(xSpeed).freq(xFrequency).waveform(xWaveform).currentStep(xCurrentStep);
        y.speed(ySpeed).freq(yFrequency).waveform(yWaveform).range(-h / 2, h / 2).relativeVal(h / 2).clipping(-darknessDepth, lightnessDepth).currentStep(yCurrentStep);
        ox.add(x);
        oy.add(y);
        targets.add(d);
        return this;
    }

    @Override
    public void runBehavior(PApplet app) {
        int i = 0;
        HOscillator xOsc;
        HOscillator yOsc;
        for (HDrawable d : targets) {

            xOsc = ox.get(i);
            yOsc = oy.get(i);
            xOsc.range(0, w).speed(xSpeed).freq(xFrequency).waveform(xWaveform);
            yOsc.speed(ySpeed).freq(yFrequency).waveform(yWaveform).range(-h / 2, h / 2).relativeVal(h / 2).clipping(-darknessDepth, lightnessDepth);

            int xIndex;
            xOsc.nextRaw();
            xIndex = (int) xOsc.curr();
            xIndex = constrain(xIndex, 0, w - 1);

            int yIndex;
            yOsc.nextRaw();
            yIndex = (int) yOsc.curr();
            yIndex = constrain(yIndex, 0, h - 1);

            int clr = gradientTable[xIndex][yIndex];

            if (fillFlag) d.fill(clr);
            if (strokeFlag) d.stroke(clr);

            ++i;
        }
    }

    @Override
    public HGradientCycle register() {
        return (HGradientCycle) super.register();
    }

    @Override
    public HGradientCycle unregister() {
        return (HGradientCycle) super.unregister();
    }

}
