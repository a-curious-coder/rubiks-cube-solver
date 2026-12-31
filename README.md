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

2. **Add three libraries.** In Processing, open the library manager from the **Sketch** menu. Install **PeasyCam**, **ControlP5** and **Sound**.
3. **Run it.** Open `RubiksCube/RubiksCube.pde` and press the play button.

**It worked if** a solved cube appears and the console prints `There are 18 available moves`. An error about `sample.mp3` is normal: that sound is optional.

**It failed?** `The package "processing.sound" does not exist` means that a library from step 2 is missing. For any other fault, [open an issue](https://github.com/a-curious-coder/rubiks-cube-solver/issues).

## Solve a cube

1. Press **Scramble** and wait until the cube stops.
2. Open **dropdown** and select **Human Algorithm**.
3. Press **Solve**. The log shows `Cube is solved!`.

**The other methods** are Thistlethwaite, Kociemba, Korf and a 2x2x2 solver. For the first three, press **Load Pruning Tables** first. The first load builds the tables and is slow.

**Keys:** press **Help** in the program.

## Read more

- **[`DEVELOPMENT.md`](DEVELOPMENT.md)**: how it was built, the problems and fixes, cube notation, references.
- **[Dissertation](https://www.overleaf.com/read/zjdyybvqmrqh)**: the methods and how they compare.
- **[Logbook](https://www.overleaf.com/read/bvgpbdzphwzf)**: progress notes from the project.
- **[Video](https://www.youtube.com/watch?v=mErxPqnGuog)**: demo and presentation.
