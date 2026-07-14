`> [7, 0] Program
   +> [7, 0] ListDeclClass [List with 1 elements]
   |  []> [7, 0] DeclClass
   |      +> [7, 6] Identifier (MyClass)
   |      +> [7, 14] Identifier (Object)
   |      +> ListDeclField [List with 1 elements]
   |      |  []> [8, 8] DeclField (PUBLIC)
   |      |      +> [8, 4] Identifier (int)
   |      |      +> [8, 8] Identifier (value)
   |      |      `> NoInitialization
   |      `> ListDeclMethod [List with 0 elements]
   `> [12, 0] Main
      +> ListDeclVar [List with 2 elements]
      |  []> [13, 17] DeclVar
      |  ||  +> [13, 4] Identifier (MyClass)
      |  ||  +> [13, 12] Identifier (obj1)
      |  ||  `> [13, 19] Initialization
      |  ||     `> [13, 19] New
      |  ||        +> [13, 23] Identifier (MyClass)
      |  []> [14, 17] DeclVar
      |      +> [14, 4] Identifier (MyClass)
      |      +> [14, 12] Identifier (obj2)
      |      `> [14, 19] Initialization
      |         `> [14, 19] Identifier (obj1)
      `> ListInst [List with 1 elements]
         []> [15, 4] IfThenElse
             +> [15, 7] MethodCall
             |  +> [15, 7] Identifier (obj1)
             |  +> [15, 12] Identifier (equals)
             |  `> ListExpr [List with 1 elements]
             |     []> [15, 19] Identifier (obj2)
             +> ListInst [List with 1 elements]
             |  []> [16, 8] Println
             |      `> ListExpr [List with 1 elements]
             |         []> [16, 16] StringLiteral (ok)
             `> ListInst [List with 0 elements]
