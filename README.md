# Rubik's Cube Solver

![Rubik's Cube Solver banner: a half-turned cube beside the project name](Images/Banner3.png)

A 3D Rubik's cube that scrambles and solves itself on screen, so you can watch and compare solving methods. Callum McLennan built it as a final year university project in 2021, to find out how well a computer can solve a puzzle that people solve by hand.

It is a finished student project, not a maintained library.

## Start it

You need [Processing 4](https://processing.org/download/).

1. **Get the code.**

   ```sh
   git clone https://github.com/a-curious-coder/rubiks-cube-solver
   ```

2. **Add two libraries.** In Processing, open the library manager from the **Sketch** menu. Install **PeasyCam** and **ControlP5**.
3. **Run it.** Open `RubiksCube/RubiksCube.pde` and press the play button.

**It worked if** a solved cube appears and the console prints `There are 18 available moves`.

**It failed?** `The package “peasy” does not exist` means that a library from step 2 is missing. For any other fault, [open an issue](https://github.com/a-curious-coder/rubiks-cube-solver/issues).

## Solve a cube

1. Press **Scramble** and wait until the cube stops.
2. Open **dropdown** and select **Human Algorithm**.
3. Press **Solve**. The log shows `Cube is solved!`.

**The other methods** (Thistlethwaite, Kociemba, Korf and a 2x2x2 solver) are experiments. The first three need pruning tables. Open **Open Pruning Checklist**, tick every box except **Edge Permutations**, then press **Load Pruning Tables**. The first load takes about 6 minutes. Edge Permutations is optional and takes far longer. Long scrambles can still take minutes to solve.

**Keys:** press **Help** in the program.

## Read more

- **[`DEVELOPMENT.md`](DEVELOPMENT.md)**: how it was built, the problems and fixes, cube notation, references.
- **[Dissertation](https://www.overleaf.com/read/zjdyybvqmrqh)**: the methods and how they compare.
- **[Logbook](https://www.overleaf.com/read/bvgpbdzphwzf)**: progress notes from the project.
- **[Video](https://www.youtube.com/watch?v=mErxPqnGuog)**: demo and presentation.
