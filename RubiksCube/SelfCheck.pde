// Checks the solvers without the window: processing cli --sketch=<path to RubiksCube> --run selfcheck
void selfCheck()	{
	delay(1000); // Let the first frame finish. After it, noLoop() keeps draw() away from the cube
	String[] names = {"U", "U2", "U'", "L", "L2", "L'", "F", "F2", "F'", "R", "R2", "R'", "B", "B2", "B'", "D", "D2", "D'"};
	for(String name : names)	{
		freshCube();
		cube.applyAlgorithm(name);
		playSequence();
		String typed = new Cube2(cube).state();
		check(typed.equals(new Cube2().applyAlgorithm(name).state()), "typed move " + name);
	}

	for(int i = 0; i < 50; i++)	{
		freshCube();
		cube.scrambleCube();
		playSequence();
		hAlgorithmRunning = true;
		for(int step = 0; hAlgorithmRunning && step < 5000; step++)	{
			cube.hAlgorithm.solve();
			while(turns.length() > 0)	{
				doTurn(cube);
				finishTurn();
			}
		}
		check(cube.evaluateCube(), "human method, scramble " + i);
	}

	// The first run builds the table that Thistlethwaite needs and saves it
	checkbox.activate(5);
	loadPruningTables();
	// Each scramble is only half right for stage 2 or stage 3, so neither stage may be skipped
	for(String scramble : new String[]{"R' F2 B2 L'", "D R2 L2 U'"})	{
		freshCube();
		cube.applyAlgorithm(scramble);
		playSequence();
		startSolver("thistlethwaiteAlgorithm", 3);
		for(int i = 0; solving && i < 200; i++)	delay(100); // A skipped stage can search for hours
		check(!solving, "Thistlethwaite takes too long, scramble " + scramble);
		playSequence();
		check(new Cube2(cube).solved(), "Thistlethwaite, scramble " + scramble);
	}

	freshCube();
	cube.applyAlgorithm("R U F'");
	playSequence();
	korfsAlgorithm();
	playSequence();
	check(new Cube2(cube).solved(), "Korf");
	korfsAlgorithm();
	check(!ksolveRunning && !solving, "Korf stops on a solved cube");

	dim = 1;
	freshCube();
	cube.scrambleCube();
	check(sequence.size() == 0, "1x1x1 scramble");
	println("Self-check passed");
	Runtime.getRuntime().halt(0); // exit() waits for the window and can hang
}

// init() without the window parts
void freshCube()	{
	axis = (dim - 1) / 2.0;
	sequence.clear();
	turns = "";
	cube = new Cube();
	corners.clear();
	edges.clear();
	centers.clear();
	updateLists();
}

void playSequence()	{
	for(Move m : sequence)	{
		cube.turn(m.currentAxis, m.index, m.dir);
		finishTurn();
	}
	sequence.clear();
	sequenceRunning = false;
}

void finishTurn()	{
	if(!cube.animating)	return;
	if(cube.turningWholeCube)	cube.finishTurningWholeCube(cube.currentAxis, cube.currentDirection);
	else	cube.finaliseTurn(cube.currentAxis, cube.rotatingIndex, cube.currentDirection);
}

void check(boolean ok, String name)	{
	if(ok)	return;
	println("Self-check FAILED: " + name);
	Runtime.getRuntime().halt(1);
}
