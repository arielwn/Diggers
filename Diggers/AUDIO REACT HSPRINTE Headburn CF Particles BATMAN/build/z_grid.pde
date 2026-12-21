// ********************************************************************************************************************

// GRIDS

void gridSetup() {
	numAssets = layoutC * layoutR * layoutD;
	// pos       = new PVector[numAssets];

	float _x  = -( ((artW*layoutC)+(layoutMarginX*(layoutC-1)))/2 ); // layout START / Y axis
	float _y  = -( ((artH*layoutR)+(layoutMarginY*(layoutR-1)))/2 ); // layout START / Z axis
	float _z  = -( ((artD*layoutD)+(layoutMarginZ*(layoutD-1)))/2 ); // layout START / X axis

	layout    = new HGridLayout()
		.startX(_x)
		.startY(_y)
		.startZ(_z)

		.spacingX(artW+layoutMarginX)
		.spacingY(artH+layoutMarginY)
		.spacingZ(artD+layoutMarginZ)

		.cols(layoutC)
		.rows(layoutR)
	;

	// for (int i = 0; i < numAssets; ++i) {
	// 	PVector _p = new PVector();
	// 	_p = layout.getNextPoint();
	// 	pos[i] = _p;
	// }
}

// ********************************************************************************************************************
