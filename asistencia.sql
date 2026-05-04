create database asistencia;
use asistencia;
CREATE TABLE roles(
id_rol int primary key,
nom_rol varchar(20) not null
);
create table usuarios(
id_usuario int primary key auto_increment,
nombre varchar(50) not null,
apellido varchar(50) not null,
email varchar(100)not null,
password varchar(255) not null,
id_rol int not null,
activo boolean default TRUE,
foreign key (id_rol) references roles(id_rol)
);

create table carreras(
id_carrera int primary key auto_increment,
nom_carrera varchar(100) not null,
id_jefe_carrera int null,
foreign key (id_jefe_carrera) references usuarios(id_usuario)
);

create table docente(
id_docente int primary key,
id_usuario int unique not null,
id_carrera int not null,
foreign key (id_usuario) references usuarios(id_usuario),
foreign key (id_carrera) references carreras(id_carrera)
);

create table alumnos(
id_alumno int primary key auto_increment,
dni varchar(8) unique not null,
nombre varchar(50) not null,
apellido varchar(50) not null,
id_carrera int not null,
foreign key (id_carrera) references carreras(id_carrera)
);

create table materias(
id_materia int primary key auto_increment,
nom_materia varchar(100) not null,
id_docente int not null,
id_carrera int not null,
foreign key (id_docente) references docente(id_docente),
foreign key (id_carrera) references carreras(id_carrera)
);

create table inscripciones(
id_inscripcion int primary key auto_increment,
id_alumno int not null,
id_materia int not null,
ciclo varchar(7) not null, /*2026-I*/
foreign key (id_alumno) references alumnos(id_alumno),
foreign key (id_materia) references materias(id_materia)
);

create table asistencias(
id_asistencia int primary key auto_increment,
id_inscripcion int not null,
fecha date not null,
tipo_asistencia enum('entrada', 'salida') not null,
hora time not null,
estado enum('presente', 'ausente' , 'tardanza') default 'presente',
observacion text null,
foreign key (id_inscripcion) references inscripciones(id_inscripcion),
unique key unique_asistencia_dia_tipo(id_inscripcion, fecha, tipo_asistencia)
);

INSERT INTO roles(id_rol, nom_rol)
values
(1, "admin"),
(2, "je_car"), /*jefe de carrera*/
(3, "docente");
