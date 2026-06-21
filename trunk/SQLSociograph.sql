Use SocioGraph

Drop table Individuos_Metadatos_Data
Drop table Experiencias_Trabajos_Metadata
Drop table Trabajos_Metadatos
Drop table Metadatos_Colecciones_Data
Drop table Metadatos
Drop table Metadatos_Colecciones
Drop table Marcas
Drop table Experiencias
Drop table Sensores_Data
Drop table Sensores
Drop table Individuos
Drop table Sesiones
Drop table Marcas_Tipo
Drop table Trabajos
Drop table Videos


create table Videos( 
IdVideos int identity primary key,
Denominacion varchar(255),
Descripcion text,
FechaCaptura Datetime,
URI varchar(255)
)

Go

Create table Trabajos (
IdTrabajos int identity primary key,
Denominacion varchar(255),
descripcion text,
IdVideo int,
Constraint Fk_Trabajo_Video foreign key (IdVideo) references Videos(IdVideos) 
)

go

Create table Marcas_Tipo(
IdMarcas_tipo int identity primary key,
Denominacion varchar(255)
)

go

Create table Sesiones(
IdSesiones int identity primary key,
IdTrabajo int not null,
Denominacion varchar(255), 
Descripcion text,
Fecha datetime,
IdVideo int,
IdSensorEDR int not null,
IdSensorEDL int not null,
Constraint Fk_Sesion_Trabajo foreign key (IdTrabajo) references Trabajos(IdTrabajos),
Constraint Fk_Sesion_Video foreign key(IdVideo) references Videos(IdVideos)
)

go

Create table Individuos(
IdIndividuos int identity primary key,
Nombre varchar(255)
)

go

Create table Sensores(
IdSensores int identity primary key,
Denominacion varchar(255),
Descripcion text,
IdPulsera int unique not null,
)

go

Create table Sensores_Data(
IdSensores_Data int identity primary key,
IdSensor int not null,
Session_data text,
constraint Fk_SenData_sensores foreign key (IdSensor) references Sensores(IdSensores)
)

go

Create table Experiencias (
IdExperiencias int identity primary key,
IdSesion int not null,
IdIndividuo int,
IdSensores_Data_Left int not null,
IdSensores_Data_Right int
Constraint FK_Exp_Sesion foreign key (IdSesion) references Sesiones(IdSesiones),
Constraint FK_Exp_Individuo foreign key (IdIndividuo) references Individuos(IdIndividuos),
Constraint FK_Exp_SensorI foreign key (IdSensores_Data_Left) references Sensores_Data(IdSensores_data),
Constraint FK_Exp_SensorD foreign key (IdSensores_Data_Right) references Sensores_Data(IdSensores_data)
)

go

Create table Marcas(
IdMarcas int identity primary key,
IdMarcas_Tipo int not null,
IdTrabajo int,
IdSesion int,
IdExperiencia int,
Denominacion varchar(255),
Descripcion text,
Inicio int,
Fin int,
Color int
Constraint Fk_Marcas_MTipo foreign key(IdMarcas_tipo) references Marcas_tipo(IdMarcas_tipo),
Constraint Fk_Marcas_Trabajo foreign key(IdTrabajo) references Trabajos(IdTrabajos),
Constraint Fk_Marcas_Sesion foreign key(IdSesion) references Sesiones(IdSesiones),
Constraint Fk_Marcas_Exp foreign key(IdExperiencia) references Experiencias(IdExperiencias)
)

go

Create table Metadatos_Colecciones(
IdMetadatos_Colecciones int identity primary key,
Denominacion varchar(255),
Descripcion text
)

go

Create table Metadatos(
IdMetadatos int identity primary key,
IdMetadatos_Coleccion int not null,
Denominacion varchar(255),
Descripcion text,
Predeterminado bit, --0 false 1 true
Constraint Fk_Metadatos_MetaColecc foreign key(IdMetadatos_Coleccion) references Metadatos_Colecciones(IdMetadatos_Colecciones)
)

go

Create table Metadatos_Colecciones_Data(
IdMetadatos_Colecciones_Data int identity primary key,
IdMetadatos_Coleccion int not null,
Denominacion varchar(255),
Descripcion text,
Value text,
IsDefaultValue bit not null,
Constraint Fk_MetaColecData_MetaColecc foreign key(IdMetadatos_Coleccion) references Metadatos_Colecciones(IdMetadatos_Colecciones)
)

go

Create table Trabajos_Metadatos(
IdTrabajos_Metadatos int identity primary key,
IdTrabajo int not null,
IdMetadato int not null,
IdMetadatos_Coleccion_Dato_DefaultValue int,
Constraint Fk_TrabMeta_Trab foreign key (IdTrabajo) references Trabajos (IdTrabajos),
Constraint Fk_TrabMeta_Meta foreign key (IdMetadato) references Metadatos (idMetadatos),
Constraint Fk_TrabMeta_MetaDatCol foreign key (IdMetadatos_Coleccion_Dato_DefaultValue) references Metadatos_Colecciones_Data(IdMetadatos_Colecciones_Data)
)

go

Create table Experiencias_Trabajos_Metadata(
IdExperiencia int not null,
IdExperiencias_Trabajos_Metadata int identity primary key,
IdTrabajos_Metadato int not null,
IdMetadatos_Colecciones_Dato int not null,
Constraint Fk_ExpTrabMeta_Exp foreign key (IdExperiencia) references Experiencias(IdExperiencias),
Constraint Fk_ExpTrabMeta_TrabMeta foreign key (IdTrabajos_Metadato) references Trabajos_Metadatos(IdTrabajos_Metadatos),
Constraint Fk_ExpTrabMeta_MetaColData foreign key (IdMetadatos_Colecciones_Dato) references Metadatos_Colecciones_Data(IdMetadatos_Colecciones_Data)
)

go

Create table Individuos_Metadatos_Data(
IdIndividuos_Metadatos_Data int identity primary key,
IdIndividuo int not null,
IdMetadato int not null,
IdMetadatos_Colecciones_Dato int not null,
Constraint Fk_IndMetaData_Ind foreign key (IdIndividuo) references Individuos(IdIndividuos) on delete cascade,
Constraint Fk_IndMetaData_Meta foreign key (IdMetadato) references Metadatos(IdMetadatos),
Constraint Fk_IndMetaData_MetaColDato foreign key (IdMetadatos_Colecciones_Dato) references Metadatos_Colecciones_Data(IdMetadatos_Colecciones_Data)
)
go

INSERT INTO Sensores (Denominacion, IdPulsera) VALUES ('Suma EDL', -1), ('Suma EDR', -2)
GO

-- 24/08/11
-- HBE: Cambio para no forzar sensor izquierdo.
ALTER TABLE Experiencias ALTER COLUMN IdSensores_Data_Left int NULL
GO

-- 05/09/11
-- HBE: Cambios para que al borrar una sesión, se borren todos los datos correctamente

BEGIN TRANSACTION
SET QUOTED_IDENTIFIER ON
SET ARITHABORT ON
SET NUMERIC_ROUNDABORT OFF
SET CONCAT_NULL_YIELDS_NULL ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
COMMIT
BEGIN TRANSACTION
GO
ALTER TABLE dbo.Experiencias
	DROP CONSTRAINT FK_Exp_Sesion
GO
ALTER TABLE dbo.Sesiones SET (LOCK_ESCALATION = TABLE)
GO
COMMIT
BEGIN TRANSACTION
GO
ALTER TABLE dbo.Experiencias ADD CONSTRAINT
	FK_Exp_Sesion FOREIGN KEY
	(
	IdSesion
	) REFERENCES dbo.Sesiones
	(
	IdSesiones
	) ON UPDATE  NO ACTION 
	 ON DELETE  CASCADE 
	
GO
ALTER TABLE dbo.Experiencias SET (LOCK_ESCALATION = TABLE)
GO
COMMIT

BEGIN TRANSACTION
SET QUOTED_IDENTIFIER ON
SET ARITHABORT ON
SET NUMERIC_ROUNDABORT OFF
SET CONCAT_NULL_YIELDS_NULL ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
COMMIT
BEGIN TRANSACTION
GO
ALTER TABLE dbo.Sensores_Data SET (LOCK_ESCALATION = TABLE)
GO
COMMIT
BEGIN TRANSACTION
GO
ALTER TABLE dbo.Sesiones ADD CONSTRAINT
	FK_Sesion_SensorEDR FOREIGN KEY
	(
	IdSensorEDR
	) REFERENCES dbo.Sensores_Data
	(
	IdSensores_Data
	) ON UPDATE  NO ACTION 
	 ON DELETE  NO ACTION 
	
GO
ALTER TABLE dbo.Sesiones ADD CONSTRAINT
	FK_Sesion_SensorEDL FOREIGN KEY
	(
	IdSensorEDL
	) REFERENCES dbo.Sensores_Data
	(
	IdSensores_Data
	) ON UPDATE  NO ACTION 
	 ON DELETE  NO ACTION 
	
GO
ALTER TABLE dbo.Sesiones SET (LOCK_ESCALATION = TABLE)
GO
COMMIT

ALTER TABLE Sesiones ALTER COLUMN IdSensorEDR int NULL
GO
ALTER TABLE Sesiones ALTER COLUMN IdSensorEDL int NULL
GO

-- =============================================
-- Author:		HBE
-- Create date: 2011/09/05
-- Description:	Borrado de datos de sensores
-- =============================================
CREATE TRIGGER Trigger_Eliminar_Datos_Experiencia
   ON  Experiencias 
   AFTER DELETE
AS 

IF @@ROWCOUNT = 0 RETURN

BEGIN
	
	DELETE Sensores_Data
	WHERE IdSensores_Data IN (SELECT IdSensores_Data_Left FROM deleted)

	DELETE Sensores_Data
	WHERE IdSensores_Data IN (SELECT IdSensores_Data_Right FROM deleted)

END
GO

CREATE TRIGGER Trigger_Eliminar_Datos_Sesion
   ON  Sesiones 
   AFTER DELETE
AS 

IF @@ROWCOUNT = 0 RETURN

BEGIN
	
	DELETE Sensores_Data
	WHERE IdSensores_Data IN (SELECT IdSensorEDR FROM deleted)

	DELETE Sensores_Data
	WHERE IdSensores_Data IN (SELECT IdSensorEDL FROM deleted)

	DELETE Videos
	WHERE IdVideos IN (SELECT IdVideo FROM deleted)

END
GO

-- 27/09/11
-- HBE: Cambios para que al borrar un trabajo, se borren todos los datos correctamente
BEGIN TRANSACTION
SET QUOTED_IDENTIFIER ON
SET ARITHABORT ON
SET NUMERIC_ROUNDABORT OFF
SET CONCAT_NULL_YIELDS_NULL ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
COMMIT
BEGIN TRANSACTION
GO
ALTER TABLE dbo.Sesiones
	DROP CONSTRAINT Fk_Sesion_Trabajo
GO
ALTER TABLE dbo.Trabajos SET (LOCK_ESCALATION = TABLE)
GO
COMMIT
BEGIN TRANSACTION
GO
ALTER TABLE dbo.Sesiones ADD CONSTRAINT
	Fk_Sesion_Trabajo FOREIGN KEY
	(
	IdTrabajo
	) REFERENCES dbo.Trabajos
	(
	IdTrabajos
	) ON UPDATE  NO ACTION 
	 ON DELETE  CASCADE 
	
GO
ALTER TABLE dbo.Sesiones SET (LOCK_ESCALATION = TABLE)
GO
COMMIT

-- =============================================
-- Author:		HBE
-- Create date: 2011/09/27
-- Description:	Borrado de datos de Trabajos
-- =============================================
CREATE TRIGGER Trigger_Eliminar_Datos_Trabajo
   ON Trabajos
   AFTER DELETE
AS 

IF @@ROWCOUNT = 0 RETURN

BEGIN
	
	DELETE Videos
	WHERE IdVideos IN (SELECT IdVideo FROM deleted)

END
GO


-- 05/10/11
-- HBE: Cambios para que al eliminar un individuo, las experiencias correspondientes pasen a ser anónimas.
BEGIN TRANSACTION
SET QUOTED_IDENTIFIER ON
SET ARITHABORT ON
SET NUMERIC_ROUNDABORT OFF
SET CONCAT_NULL_YIELDS_NULL ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
COMMIT
BEGIN TRANSACTION
GO
ALTER TABLE dbo.Experiencias
	DROP CONSTRAINT FK_Exp_Individuo
GO
ALTER TABLE dbo.Individuos SET (LOCK_ESCALATION = TABLE)
GO
COMMIT
BEGIN TRANSACTION
GO
ALTER TABLE dbo.Experiencias ADD CONSTRAINT
	FK_Exp_Individuo FOREIGN KEY
	(
	IdIndividuo
	) REFERENCES dbo.Individuos
	(
	IdIndividuos
	) ON UPDATE  NO ACTION 
	 ON DELETE  SET NULL 
	
GO
ALTER TABLE dbo.Experiencias SET (LOCK_ESCALATION = TABLE)
GO
COMMIT
