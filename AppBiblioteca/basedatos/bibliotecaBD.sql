
-- crear bases de datos

create database biblioteca
go

use  biblioteca
go

---- tabla   libros

create table Libro
(
  id int primary Key identity(100,1),  -- autonumeracion 
  nombre varchar(50) not null
)

create table Usuario
(
  cedula varchar(12) primary key,
  nombre varchar(50) not null,
  edad int default 1
)

create table Reservacion
(
   IdLibro int,
   cedulaUsuario varchar(12),
   fecha_reserva  datetime
   CONSTRAINT FK_LIBRO FOREIGN KEY (IdLibro) REFERENCES LIBRO(ID),
   CONSTRAINt FK_CEDULAUSUARIO FOREIGN KEY (cedulaUsuario) REFERENCES USUARIO(cedula)
)


INSERT INTO Libro VALUES(@nombre),('Don Quijote de la Mancha'),('Harry Potter')

SELECT * FROM LIBRO

--  SELECT     INSERT     DELETE      UPDATE
/*

C CREATE
R READ
U UPDATE
D DELETE

*/