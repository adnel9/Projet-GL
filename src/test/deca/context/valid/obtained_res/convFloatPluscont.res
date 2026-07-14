DEBUG fr.ensimag.deca.tree.Program.verifyProgram(Program.java:40) - verify program: start
DEBUG fr.ensimag.deca.tree.ListDeclClass.verifyListClass(ListDeclClass.java:43) - verify listClass: start
DEBUG fr.ensimag.deca.tree.Program.verifyProgram(Program.java:45) - verify program: Pass 1 end
DEBUG fr.ensimag.deca.tree.Program.verifyProgram(Program.java:50) - verify program: Pass 2 end
DEBUG fr.ensimag.deca.tree.Main.verifyMain(Main.java:36) - verify Main: start
DEBUG fr.ensimag.deca.tree.Main.verifyMain(Main.java:47) - verify Main: end
DEBUG fr.ensimag.deca.tree.Program.verifyProgram(Program.java:57) - verify program: Pass 3 end
DEBUG fr.ensimag.deca.tree.Program.verifyProgram(Program.java:59) - verify program: end
`> [1, 0] Program
   +> ListDeclClass [List with 0 elements]
   `> [1, 0] Main
      +> ListDeclVar [List with 3 elements]
      |  []> [2, 8] DeclVar
      |  ||  +> [2, 4] Identifier (int)
      |  ||  |  definition: type (builtin), type=int
      |  ||  +> [2, 8] Identifier (x)
      |  ||  |  definition: variable defined at [2, 8], type=int
      |  ||  `> NoInitialization
      |  []> [3, 10] DeclVar
      |  ||  +> [3, 4] Identifier (float)
      |  ||  |  definition: type (builtin), type=float
      |  ||  +> [3, 10] Identifier (y)
      |  ||  |  definition: variable defined at [3, 10], type=float
      |  ||  `> NoInitialization
      |  []> [4, 12] DeclVar
      |      +> [4, 4] Identifier (float)
      |      |  definition: type (builtin), type=float
      |      +> [4, 10] Identifier (z)
      |      |  definition: variable defined at [4, 10], type=float
      |      `> [4, 14] Initialization
      |         `> [4, 14] Plus
      |            type: Float
      |            +> ConvFloat
      |            |  type: float
      |            |  `> [4, 14] Int (1)
      |            |     type: int
      |            `> [4, 18] Float (1.0)
      |               type: Float
      `> ListInst [List with 0 elements]
