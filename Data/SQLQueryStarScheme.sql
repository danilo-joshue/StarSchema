CREATE TABLE DimProfessor (
    ProfessorID INT IDENTITY(1,1) PRIMARY KEY,
    Nome        VARCHAR(100) NOT NULL,
    Titulacao   VARCHAR(50),
    AreaAtuacao VARCHAR(100),
    DepartamentoID INT
);
GO

CREATE TABLE DimCurso (
    CursoID INT IDENTITY(1,1) PRIMARY KEY,
    NomeCurso VARCHAR(100) NOT NULL,
    Nivel     VARCHAR(50),
    Modalidade VARCHAR(50)
);
GO

CREATE TABLE DimDepartamento (
    DepartamentoID INT IDENTITY(1,1) PRIMARY KEY,
    NomeDepartamento VARCHAR(100) NOT NULL,
    Sigla           VARCHAR(10)
);
GO

CREATE TABLE DimData (
    DataID INT IDENTITY(1,1) PRIMARY KEY,
    DataCompleta DATE NOT NULL,
    Ano INT,
    Mes INT,
    Dia INT,
    Trimestre INT,
    Semestre INT
);
GO

CREATE TABLE FatoProfessor (
    FatoID INT IDENTITY(1,1) PRIMARY KEY,
    ProfessorID INT NOT NULL,
    CursoID INT NOT NULL,
    DepartamentoID INT NOT NULL,
    DataID INT NOT NULL,
    CargaHoraria DECIMAL(5,2),
    QuantidadeDisciplinas INT,
    Salario DECIMAL(10,2),
    CONSTRAINT FK_FatoProfessor_Professor FOREIGN KEY (ProfessorID) REFERENCES DimProfessor(ProfessorID),
    CONSTRAINT FK_FatoProfessor_Curso FOREIGN KEY (CursoID) REFERENCES DimCurso(CursoID),
    CONSTRAINT FK_FatoProfessor_Dep FOREIGN KEY (DepartamentoID) REFERENCES DimDepartamento(DepartamentoID),
    CONSTRAINT FK_FatoProfessor_Data FOREIGN KEY (DataID) REFERENCES DimData(DataID)
);
GO
