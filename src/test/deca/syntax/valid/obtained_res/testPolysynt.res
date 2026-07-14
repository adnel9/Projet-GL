`> [8, 0] Program
   +> [8, 0] ListDeclClass [List with 1 elements]
   |  []> [8, 0] DeclClass
   |      +> [8, 6] Identifier (A)
   |      +> [8, 8] Identifier (Object)
   |      +> ListDeclField [List with 1 elements]
   |      |  []> [9, 18] DeclField (PROTECTED)
   |      |      +> [9, 14] Identifier (int)
   |      |      +> [9, 18] Identifier (x)
   |      |      `> NoInitialization
   |      `> [13, 4] ListDeclMethod [List with 2 elements]
   |         []> [10, 4] DeclMethod
   |         ||  +> [10, 4] Identifier (int)
   |         ||  +> [10, 8] Identifier (getX)
   |         ||  +> ListDeclParam [List with 0 elements]
   |         ||  `> [10, 15] MethodBody
   |         ||     +> ListDeclVar [List with 0 elements]
   |         ||     `> ListInst [List with 1 elements]
   |         ||        []> [11, 8] Return
   |         ||            `> [11, 15] Identifier (x)
   |         []> [13, 4] DeclMethod
   |             +> [13, 4] Identifier (void)
   |             +> [13, 9] Identifier (setX)
   |             +> [13, 14] ListDeclParam [List with 1 elements]
   |             |  []> [13, 14] DeclParam
   |             |      +> [13, 14] Identifier (int)
   |             |      `> [13, 18] Identifier (x)
   |             `> [13, 21] MethodBody
   |                +> ListDeclVar [List with 0 elements]
   |                `> ListInst [List with 1 elements]
   |                   []> [14, 8] Assign
   |                       +> [14, 8] Selection
   |                       |  +> [14, 8] This
   |                       |  `> [14, 13] Identifier (x)
   |                       `> [14, 17] Identifier (x)
   `> [18, 0] Main
      +> ListDeclVar [List with 1 elements]
      |  []> [19, 8] DeclVar
      |      +> [19, 4] Identifier (A)
      |      +> [19, 6] Identifier (a)
      |      `> [19, 10] Initialization
      |         `> [19, 10] New
      |            +> [19, 14] Identifier (A)
      `> ListInst [List with 2 elements]
         []> [20, 4] MethodCall
         ||  +> [20, 4] Identifier (a)
         ||  +> [20, 6] Identifier (setX)
         ||  `> ListExpr [List with 1 elements]
         ||     []> [20, 11] Int (1)
         []> [21, 4] Println
             `> ListExpr [List with 2 elements]
                []> [21, 12] StringLiteral (a.getX() = )
                []> [21, 27] MethodCall
                    +> [21, 27] Identifier (a)
                    +> [21, 29] Identifier (getX)
                    `> ListExpr [List with 0 elements]
