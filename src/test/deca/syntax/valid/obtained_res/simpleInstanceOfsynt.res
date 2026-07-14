`> [8, 0] Program
   +> [8, 0] ListDeclClass [List with 1 elements]
   |  []> [8, 0] DeclClass
   |      +> [8, 6] Identifier (A)
   |      +> [8, 7] Identifier (Object)
   |      +> ListDeclField [List with 0 elements]
   |      `> ListDeclMethod [List with 0 elements]
   `> [10, 0] Main
      +> ListDeclVar [List with 1 elements]
      |  []> [11, 8] DeclVar
      |      +> [11, 4] Identifier (A)
      |      +> [11, 6] Identifier (a)
      |      `> [11, 10] Initialization
      |         `> [11, 10] New
      |            +> [11, 14] Identifier (A)
      `> ListInst [List with 1 elements]
         []> [12, 4] IfThenElse
             +> [12, 7] InstanceOf
             |  +> [12, 7] Identifier (a)
             |  `> [12, 20] Identifier (A)
             +> ListInst [List with 1 elements]
             |  []> [13, 8] Println
             |      `> ListExpr [List with 1 elements]
             |         []> [13, 16] StringLiteral (ok)
             `> ListInst [List with 0 elements]
