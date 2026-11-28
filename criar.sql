create database loja_db;
use loja_db;

create table tbvendedor(
	CdVdd int primary key auto_increment,
    NmVdd varchar(20) not null,
    SxVdd Int not null,
    PercComisssao decimal(19,2) not null
);

create table tbestoqueproduto(
	CdPro int primary key auto_increment,
    QtdPro int not null,
    Status varchar(15) not null
);

create table tbdependente(
	CdDep int primary key auto_increment,
    NmDep varchar(20) not null,
    DtNasc datetime not null,
    SxDep varchar(10) not null,
    CdVdd int not null,
    InepEscola varchar(10),
    foreign key(CdVdd) references tbvendedor(CdVdd)
);

create table tbvendas(
	CdVen int primary key auto_increment,
    DtVen datetime not null,
    CdCli int not null,
    NmCli varchar(100) not null,
    Cidade varchar(45) not null,
    Estado varchar(45) not null,
    Pais varchar(45) not null,
    CdPro int not null,
    NmPro varchar(45) not null,
    TpPro varchar(5),
    Qtd int not null,
    Und varchar(5) not null,
    VrUnt decimal(19,2),
    CdVdd int not null,
    CdCanalVendas int not null,
    NmCanalVendas varchar(20) not null,
    status varchar(15) not null,
    deletado char(1),
	foreign key(CdVdd) references tbvendedor(CdVdd),
	foreign key(CdPro) references tbestoqueproduto(CdPro)
);