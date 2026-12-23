CREATE TABLE MineralGen_MineralPar (
    IdMineralGen DECIMAL(18,0) NOT NULL,
    IdMineralPar DECIMAL(18,0) NOT NULL,
    Metodo VARCHAR(50) NOT NULL,
    Filtro VARCHAR(255) NULL,

    PRIMARY KEY (IdMineralGen, IdMineralPar),

    CONSTRAINT FK_MineralGen_MineralPar_MineralGen
        FOREIGN KEY (IdMineralGen)
        REFERENCES MineralGen (IdMineralGen),

    CONSTRAINT FK_MineralGen_MineralPar_MineralPar
        FOREIGN KEY (IdMineralPar)
        REFERENCES MineralPar (IdMineralPar)
);
