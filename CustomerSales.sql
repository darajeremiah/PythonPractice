create table employee
(
    empno               integer,
    name                varchar(255),
    
    constraint          pk_employee
        primary key     (empno)
);

create table salesregion
(
    regioncode          varchar(5),
    regiondesc          varchar(128),
    pcbegin             integer,
    pcend               integer,
    regionmgr           integer,
    
    constraint          pk_salesregion
        primary key     (regioncode),
    constraint          fk_salesregion_employee
        foreign key     (regionmgr)
        references      employee(empno)
);

create table customer 
(
    custno              integer,
    name                varchar(255),
    address             varchar(12),
    city                 varchar (255),
    
    constraint          pk_customer
        primary key     (custno)
);

create table custorder
(
    orderno            integer,
    custno             integer,
    salesrep           integer,
    orderdate          smalldatetime,
    deliverydate       smalldatetime,
    paydate            smalldatetime,
    
    constraint          pk_custorder
        primary key     (orderno),
    constraint          fk_custorder_customer
        foreign key     (custno)
        references      customer(custno),
    constraint          fk_custorder_employee
        foreign key     (salesrep)
        references      employee(empno)
);

create table product
(
    prodno              integer,
    proddesc            varchar(255) not null,
    catcode             varchar(32) not null,
    
    constraint          pk_product
        primary key     (prodno)
);

create table orderline
(
    orderno            integer,
    prodno             integer,
    quantity           integer,
    price              numeric(8,2),
    linetotal          numeric(8,2)
    
    constraint          pk_orderline
        primary key     (orderno, prodno),
    constraint          fk_orderline_custorder
        foreign key     (orderno)
        references      custorder(orderno),
    constraint          fk_orderline_product
        foreign key     (prodno)
        references      product(prodno)
);

insert into employee values (801, 'Herman');
insert into employee values (802, 'Klaas' );
insert into employee values (803, 'Gerda' );
insert into employee values (804, 'Bertha');
insert into employee values (805, 'Harrie');
insert into employee values (806, 'Karel' );

insert into salesregion values ('REHV' , 'Eindhoven', 5600, 5699, 802);
insert into salesregion values ('RHMD' , 'Helmond',   5700, 5799, 803);
insert into salesregion values ('GVGH' , 'Veghel',    5460, 5499, 806);

insert into customer values (11, 'Jansen',         '5645KZ1',      'Eindhoven');
insert into customer values (12, 'Rademakers',     '5625BT24',     'Eindhoven');
insert into customer values (13, 'Heiden, van der','5701HT21',     'Helmond'  );
insert into customer values (14, 'Kraymans',       '5472ZK103',    'Erp'      );
insert into customer values (15, 'Boer, de',       '5463ZK1003',   'Veghel'   );
insert into customer values (16, 'Velzenmaker',    '5625BT24',     'Eindhoven');
insert into customer values (17, 'Jansen',         '5701TT17',     'Helmond'  );
insert into customer values (18, 'Bocht',          '5798ZK177',    'Laarbeek' );
insert into customer values (19, 'Zuur',           '5463KK103',    'Veghel'   );
insert into customer values (20, 'Bakermans',      '5631PK10',     'Waalre'   );

insert into custorder values (1002, 16, 805, '2017-01-07', '2017-01-09', '2017-01-17');
insert into custorder values (1001, 15, 805, '2017-01-06', '2017-01-09', '2017-01-18');
insert into custorder values (1003, 13, 806, '2017-01-08', '2017-01-13', '2017-01-29');
insert into custorder values (1004, 19, 806, '2017-01-14', '2017-01-20', '2017-01-24');
insert into custorder values (1005, 17, 803, '2017-01-19', '2017-01-23', '2017-01-26');
insert into custorder values (1006, 11, 801, '2017-01-20', '2017-01-23', '2017-01-30');
insert into custorder values (1007, 17, 802, '2017-01-20', '2017-01-25', '2017-01-28');
insert into custorder values (1008, 16, 801, '2017-01-21', '2017-01-24', '2017-02-10');
insert into custorder values (1009, 16, 803, '2017-01-22', '2017-01-25', '2017-01-30');
insert into custorder values (1010, 12, 804, '2017-01-22', '2017-01-27', '2017-02-23');
insert into custorder values (1011, 12, 803, '2017-01-23', '2017-01-25', '2017-02-09');
insert into custorder values (1012, 13, 806, '2017-01-25', '2017-01-30', '2017-02-06');
insert into custorder values (1013, 18, 801, '2017-01-25', '2017-01-28', '2017-02-12');
insert into custorder values (1014, 19, 806, '2017-01-27', '2017-01-31', '2017-02-11');
insert into custorder values (1015, 11, 803, '2017-01-28', '2017-01-31', '2017-02-14');
insert into custorder values (1016, 19, 805, '2017-02-04', '2017-02-06', '2017-02-18');
insert into custorder values (1017, 14, 804, '2017-02-04', '2017-02-05', '2017-02-15');
insert into custorder values (1018, 11, 801, '2017-02-05', '2017-02-10', '2017-02-21');
insert into custorder values (1019, 15, 805, '2017-02-05', '2017-02-08', '2017-02-14');
insert into custorder values (1020, 16, 802, '2017-02-06', '2017-02-10', '2017-02-19');
insert into custorder values (1021, 11, 805, '2017-02-06', '2017-02-10', '2017-03-05');
insert into custorder values (1022, 17, 802, '2017-02-07', '2017-02-14', '2017-02-18');
insert into custorder values (1023, 19, 801, '2017-02-10', '2017-02-11', '2017-02-19');
insert into custorder values (1024, 11, 802, '2017-02-11', '2017-02-15', '2017-03-08');
insert into custorder values (1025, 11, 804, '2017-02-12', '2017-02-15', '2017-03-01');
insert into custorder values (1026, 17, 805, '2017-02-12', '2017-02-14', '2017-03-06');
insert into custorder values (1027, 14, 806, '2017-02-15', '2017-02-17', '2017-02-26');
insert into custorder values (1028, 16, 804, '2017-02-17', '2017-02-18', '2017-03-11');
insert into custorder values (1029, 13, 806, '2017-02-17', '2017-02-22', '2017-03-05');
insert into custorder values (1030, 13, 806, '2017-02-18', '2017-02-20', '2017-03-12');
insert into custorder values (1031, 15, 805, '2017-02-27', '2017-03-01', '2017-03-25');
insert into custorder values (1032, 11, 803, '2017-03-03', '2017-03-07', '2017-03-10');
insert into custorder values (1033, 12, 802, '2017-03-04', '2017-03-07', '2017-04-04');
insert into custorder values (1034, 11, 806, '2017-03-05', '2017-03-10', '2017-03-25');
insert into custorder values (1035, 15, 804, '2017-03-06', '2017-03-13', '2017-03-21');
insert into custorder values (1036, 14, 804, '2017-03-09', '2017-03-11', '2017-03-23');
insert into custorder values (1037, 15, 802, '2017-03-09', '2017-03-16', '2017-03-31');
insert into custorder values (1038, 12, 803, '2017-03-11', '2017-03-18', '2017-03-21');
insert into custorder values (1039, 11, 803, '2017-03-14', '2017-03-16', '2017-04-02');
insert into custorder values (1040, 20, 804, '2017-03-15', '2017-03-18', '2017-03-23');
insert into custorder values (1041, 17, 806, '2017-03-17', '2017-03-22', '2017-04-13');
insert into custorder values (1042, 18, 802, '2017-03-17', '2017-03-19', '2017-04-06');
insert into custorder values (1043, 16, 803, '2017-03-18', '2017-03-19', '2017-03-21');
insert into custorder values (1044, 13, 804, '2017-03-20', '2017-03-23', '2017-04-15');
insert into custorder values (1045, 14, 801, '2017-03-20', '2017-03-25', '2017-03-29');
insert into custorder values (1046, 16, 802, '2017-03-23', '2017-03-26', '2017-04-17');
insert into custorder values (1047, 18, 805, '2017-03-23', '2017-03-28', '2017-04-09');
insert into custorder values (1048, 16, 801, '2017-03-27', '2017-04-03', '2017-04-23');
insert into custorder values (1049, 11, 806, '2017-03-28', '2017-04-03', '2017-04-12');
insert into custorder values (1050, 15, 801, '2017-03-30', '2017-04-04', '2017-04-18');
insert into custorder values (1051, 12, 802, '2017-03-31', '2017-04-05', '2017-04-16');
insert into custorder values (1052, 13, 803, '2017-04-04', '2017-04-11', '2017-05-07');
insert into custorder values (1053, 19, 806, '2017-04-06', '2017-04-10', '2017-04-15');
insert into custorder values (1054, 19, 802, '2017-04-09', '2017-04-14', '2017-05-03');
insert into custorder values (1055, 18, 802, '2017-04-11', '2017-04-14', '2017-04-16');
insert into custorder values (1056, 20, 803, '2017-04-13', '2017-04-18', '2017-04-26');
insert into custorder values (1057, 17, 805, '2017-04-16', '2017-04-19', '2017-05-13');
insert into custorder values (1058, 12, 805, '2017-04-18', '2017-04-20', '2017-04-24');
insert into custorder values (1059, 20, 801, '2017-04-21', '2017-04-22', '2017-05-05');
insert into custorder values (1060, 15, 802, '2017-04-21', '2017-04-27', '2017-05-24');
insert into custorder values (1061, 12, 801, '2017-04-28', '2017-04-30', '2017-05-03');
insert into custorder values (1062, 13, 801, '2017-05-05', '2017-05-10', '2017-05-19');
insert into custorder values (1063, 11, 806, '2017-05-09', '2017-05-13', '2017-06-09');
insert into custorder values (1064, 14, 806, '2017-05-10', '2017-05-16', '2017-05-23');
insert into custorder values (1065, 11, 804, '2017-05-17', '2017-05-19', '2017-06-07');
insert into custorder values (1066, 13, 801, '2017-05-18', '2017-05-24', '2017-06-09');
insert into custorder values (1067, 16, 803, '2017-05-21', '2017-05-28', '2017-06-03');
insert into custorder values (1068, 12, 804, '2017-05-23', '2017-05-26', '2017-06-22');
insert into custorder values (1069, 12, 803, '2017-05-28', '2017-06-04', '2017-07-02');
insert into custorder values (1070, 18, 802, '2017-06-01', '2017-06-03', '2017-06-14');
insert into custorder values (1071, 13, 803, '2017-06-02', '2017-06-07', '2017-06-19');
insert into custorder values (1072, 12, 804, '2017-06-05', '2017-06-06', '2017-06-19');
insert into custorder values (1073, 17, 803, '2017-06-06', '2017-06-08', '2017-06-13');
insert into custorder values (1074, 17, 801, '2017-06-09', '2017-06-16', '2017-06-26');
insert into custorder values (1075, 20, 803, '2017-06-12', '2017-06-13', '2017-07-03');
insert into custorder values (1076, 14, 801, '2017-06-13', '2017-06-20', '2017-07-11');
insert into custorder values (1077, 15, 803, '2017-06-13', '2017-06-15', '2017-06-25');
insert into custorder values (1078, 20, 803, '2017-06-15', '2017-06-19', '2017-07-04');
insert into custorder values (1079, 19, 802, '2017-06-17', '2017-06-23', '2017-07-13');
insert into custorder values (1080, 14, 801, '2017-06-22', '2017-06-27', '2017-07-05');
insert into custorder values (1081, 14, 803, '2017-06-22', '2017-06-27', '2017-07-21');
insert into custorder values (1082, 20, 802, '2017-06-22', '2017-06-24', '2017-07-17');
insert into custorder values (1083, 20, 802, '2017-06-23', '2017-06-25', '2017-07-03');
insert into custorder values (1084, 18, 804, '2017-06-27', '2017-07-04', '2017-07-14');
insert into custorder values (1085, 15, 804, '2017-06-27', '2017-07-02', '2017-07-06');
insert into custorder values (1086, 16, 803, '2017-07-01', '2017-07-04', '2017-07-16');
insert into custorder values (1087, 16, 802, '2017-07-04', '2017-07-10', '2017-08-01');
insert into custorder values (1088, 14, 803, '2017-07-06', '2017-07-09', '2017-07-15');
insert into custorder values (1089, 16, 802, '2017-07-12', '2017-07-15', '2017-07-20');
insert into custorder values (1090, 20, 803, '2017-07-12', '2017-07-15', '2017-08-12');
insert into custorder values (1091, 14, 804, '2017-07-14', '2017-07-17', '2017-08-12');
insert into custorder values (1092, 16, 804, '2017-07-21', '2017-07-26', '2017-08-06');
insert into custorder values (1093, 19, 806, '2017-07-23', '2017-07-30', '2017-08-23');
insert into custorder values (1094, 16, 805, '2017-07-26', '2017-07-27', '2017-08-02');
insert into custorder values (1095, 16, 803, '2017-07-26', '2017-07-30', '2017-08-04');
insert into custorder values (1096, 11, 803, '2017-07-26', '2017-07-30', '2017-08-23');
insert into custorder values (1097, 17, 806, '2017-08-01', '2017-08-04', '2017-08-31');
insert into custorder values (1098, 11, 806, '2017-08-03', '2017-08-10', '2017-08-25');
insert into custorder values (1099, 20, 805, '2017-08-04', '2017-08-10', '2017-08-31');
insert into custorder values (1100, 12, 803, '2017-08-06', '2017-08-10', '2017-09-13');
insert into custorder values (1101, 13, 806, '2017-08-11', '2017-08-17', '2017-09-04');
insert into custorder values (1102, 18, 801, '2017-08-13', '2017-08-16', '2017-09-05');
insert into custorder values (1103, 19, 801, '2017-08-17', '2017-08-19', '2017-09-13');
insert into custorder values (1104, 20, 802, '2017-08-18', '2017-08-19', '2017-08-23');
insert into custorder values (1105, 11, 801, '2017-08-20', '2017-08-25', '2017-09-24');
insert into custorder values (1106, 15, 802, '2017-08-26', '2017-08-30', '2017-09-19');
insert into custorder values (1107, 18, 806, '2017-09-21', '2017-09-25', '2017-09-30');
insert into custorder values (1108, 19, 804, '2017-09-24', '2017-10-01', '2017-10-07');
insert into custorder values (1109, 16, 803, '2017-09-24', '2017-09-26', '2017-10-14');
insert into custorder values (1110, 15, 802, '2017-09-26', '2017-10-02', '2017-10-23');
insert into custorder values (1111, 17, 805, '2017-09-28', '2017-10-03', '2017-10-14');
insert into custorder values (1112, 16, 806, '2017-10-01', '2017-10-05', '2017-10-13');
insert into custorder values (1113, 19, 805, '2017-10-04', '2017-10-11', '2017-10-22');
insert into custorder values (1114, 18, 802, '2017-10-05', '2017-10-06', '2017-10-20');
insert into custorder values (1115, 17, 803, '2017-10-05', '2017-10-10', '2017-11-01');
insert into custorder values (1116, 18, 802, '2017-10-06', '2017-10-08', '2017-10-14');
insert into custorder values (1117, 17, 805, '2017-10-08', '2017-10-10', '2017-10-12');
insert into custorder values (1118, 12, 805, '2017-10-09', '2017-10-12', '2017-11-07');
insert into custorder values (1119, 13, 805, '2017-10-11', '2017-10-15', '2017-11-09');
insert into custorder values (1120, 17, 804, '2017-10-12', '2017-10-18', '2017-11-23');
insert into custorder values (1121, 18, 804, '2017-10-15', '2017-10-17', '2017-11-14');
insert into custorder values (1122, 13, 802, '2017-10-17', '2017-10-20', '2017-11-13');
insert into custorder values (1123, 13, 803, '2017-10-18', '2017-10-20', '2017-11-13');
insert into custorder values (1124, 11, 802, '2017-10-21', '2017-10-28', '2017-11-04');
insert into custorder values (1125, 17, 802, '2017-10-23', '2017-10-25', '2017-11-06');
insert into custorder values (1126, 14, 803, '2017-10-23', '2017-10-30', '2017-11-08');
insert into custorder values (1127, 11, 804, '2017-10-23', '2017-10-26', '2017-11-13');
insert into custorder values (1128, 12, 803, '2017-10-27', '2017-11-01', '2017-11-10');
insert into custorder values (1129, 20, 804, '2017-10-31', '2017-11-05', '2017-11-22');
insert into custorder values (1130, 18, 805, '2017-11-01', '2017-11-07', '2017-12-04');
insert into custorder values (1131, 12, 801, '2017-11-02', '2017-11-03', '2017-11-07');
insert into custorder values (1132, 20, 801, '2017-11-08', '2017-11-11', '2017-11-16');
insert into custorder values (1133, 19, 806, '2017-11-08', '2017-11-14', '2017-12-02');
insert into custorder values (1134, 17, 802, '2017-11-10', '2017-11-15', '2017-11-29');
insert into custorder values (1135, 20, 806, '2017-11-11', '2017-11-17', '2017-11-28');
insert into custorder values (1136, 13, 801, '2017-11-13', '2017-11-16', '2017-12-16');
insert into custorder values (1137, 16, 802, '2017-11-14', '2017-11-15', '2017-11-23');
insert into custorder values (1138, 13, 806, '2017-11-17', '2017-11-22', '2017-12-02');
insert into custorder values (1139, 19, 803, '2017-11-17', '2017-11-24', '2017-12-17');
insert into custorder values (1140, 13, 806, '2017-11-19', '2017-11-23', '2017-11-27');
insert into custorder values (1141, 14, 801, '2017-11-19', '2017-11-23', '2017-12-19');
insert into custorder values (1142, 11, 802, '2017-11-24', '2017-11-28', '2017-12-14');
insert into custorder values (1143, 15, 806, '2017-11-24', '2017-12-01', '2017-12-27');
insert into custorder values (1144, 15, 802, '2017-11-27', '2017-11-29', '2017-12-08');
insert into custorder values (1145, 14, 802, '2017-11-28', '2017-11-30', '2017-12-08');
insert into custorder values (1146, 14, 804, '2017-11-30', '2017-12-04', '2017-12-23');
insert into custorder values (1147, 13, 804, '2017-12-03', '2017-12-06', '2017-12-14');
insert into custorder values (1148, 19, 801, '2017-12-04', '2017-12-06', '2017-12-25');
insert into custorder values (1149, 18, 806, '2017-12-08', '2017-12-14', '2017-12-21');
insert into custorder values (1150, 14, 806, '2017-12-08', '2017-12-10', '2017-12-31');
insert into custorder values (1151, 19, 805, '2017-12-09', '2017-12-16', '2017-12-26');
insert into custorder values (1152, 11, 803, '2017-12-15', '2017-12-19', '2018-01-17');
insert into custorder values (1153, 18, 806, '2017-12-15', '2017-12-16', '2017-12-29');
insert into custorder values (1154, 13, 806, '2017-12-15', '2017-12-18', '2018-01-16');
insert into custorder values (1155, 14, 806, '2017-12-17', '2017-12-21', '2018-01-10');
insert into custorder values (1156, 18, 806, '2017-12-17', '2017-12-19', '2017-12-25');
insert into custorder values (1157, 15, 801, '2017-12-18', '2017-12-25', '2018-01-18');
insert into custorder values (1158, 15, 803, '2017-12-19', '2017-12-25', '2018-01-12');
insert into custorder values (1159, 17, 806, '2017-12-20', '2017-12-24', '2017-12-31');
insert into custorder values (1160, 14, 804, '2017-12-23', '2017-12-27', '2018-01-03');
insert into custorder values (1161, 19, 803, '2017-12-25', '2017-12-31', '2018-01-18');
insert into custorder values (1162, 16, 805, '2017-12-31', '2018-01-05', '2018-01-10');
insert into custorder values (1163, 12, 801, '2018-01-03', '2018-01-04', '2018-01-22');
insert into custorder values (1164, 20, 805, '2018-01-04', '2018-01-09', '2018-02-21');
insert into custorder values (1165, 11, 801, '2018-01-04', '2018-01-08', '2018-01-19');
insert into custorder values (1166, 19, 801, '2018-01-06', '2018-01-08', '2018-01-25');
insert into custorder values (1167, 16, 805, '2018-01-08', '2018-01-13', '2018-02-05');
insert into custorder values (1168, 13, 804, '2018-01-12', '2018-01-16', '2018-02-13');
insert into custorder values (1169, 14, 802, '2018-01-17', '2018-01-22', '2018-02-08');
insert into custorder values (1170, 19, 802, '2018-01-20', '2018-01-22', '2018-02-07');
insert into custorder values (1171, 15, 804, '2018-01-20', '2018-01-24', '2018-02-21');
insert into custorder values (1172, 17, 805, '2018-01-21', '2018-01-23', '2018-02-11');
insert into custorder values (1173, 14, 806, '2018-01-21', '2018-01-23', '2018-01-30');
insert into custorder values (1174, 12, 804, '2018-01-22', '2018-01-23', '2018-01-28');
insert into custorder values (1175, 14, 801, '2018-01-28', '2018-02-02', '2018-02-11');
insert into custorder values (1176, 15, 806, '2018-01-28', '2018-02-01', '2018-03-03');
insert into custorder values (1177, 12, 805, '2018-02-02', '2018-02-04', '2018-02-14');
insert into custorder values (1178, 11, 803, '2018-02-04', '2018-02-10', '2018-02-22');
insert into custorder values (1179, 12, 803, '2018-02-07', '2018-02-13', '2018-02-28');
insert into custorder values (1180, 14, 806, '2018-02-09', '2018-02-12', '2018-02-17');
insert into custorder values (1181, 18, 802, '2018-02-14', '2018-02-17', '2018-03-02');
insert into custorder values (1182, 14, 801, '2018-02-23', '2018-03-01', '2018-03-05');
insert into custorder values (1183, 14, 801, '2018-02-24', '2018-02-25', '2018-03-20');
insert into custorder values (1184, 11, 805, '2018-02-24', '2018-02-28', '2018-03-22');
insert into custorder values (1185, 18, 806, '2018-02-25', '2018-03-03', '2018-03-22');
insert into custorder values (1186, 20, 803, '2018-02-27', '2018-03-03', '2018-03-17');
insert into custorder values (1187, 11, 802, '2018-03-19', '2018-03-23', '2018-05-08');
insert into custorder values (1188, 16, 804, '2018-03-20', '2018-03-23', '2018-03-29');
insert into custorder values (1189, 13, 801, '2018-03-24', '2018-03-28', '2018-04-23');
insert into custorder values (1190, 15, 801, '2018-03-28', '2018-03-31', '2018-04-13');
insert into custorder values (1191, 13, 803, '2018-03-29', '2018-04-02', '2018-04-13');
insert into custorder values (1192, 12, 801, '2018-03-29', '2018-04-01', '2018-04-11');
insert into custorder values (1193, 15, 804, '2018-03-31', '2018-04-01', '2018-05-01');
insert into custorder values (1194, 11, 804, '2018-04-01', '2018-04-07', '2018-04-16');
insert into custorder values (1195, 13, 806, '2018-04-02', '2018-04-06', '2018-04-23');
insert into custorder values (1196, 13, 806, '2018-04-17', '2018-04-19', '2018-05-13');
insert into custorder values (1197, 16, 805, '2018-04-18', '2018-04-25', '2018-05-09');
insert into custorder values (1198, 14, 801, '2018-04-18', '2018-04-24', '2018-05-07');
insert into custorder values (1199, 17, 801, '2018-04-19', '2018-04-21', '2018-04-25');
insert into custorder values (1200, 19, 805, '2018-04-22', '2018-04-28', '2018-05-16');
insert into custorder values (1201, 12, 803, '2018-04-23', '2018-04-25', '2018-05-22');
insert into custorder values (1202, 20, 804, '2018-04-27', '2018-04-28', '2018-05-24');
insert into custorder values (1203, 14, 805, '2018-04-28', '2018-05-03', '2018-05-05');
insert into custorder values (1204, 13, 803, '2018-05-04', '2018-05-09', '2018-05-30');
insert into custorder values (1205, 20, 801, '2018-05-05', '2018-05-09', '2018-05-14');
insert into custorder values (1206, 19, 804, '2018-05-06', '2018-05-12', '2018-05-20');
insert into custorder values (1207, 19, 804, '2018-05-14', '2018-05-16', '2018-05-20');
insert into custorder values (1208, 16, 802, '2018-05-15', '2018-05-21', '2018-06-07');
insert into custorder values (1209, 19, 805, '2018-05-19', '2018-05-25', '2018-06-17');
insert into custorder values (1210, 19, 806, '2018-05-21', '2018-05-22', '2018-05-27');
insert into custorder values (1211, 19, 804, '2018-05-23', '2018-05-26', '2018-06-01');
insert into custorder values (1212, 14, 802, '2018-05-30', '2018-06-01', '2018-06-29');
insert into custorder values (1213, 12, 806, '2018-05-31', '2018-06-01', '2018-06-21');
insert into custorder values (1214, 13, 806, '2018-06-01', '2018-06-07', '2018-06-17');
insert into custorder values (1215, 11, 805, '2018-06-06', '2018-06-10', '2018-06-26');
insert into custorder values (1216, 17, 803, '2018-06-07', '2018-06-12', '2018-06-27');
insert into custorder values (1217, 15, 801, '2018-06-12', '2018-06-19', '2018-07-01');
insert into custorder values (1218, 12, 806, '2018-06-16', '2018-06-21', '2018-07-16');
insert into custorder values (1219, 19, 805, '2018-06-16', '2018-06-19', '2018-07-17');
insert into custorder values (1220, 16, 801, '2018-06-21', '2018-06-23', '2018-07-08');
insert into custorder values (1221, 14, 806, '2018-06-22', '2018-06-25', '2018-07-10');
insert into custorder values (1222, 13, 805, '2018-06-23', '2018-06-30', '2018-07-12');
insert into custorder values (1223, 19, 803, '2018-06-25', '2018-06-26', '2018-07-18');
insert into custorder values (1224, 13, 805, '2018-06-25', '2018-06-30', '2018-07-13');
insert into custorder values (1225, 17, 801, '2018-06-26', '2018-06-30', '2018-07-04');
insert into custorder values (1226, 12, 805, '2018-06-26', '2018-07-03', '2018-07-14');
insert into custorder values (1227, 13, 802, '2018-06-29', '2018-07-04', '2018-07-24');
insert into custorder values (1228, 13, 801, '2018-07-04', '2018-07-11', '2018-07-29');
insert into custorder values (1229, 14, 803, '2018-07-06', '2018-07-10', '2018-08-08');
insert into custorder values (1230, 12, 804, '2018-07-07', '2018-07-09', '2018-07-28');
insert into custorder values (1231, 19, 802, '2018-07-09', '2018-07-12', '2018-07-31');
insert into custorder values (1232, 12, 802, '2018-07-11', '2018-07-15', '2018-08-04');
insert into custorder values (1233, 17, 802, '2018-07-11', '2018-07-15', '2018-07-29');
insert into custorder values (1234, 19, 806, '2018-07-13', '2018-07-14', '2018-08-04');
insert into custorder values (1235, 11, 802, '2018-07-13', '2018-07-16', '2018-08-02');
insert into custorder values (1236, 15, 804, '2018-07-13', '2018-07-18', '2018-08-16');
insert into custorder values (1237, 11, 803, '2018-07-16', '2018-07-18', '2018-08-14');
insert into custorder values (1238, 18, 806, '2018-07-18', '2018-07-21', '2018-07-30');
insert into custorder values (1239, 17, 801, '2018-07-20', '2018-07-27', '2018-08-18');
insert into custorder values (1240, 16, 803, '2018-07-24', '2018-07-26', '2018-08-15');
insert into custorder values (1241, 16, 801, '2018-07-25', '2018-07-29', '2018-08-13');
insert into custorder values (1242, 15, 805, '2018-07-30', '2018-08-03', '2018-08-09');
insert into custorder values (1243, 20, 804, '2018-08-03', '2018-08-05', '2018-09-01');
insert into custorder values (1244, 20, 802, '2018-08-05', '2018-08-06', '2018-08-13');
insert into custorder values (1245, 18, 805, '2018-08-07', '2018-08-12', '2018-09-04');
insert into custorder values (1246, 13, 803, '2018-08-08', '2018-08-13', '2018-08-18');
insert into custorder values (1247, 11, 802, '2018-08-08', '2018-08-13', '2018-08-30');
insert into custorder values (1248, 20, 803, '2018-08-08', '2018-08-11', '2018-08-25');
insert into custorder values (1249, 17, 803, '2018-08-11', '2018-08-12', '2018-09-03');
insert into custorder values (1250, 15, 806, '2018-08-14', '2018-08-19', '2018-08-29');
insert into custorder values (1251, 19, 806, '2018-08-16', '2018-08-20', '2018-09-11');
insert into custorder values (1252, 15, 806, '2018-08-25', '2018-08-27', '2018-09-10');
insert into custorder values (1253, 13, 805, '2018-08-27', '2018-09-02', '2018-09-28');
insert into custorder values (1254, 17, 801, '2018-08-30', '2018-09-02', '2018-09-10');
insert into custorder values (1255, 19, 806, '2018-08-31', '2018-09-06', '2018-10-01');
insert into custorder values (1256, 19, 801, '2018-09-03', '2018-09-05', '2018-09-09');
insert into custorder values (1257, 12, 804, '2018-09-05', '2018-09-07', '2018-10-07');
insert into custorder values (1258, 18, 805, '2018-09-08', '2018-09-14', '2018-10-07');
insert into custorder values (1259, 14, 801, '2018-09-16', '2018-09-17', '2018-09-21');
insert into custorder values (1260, 20, 802, '2018-09-16', '2018-09-21', '2018-10-01');
insert into custorder values (1261, 19, 805, '2018-09-18', '2018-09-21', '2018-10-08');
insert into custorder values (1262, 14, 806, '2018-09-19', '2018-09-23', '2018-10-14');
insert into custorder values (1263, 12, 804, '2018-09-19', '2018-09-25', '2018-10-08');
insert into custorder values (1264, 11, 801, '2018-09-20', '2018-09-25', '2018-09-30');
insert into custorder values (1265, 12, 803, '2018-09-20', '2018-09-21', '2018-10-02');
insert into custorder values (1266, 13, 801, '2018-09-21', '2018-09-23', '2018-10-05');
insert into custorder values (1267, 11, 802, '2018-09-21', '2018-09-27', '2018-10-26');
insert into custorder values (1268, 20, 804, '2018-09-22', '2018-09-27', '2018-10-01');
insert into custorder values (1269, 18, 803, '2018-09-24', '2018-09-28', '2018-10-04');
insert into custorder values (1270, 20, 801, '2018-09-29', '2018-10-02', '2018-10-23');
insert into custorder values (1271, 16, 805, '2018-09-29', '2018-10-01', '2018-10-19');
insert into custorder values (1272, 18, 804, '2018-10-03', '2018-10-09', '2018-10-26');
insert into custorder values (1273, 13, 802, '2018-10-03', '2018-10-07', '2018-10-14');
insert into custorder values (1274, 17, 803, '2018-10-07', '2018-10-10', '2018-11-05');
insert into custorder values (1275, 19, 802, '2018-10-07', '2018-10-11', '2018-10-28');
insert into custorder values (1276, 11, 802, '2018-10-08', '2018-10-13', '2018-11-06');
insert into custorder values (1277, 11, 802, '2018-10-12', '2018-10-14', '2018-10-30');
insert into custorder values (1278, 16, 801, '2018-10-13', '2018-10-20', '2018-11-15');
insert into custorder values (1279, 17, 803, '2018-10-18', '2018-10-21', '2018-10-30');
insert into custorder values (1280, 12, 804, '2018-10-21', '2018-10-25', '2018-11-21');
insert into custorder values (1281, 15, 802, '2018-10-22', '2018-10-26', '2018-11-01');
insert into custorder values (1282, 13, 801, '2018-10-26', '2018-10-27', '2018-11-16');
insert into custorder values (1283, 13, 805, '2018-10-31', '2018-11-04', '2018-11-27');
insert into custorder values (1284, 12, 805, '2018-11-01', '2018-11-03', '2018-11-15');
insert into custorder values (1285, 11, 805, '2018-11-01', '2018-11-03', '2018-11-18');
insert into custorder values (1286, 18, 806, '2018-11-05', '2018-11-11', '2018-12-04');
insert into custorder values (1287, 16, 806, '2018-11-06', '2018-11-09', '2018-11-28');
insert into custorder values (1288, 19, 803, '2018-11-06', '2018-11-12', '2018-11-17');
insert into custorder values (1289, 12, 801, '2018-11-12', '2018-11-14', '2018-11-22');
insert into custorder values (1290, 14, 806, '2018-11-15', '2018-11-20', '2018-11-29');
insert into custorder values (1291, 19, 803, '2018-11-16', '2018-11-21', '2018-11-30');
insert into custorder values (1292, 20, 805, '2018-11-17', '2018-11-19', '2018-12-24');
insert into custorder values (1293, 16, 802, '2018-11-19', '2018-11-21', '2018-12-01');
insert into custorder values (1294, 14, 803, '2018-11-19', '2018-11-22', '2018-12-01');
insert into custorder values (1295, 19, 805, '2018-11-19', '2018-11-24', '2018-12-22');
insert into custorder values (1296, 17, 806, '2018-11-20', '2018-11-24', '2018-12-19');
insert into custorder values (1297, 14, 806, '2018-11-26', '2018-12-02', '2019-01-01');
insert into custorder values (1298, 17, 803, '2018-11-29', '2018-12-01', '2018-12-31');
insert into custorder values (1299, 12, 804, '2018-11-30', '2018-12-03', '2018-12-15');
insert into custorder values (1300, 18, 802, '2018-12-04', '2018-12-08', '2018-12-31');
insert into custorder values (1301, 13, 806, '2018-12-07', '2018-12-13', '2019-01-10');
insert into custorder values (1302, 15, 806, '2018-12-07', '2018-12-11', '2019-01-05');
insert into custorder values (1303, 19, 805, '2018-12-11', '2018-12-14', '2019-01-01');
insert into custorder values (1304, 12, 802, '2018-12-12', '2018-12-13', '2018-12-27');
insert into custorder values (1305, 18, 804, '2018-12-13', '2018-12-17', '2018-12-21');
insert into custorder values (1306, 13, 803, '2018-12-18', '2018-12-19', '2018-12-23');
insert into custorder values (1307, 15, 801, '2018-12-18', '2018-12-23', '2018-12-31');
insert into custorder values (1308, 12, 803, '2018-12-18', '2018-12-20', NULL        );
insert into custorder values (1309, 15, 806, '2018-12-24', '2018-12-26', '2019-01-21');
insert into custorder values (1310, 12, 802, '2018-12-26', '2018-12-30', '2019-01-14');
insert into custorder values (1311, 15, 803, '2018-12-28', '2019-01-01', '2019-01-06');
insert into custorder values (1312, 18, 804, '2019-01-01', '2019-01-04', '2019-01-18');
insert into custorder values (1313, 18, 804, '2019-01-03', '2019-01-07', '2019-01-22');
insert into custorder values (1314, 16, 802, '2019-01-11', '2019-01-16', '2019-02-04');
insert into custorder values (1315, 11, 803, '2019-01-12', '2019-01-19', '2019-02-13');
insert into custorder values (1316, 11, 802, '2019-01-12', '2019-01-19', '2019-02-02');
insert into custorder values (1317, 13, 805, '2019-01-17', '2019-01-20', '2019-02-01');
insert into custorder values (1318, 19, 802, '2019-01-25', '2019-01-28', '2019-02-23');
insert into custorder values (1319, 15, 806, '2019-02-02', '2019-02-06', '2019-02-23');
insert into custorder values (1320, 12, 802, '2019-02-03', '2019-02-08', '2019-02-20');
insert into custorder values (1321, 18, 802, '2019-02-05', '2019-02-09', '2019-03-13');
insert into custorder values (1322, 18, 802, '2019-02-05', '2019-02-09', '2019-03-10');
insert into custorder values (1323, 18, 806, '2019-02-06', '2019-02-11', NULL        );
insert into custorder values (1324, 20, 802, '2019-02-11', '2019-02-14', '2019-03-03');
insert into custorder values (1325, 14, 806, '2019-02-11', '2019-02-15', '2019-02-25');
insert into custorder values (1326, 14, 803, '2019-02-19', '2019-02-20', '2019-02-27');
insert into custorder values (1327, 11, 804, '2019-02-23', '2019-03-01', '2019-03-27');
insert into custorder values (1328, 20, 803, '2019-02-27', '2019-03-03', '2019-04-02');
insert into custorder values (1329, 15, 806, '2019-02-28', '2019-03-04', '2019-03-28');
insert into custorder values (1330, 17, 801, '2019-03-08', '2019-03-12', '2019-04-07');
insert into custorder values (1331, 17, 803, '2019-03-13', '2019-03-19', '2019-04-14');
insert into custorder values (1332, 11, 801, '2019-03-15', '2019-03-16', '2019-04-03');
insert into custorder values (1333, 13, 805, '2019-03-15', '2019-03-19', '2019-04-07');
insert into custorder values (1334, 11, 803, '2019-03-15', '2019-03-17', '2019-03-27');
insert into custorder values (1335, 17, 805, '2019-03-16', '2019-03-22', '2019-03-30');
insert into custorder values (1336, 16, 805, '2019-03-23', '2019-03-28', '2019-04-02');
insert into custorder values (1337, 18, 806, '2019-03-25', '2019-03-29', '2019-04-04');
insert into custorder values (1338, 12, 805, '2019-04-02', '2019-04-04', '2019-05-02');
insert into custorder values (1339, 18, 803, '2019-04-05', '2019-04-11', '2019-04-18');
insert into custorder values (1340, 15, 803, '2019-04-05', '2019-04-11', '2019-05-11');
insert into custorder values (1341, 13, 803, '2019-04-11', '2019-04-15', '2019-05-12');
insert into custorder values (1342, 18, 802, '2019-04-13', '2019-04-15', '2019-04-25');
insert into custorder values (1343, 18, 804, '2019-04-17', '2019-04-21', '2019-05-05');
insert into custorder values (1344, 19, 805, '2019-04-17', '2019-04-21', '2019-04-29');
insert into custorder values (1345, 19, 805, '2019-04-21', '2019-04-27', '2019-05-10');
insert into custorder values (1346, 14, 805, '2019-04-26', '2019-04-30', '2019-05-14');
insert into custorder values (1347, 16, 801, '2019-04-26', '2019-05-03', '2019-05-23');
insert into custorder values (1348, 16, 805, '2019-05-01', '2019-05-06', '2019-05-25');
insert into custorder values (1349, 12, 801, '2019-05-08', '2019-05-11', '2019-05-21');
insert into custorder values (1350, 16, 806, '2019-05-09', '2019-05-13', '2019-06-07');
insert into custorder values (1351, 14, 805, '2019-05-18', '2019-05-23', '2019-06-15');
insert into custorder values (1352, 12, 805, '2019-05-23', '2019-05-27', '2019-06-06');
insert into custorder values (1353, 16, 802, '2019-05-28', '2019-05-29', '2019-06-13');
insert into custorder values (1354, 20, 804, '2019-05-30', '2019-06-02', '2019-06-29');
insert into custorder values (1355, 15, 804, '2019-05-30', '2019-06-04', '2019-06-10');
insert into custorder values (1356, 18, 801, '2019-06-01', '2019-06-04', '2019-07-01');
insert into custorder values (1357, 18, 802, '2019-06-07', '2019-06-09', '2019-07-02');
insert into custorder values (1358, 19, 802, '2019-06-07', '2019-06-11', '2019-07-17');
insert into custorder values (1359, 19, 801, '2019-06-08', '2019-06-10', '2019-06-19');
insert into custorder values (1360, 13, 805, '2019-06-12', '2019-06-15', '2019-06-26');
insert into custorder values (1361, 19, 802, '2019-06-21', '2019-06-24', '2019-07-17');
insert into custorder values (1362, 15, 803, '2019-06-29', '2019-07-04', '2019-07-30');
insert into custorder values (1363, 17, 804, '2019-07-01', '2019-07-05', '2019-07-22');
insert into custorder values (1364, 13, 803, '2019-07-02', '2019-07-05', '2019-07-10');
insert into custorder values (1365, 17, 805, '2019-07-07', '2019-07-08', '2019-07-18');
insert into custorder values (1366, 19, 805, '2019-07-10', '2019-07-11', '2019-07-27');
insert into custorder values (1367, 18, 801, '2019-07-10', '2019-07-14', '2019-07-18');
insert into custorder values (1368, 14, 802, '2019-07-11', '2019-07-14', '2019-08-11');
insert into custorder values (1369, 14, 804, '2019-07-12', '2019-07-18', '2019-08-14');
insert into custorder values (1370, 13, 804, '2019-07-13', '2019-07-20', '2019-08-14');
insert into custorder values (1371, 11, 801, '2019-07-14', '2019-07-17', '2019-07-31');
insert into custorder values (1372, 17, 805, '2019-07-17', '2019-07-20', '2019-08-01');
insert into custorder values (1373, 15, 801, '2019-07-19', '2019-07-21', '2019-08-15');
insert into custorder values (1374, 13, 802, '2019-07-22', '2019-07-26', '2019-08-16');
insert into custorder values (1375, 13, 802, '2019-07-24', '2019-07-30', '2019-08-06');
insert into custorder values (1376, 12, 803, '2019-07-25', '2019-07-31', '2019-08-24');
insert into custorder values (1377, 16, 805, '2019-07-25', '2019-07-26', '2019-08-20');
insert into custorder values (1378, 11, 802, '2019-07-26', '2019-08-01', '2019-08-14');
insert into custorder values (1379, 12, 806, '2019-07-28', '2019-08-04', '2019-08-09');
insert into custorder values (1380, 14, 803, '2019-07-28', '2019-08-03', '2019-08-09');
insert into custorder values (1381, 17, 806, '2019-07-31', '2019-08-03', NULL        );
insert into custorder values (1382, 14, 804, '2019-07-31', '2019-08-07', '2019-08-26');
insert into custorder values (1383, 16, 801, '2019-08-02', '2019-08-05', '2019-08-26');
insert into custorder values (1384, 11, 803, '2019-08-02', '2019-08-06', '2019-08-30');
insert into custorder values (1385, 15, 802, '2019-08-06', '2019-08-09', '2019-08-15');
insert into custorder values (1386, 16, 803, '2019-08-08', '2019-08-11', '2019-08-29');
insert into custorder values (1387, 12, 802, '2019-08-08', '2019-08-12', '2019-09-06');
insert into custorder values (1388, 11, 802, '2019-08-10', '2019-08-11', '2019-08-15');
insert into custorder values (1389, 15, 804, '2019-08-10', '2019-08-16', '2019-09-06');
insert into custorder values (1390, 18, 802, '2019-08-15', '2019-08-20', '2019-08-29');
insert into custorder values (1391, 19, 802, '2019-08-17', '2019-08-20', '2019-09-07');
insert into custorder values (1392, 20, 803, '2019-08-17', '2019-08-20', '2019-09-11');
insert into custorder values (1393, 13, 806, '2019-08-19', '2019-08-23', '2019-09-16');
insert into custorder values (1394, 17, 805, '2019-08-19', '2019-08-22', '2019-09-15');
insert into custorder values (1395, 16, 806, '2019-08-25', '2019-08-27', '2019-09-02');
insert into custorder values (1396, 13, 801, '2019-08-28', '2019-09-04', '2019-09-09');
insert into custorder values (1397, 12, 806, '2019-08-28', '2019-08-29', '2019-09-18');
insert into custorder values (1398, 15, 805, '2019-08-29', '2019-08-31', '2019-09-08');
insert into custorder values (1399, 14, 806, '2019-08-30', '2019-08-31', '2019-09-14');
insert into custorder values (1400, 18, 805, '2019-08-30', '2019-09-03', '2019-09-22');
insert into custorder values (1401, 11, 806, '2019-09-02', '2019-09-07', '2019-09-12');
insert into custorder values (1402, 11, 802, '2019-09-02', '2019-09-09', '2019-09-30');
insert into custorder values (1403, 18, 804, '2019-09-03', '2019-09-07', '2019-09-22');
insert into custorder values (1404, 16, 803, '2019-09-03', '2019-09-09', '2019-09-18');
insert into custorder values (1405, 18, 805, '2019-09-04', '2019-09-11', '2019-10-08');
insert into custorder values (1406, 14, 806, '2019-09-06', '2019-09-12', '2019-10-05');
insert into custorder values (1407, 13, 805, '2019-09-10', '2019-09-16', '2019-09-24');
insert into custorder values (1408, 17, 802, '2019-09-11', '2019-09-12', '2019-09-16');
insert into custorder values (1409, 11, 804, '2019-09-12', '2019-09-17', '2019-10-14');
insert into custorder values (1410, 15, 806, '2019-09-13', '2019-09-20', '2019-10-07');
insert into custorder values (1411, 13, 806, '2019-09-14', '2019-09-19', '2019-10-12');
insert into custorder values (1412, 13, 805, '2019-09-19', '2019-09-25', '2019-10-18');
insert into custorder values (1413, 14, 804, '2019-09-19', '2019-09-20', '2019-10-18');
insert into custorder values (1414, 12, 806, '2019-09-28', '2019-10-01', '2019-10-06');
insert into custorder values (1415, 11, 806, '2019-10-03', '2019-10-08', '2019-11-03');
insert into custorder values (1416, 15, 803, '2019-10-12', '2019-10-17', '2019-11-10');
insert into custorder values (1417, 19, 803, '2019-10-16', '2019-10-21', '2019-11-11');
insert into custorder values (1418, 15, 801, '2019-10-21', '2019-10-26', '2019-11-19');
insert into custorder values (1419, 13, 802, '2019-10-26', '2019-10-28', '2019-11-15');
insert into custorder values (1420, 18, 805, '2019-10-27', '2019-11-03', '2019-11-30');
insert into custorder values (1421, 15, 803, '2019-10-29', '2019-11-03', '2019-11-21');
insert into custorder values (1422, 14, 802, '2019-11-01', '2019-11-05', '2019-11-15');
insert into custorder values (1423, 14, 806, '2019-11-04', '2019-11-08', '2019-11-13');
insert into custorder values (1424, 19, 806, '2019-11-21', '2019-11-25', '2019-11-30');
insert into custorder values (1425, 11, 806, '2019-11-27', '2019-11-29', '2019-12-13');
insert into custorder values (1426, 12, 803, '2019-11-30', '2019-12-04', '2019-12-10');
insert into custorder values (1427, 11, 802, '2019-12-06', NULL        , NULL        );
insert into custorder values (1428, 14, 804, '2019-12-07', '2019-12-11', NULL        );
insert into custorder values (1429, 18, 802, '2019-12-08', '2019-12-09', '2019-12-27');
insert into custorder values (1430, 11, 805, '2019-12-10', '2019-12-15', NULL        );
insert into custorder values (1431, 18, 803, '2019-12-11', '2019-12-13', NULL        );
insert into custorder values (1432, 18, 805, '2019-12-15', '2019-12-20', '2019-12-25');
insert into custorder values (1433, 20, 806, '2019-12-15', '2019-12-22', NULL        );
insert into custorder values (1434, 13, 804, '2019-12-16', '2019-12-22', '2019-12-26');
insert into custorder values (1435, 15, 803, '2019-12-17', '2019-12-21', '2020-01-08');
insert into custorder values (1436, 12, 806, '2019-12-17', NULL        , NULL        );
insert into custorder values (1437, 12, 804, '2019-12-22', '2019-12-24', '2019-12-29');
insert into custorder values (1438, 16, 806, '2019-12-26', '2020-01-01', NULL        );
insert into custorder values (1439, 15, 804, '2019-12-26', NULL        , NULL        );

insert into product values (401, 'Caviar',                    'lux');
insert into product values (402, 'Goose Liver',               'lux');
insert into product values (403, 'Fruit Yogurt Strawberry',   'zuv');
insert into product values (404, 'Full Yogurt',               'zuv');
insert into product values (405, 'Low Fat Quark',             'zuv');
insert into product values (406, 'Soymilk Organic',           'bio');
insert into product values (407, 'Sweetbread',                'lux');
insert into product values (408, 'Chocolat Soymilk Organic',  'bio');
insert into product values (409, 'Fruit Yogurt Mango',        'zuv');
insert into product values (410, 'Vanilla Soymilk Organic',   'bio');
insert into product values (411, 'Sweetened Soymilk Organic', 'bio');

insert into orderline values
    (1001, 408, 9, 16.25, 146.25),
    (1002, 407, 6, 12.95, 77.70),
    (1002, 410, 15, 21.00, 315.00),
    (1003, 401, 18, 21.50, 387.00),
    (1004, 406, 7, 7.50, 52.50),
    (1005, 406, 19, 7.50, 142.50),
    (1006, 411, 21, 19.95, 418.95),
    (1007, 401, 16, 21.50, 344.00),
    (1008, 410, 8, 21.00, 168.00),
    (1009, 401, 5, 21.50, 107.50),
    (1009, 402, 20, 38.95, 779.00),
    (1009, 408, 6, 16.25, 97.50),
    (1010, 410, 18, 21.00, 378.00),
    (1011, 403, 14, 16.25, 227.50),
    (1012, 402, 7, 38.95, 272.65),
    (1013, 411, 9, 19.95, 179.55),
    (1014, 401, 22, 21.50, 473.00),
    (1014, 405, 9, 8.95, 80.55),
    (1014, 409, 23, 16.25, 373.75),
    (1015, 410, 9, 21.00, 189.00),
    (1016, 409, 6, 16.25, 97.50),
    (1017, 404, 18, 11.50, 207.00),
    (1017, 405, 14, 8.95, 125.30),
    (1018, 401, 21, 21.50, 451.50),
    (1019, 409, 10, 16.25, 162.50),
    (1020, 409, 11, 16.25, 178.75),
    (1020, 411, 20, 19.95, 399.00),
    (1021, 408, 7, 16.25, 113.75),
    (1022, 404, 17, 11.50, 195.50),
    (1023, 401, 8, 21.50, 172.00),
    (1024, 410, 17, 21.00, 357.00),
    (1025, 410, 5, 21.00, 105.00),
    (1026, 402, 6, 38.95, 233.70),
    (1027, 409, 21, 16.25, 341.25),
    (1028, 405, 11, 8.95, 98.45),
    (1029, 401, 18, 21.50, 387.00),
    (1030, 411, 8, 19.95, 159.60),
    (1031, 401, 11, 21.50, 236.50),
    (1031, 404, 18, 11.50, 207.00),
    (1031, 409, 21, 16.25, 341.25),
    (1032, 405, 7, 8.95, 62.65),
    (1032, 411, 16, 19.95, 319.20),
    (1033, 406, 6, 7.50, 45.00),
    (1034, 406, 8, 7.50, 60.00),
    (1035, 410, 14, 21.00, 294.00),
    (1036, 402, 16, 38.95, 623.20),
    (1037, 410, 9, 21.00, 189.00),
    (1038, 404, 24, 11.50, 276.00),
    (1039, 402, 21, 38.95, 817.95),
    (1039, 407, 9, 12.95, 116.55),
    (1039, 409, 8, 16.25, 130.00),
    (1039, 411, 24, 19.95, 478.80),
    (1040, 410, 5, 21.00, 105.00),
    (1041, 409, 15, 16.25, 243.75),
    (1042, 411, 9, 19.95, 179.55),
    (1043, 411, 6, 19.95, 119.70),
    (1044, 404, 11, 11.50, 126.50),
    (1045, 408, 11, 16.25, 178.75),
    (1046, 401, 23, 21.50, 494.50),
    (1046, 405, 24, 8.95, 214.80),
    (1047, 405, 12, 8.95, 107.40),
    (1048, 407, 12, 12.95, 155.40),
    (1049, 402, 7, 38.95, 272.65),
    (1050, 402, 16, 38.95, 623.20),
    (1051, 406, 20, 7.50, 150.00),
    (1052, 409, 11, 16.25, 178.75),
    (1053, 406, 15, 7.50, 112.50),
    (1054, 402, 4, 38.95, 155.80),
    (1055, 409, 9, 16.25, 146.25),
    (1056, 406, 6, 7.50, 45.00),
    (1056, 411, 11, 19.95, 219.45),
    (1057, 411, 5, 19.95, 99.75),
    (1058, 411, 14, 19.95, 279.30),
    (1059, 408, 23, 16.25, 373.75),
    (1060, 405, 15, 8.95, 134.25),
    (1061, 406, 10, 7.50, 75.00),
    (1062, 407, 15, 12.95, 194.25),
    (1063, 407, 23, 12.95, 297.85),
    (1064, 406, 17, 7.50, 127.50),
    (1064, 408, 32, 16.25, 520.00),
    (1064, 409, 13, 16.25, 211.25),
    (1065, 404, 12, 11.50, 138.00),
    (1066, 410, 6, 21.00, 126.00),
    (1067, 401, 6, 21.50, 129.00),
    (1068, 401, 22, 21.50, 473.00),
    (1069, 410, 18, 21.00, 378.00),
    (1070, 406, 15, 7.50, 112.50),
    (1071, 401, 9, 21.50, 193.50),
    (1072, 406, 10, 7.50, 75.00),
    (1073, 405, 26, 8.95, 232.70),
    (1074, 404, 6, 11.50, 69.00),
    (1074, 405, 21, 8.95, 187.95),
    (1074, 407, 13, 12.95, 168.35),
    (1075, 409, 7, 16.25, 113.75),
    (1076, 408, 12, 16.25, 195.00),
    (1077, 411, 15, 19.95, 299.25),
    (1078, 403, 15, 16.25, 243.75),
    (1079, 406, 11, 7.50, 82.50),
    (1080, 405, 22, 8.95, 196.90),
    (1081, 405, 5, 8.95, 44.75),
    (1082, 409, 12, 16.25, 195.00),
    (1083, 401, 7, 21.50, 150.50),
    (1083, 402, 6, 38.95, 233.70),
    (1083, 404, 23, 11.50, 264.50),
    (1084, 404, 19, 11.50, 218.50),
    (1085, 406, 19, 7.50, 142.50),
    (1086, 411, 6, 19.95, 119.70),
    (1087, 404, 21, 11.50, 241.50),
    (1088, 403, 12, 16.25, 195.00),
    (1089, 403, 11, 16.25, 178.75),
    (1090, 407, 22, 12.95, 284.90),
    (1091, 411, 7, 19.95, 139.65),
    (1092, 410, 7, 21.00, 147.00),
    (1093, 402, 15, 38.95, 584.25),
    (1094, 405, 21, 8.95, 187.95),
    (1095, 409, 5, 16.25, 81.25),
    (1096, 404, 24, 11.50, 276.00),
    (1097, 410, 12, 21.00, 252.00),
    (1098, 404, 19, 11.50, 218.50),
    (1099, 401, 23, 21.50, 494.50),
    (1099, 406, 9, 7.50, 67.50),
    (1099, 411, 21, 19.95, 418.95),
    (1100, 405, 13, 8.95, 116.35),
    (1101, 406, 19, 7.50, 142.50),
    (1102, 403, 30, 16.25, 487.50),
    (1103, 408, 21, 16.25, 341.25),
    (1103, 410, 9, 21.00, 189.00),
    (1104, 406, 11, 7.50, 82.50),
    (1105, 410, 20, 21.00, 420.00),
    (1106, 407, 11, 12.95, 142.45),
    (1107, 402, 11, 38.95, 428.45),
    (1107, 403, 20, 16.25, 325.00),
    (1108, 407, 17, 12.95, 220.15),
    (1109, 402, 9, 38.95, 350.55),
    (1109, 404, 17, 11.50, 195.50),
    (1109, 406, 22, 7.50, 165.00),
    (1110, 410, 13, 21.00, 273.00),
    (1111, 403, 18, 16.25, 292.50),
    (1112, 408, 14, 16.25, 227.50),
    (1113, 403, 13, 16.25, 211.25),
    (1114, 405, 9, 8.95, 80.55),
    (1115, 401, 21, 21.50, 451.50),
    (1115, 406, 22, 7.50, 165.00),
    (1115, 407, 13, 12.95, 168.35),
    (1116, 405, 6, 8.95, 53.70),
    (1117, 404, 5, 11.50, 57.50),
    (1118, 410, 19, 21.00, 399.00),
    (1119, 404, 6, 11.50, 69.00),
    (1120, 401, 8, 21.50, 172.00),
    (1121, 401, 23, 21.50, 494.50),
    (1122, 407, 10, 12.95, 129.50),
    (1123, 401, 13, 21.50, 279.50),
    (1123, 409, 10, 16.25, 162.50),
    (1124, 409, 23, 16.25, 373.75),
    (1125, 405, 23, 8.95, 205.85),
    (1126, 406, 23, 7.50, 172.50),
    (1127, 402, 19, 38.95, 740.05),
    (1128, 410, 23, 21.00, 483.00),
    (1129, 405, 10, 8.95, 89.50),
    (1130, 405, 15, 8.95, 134.25),
    (1130, 408, 15, 16.25, 243.75),
    (1130, 409, 5, 16.25, 81.25),
    (1130, 410, 2, 21.00, 42.00),
    (1131, 409, 5, 16.25, 81.25),
    (1132, 411, 22, 19.95, 438.90),
    (1133, 404, 15, 11.50, 172.50),
    (1134, 409, 6, 16.25, 97.50),
    (1135, 404, 23, 11.50, 264.50),
    (1136, 407, 5, 12.95, 64.75),
    (1137, 402, 6, 38.95, 233.70),
    (1138, 403, 2, 16.25, 32.50),
    (1138, 410, 12, 21.00, 252.00),
    (1139, 410, 22, 21.00, 462.00),
    (1140, 405, 19, 8.95, 170.05),
    (1141, 403, 21, 16.25, 341.25),
    (1142, 403, 6, 16.25, 97.50),
    (1143, 407, 12, 12.95, 155.40),
    (1144, 406, 10, 7.50, 75.00),
    (1145, 405, 13, 8.95, 116.35),
    (1146, 402, 8, 38.95, 311.60),
    (1146, 403, 14, 16.25, 227.50),
    (1146, 406, 15, 7.50, 112.50),
    (1147, 409, 8, 16.25, 130.00),
    (1148, 405, 2, 8.95, 17.90),
    (1149, 409, 7, 16.25, 113.75),
    (1150, 403, 6, 16.25, 97.50),
    (1151, 402, 12, 38.95, 467.40),
    (1152, 404, 6, 11.50, 69.00),
    (1153, 407, 19, 12.95, 246.05),
    (1154, 407, 17, 12.95, 220.15),
    (1155, 406, 7, 7.50, 52.50),
    (1156, 405, 21, 8.95, 187.95),
    (1157, 402, 13, 38.95, 506.35),
    (1158, 411, 7, 19.95, 139.65),
    (1159, 405, 5, 8.95, 44.75),
    (1160, 410, 5, 21.00, 105.00),
    (1161, 404, 18, 11.50, 207.00),
    (1162, 401, 17, 21.50, 365.50),
    (1163, 411, 23, 19.95, 458.85),
    (1164, 411, 21, 19.95, 418.95),
    (1165, 408, 18, 16.95, 305.10),
    (1166, 401, 15, 21.50, 322.50),
    (1167, 410, 18, 21.00, 378.00),
    (1168, 406, 5, 7.50, 37.50),
    (1169, 411, 2, 19.95, 39.90),
    (1170, 404, 17, 11.50, 195.50),
    (1171, 404, 18, 11.50, 207.00),
    (1172, 402, 15, 39.95, 599.25),
    (1173, 406, 11, 7.50, 82.50),
    (1174, 406, 12, 7.50, 90.00),
    (1175, 406, 18, 7.50, 135.00),
    (1176, 405, 20, 8.95, 179.00),
    (1177, 405, 24, 8.95, 214.80),
    (1177, 408, 9, 16.95, 152.55),
    (1177, 410, 7, 21.00, 147.00),
    (1177, 411, 16, 19.95, 319.20),
    (1178, 405, 7, 8.95, 62.65),
    (1179, 401, 7, 21.50, 150.50),
    (1180, 408, 16, 16.95, 271.20),
    (1181, 402, 14, 39.95, 559.30),
    (1181, 411, 10, 19.95, 199.50),
    (1182, 408, 5, 16.95, 84.75),
    (1183, 407, 2, 12.95, 25.90),
    (1184, 410, 14, 21.00, 294.00),
    (1185, 403, 15, 16.25, 243.75),
    (1186, 408, 15, 16.95, 254.25),
    (1187, 408, 5, 16.95, 84.75),
    (1187, 410, 7, 22.50, 157.50),
    (1188, 405, 7, 8.95, 62.65),
    (1189, 404, 18, 11.50, 207.00),
    (1190, 408, 6, 16.95, 101.70),
    (1191, 409, 12, 16.25, 195.00),
    (1192, 401, 9, 21.50, 193.50),
    (1193, 401, 23, 21.50, 494.50),
    (1194, 404, 20, 11.50, 230.00),
    (1195, 406, 21, 8.25, 173.25),
    (1196, 402, 11, 39.95, 439.45),
    (1197, 402, 5, 39.95, 199.75),
    (1198, 401, 8, 21.50, 172.00),
    (1198, 404, 13, 11.50, 149.50),
    (1198, 406, 13, 8.25, 107.25),
    (1198, 407, 13, 12.95, 168.35),
    (1198, 408, 12, 16.95, 203.40),
    (1199, 402, 17, 39.95, 679.15),
    (1200, 410, 8, 22.50, 180.00),
    (1201, 405, 20, 8.95, 179.00),
    (1201, 411, 15, 19.95, 299.25),
    (1202, 402, 9, 39.95, 359.55),
    (1203, 410, 19, 22.50, 427.50),
    (1204, 405, 23, 8.95, 205.85),
    (1205, 402, 21, 39.95, 838.95),
    (1206, 407, 9, 12.95, 116.55),
    (1207, 402, 22, 39.95, 878.90),
    (1208, 409, 14, 16.25, 227.50),
    (1209, 406, 28, 8.25, 231.00),
    (1210, 408, 9, 16.95, 152.55),
    (1211, 411, 8, 19.95, 159.60),
    (1212, 406, 8, 8.25, 66.00),
    (1213, 404, 19, 11.50, 218.50),
    (1214, 410, 21, 22.50, 472.50),
    (1215, 406, 10, 8.25, 82.50),
    (1216, 407, 7, 12.95, 90.65),
    (1217, 410, 18, 22.50, 405.00),
    (1218, 407, 24, 12.95, 310.80),
    (1219, 407, 24, 12.95, 310.80),
    (1220, 407, 21, 12.95, 271.95),
    (1221, 411, 10, 19.95, 199.50),
    (1222, 403, 5, 16.25, 81.25),
    (1223, 401, 18, 21.50, 387.00),
    (1224, 401, 24, 21.50, 516.00),
    (1225, 401, 23, 21.50, 494.50),
    (1226, 407, 12, 12.95, 155.40),
    (1227, 409, 23, 16.25, 373.75),
    (1228, 402, 9, 39.95, 359.55),
    (1229, 403, 12, 16.25, 195.00),
    (1229, 407, 5, 12.95, 64.75),
    (1230, 404, 8, 11.50, 92.00),
    (1231, 406, 15, 8.25, 123.75),
    (1232, 411, 23, 19.95, 458.85),
    (1233, 402, 19, 39.95, 759.05),
    (1233, 404, 12, 11.50, 138.00),
    (1233, 405, 16, 8.95, 143.20),
    (1234, 405, 10, 8.95, 89.50),
    (1235, 401, 22, 21.50, 473.00),
    (1236, 404, 8, 11.50, 92.00),
    (1237, 401, 23, 21.50, 494.50),
    (1238, 409, 7, 16.25, 113.75),
    (1239, 410, 17, 22.50, 382.50),
    (1240, 403, 2, 16.25, 32.50),
    (1241, 408, 2, 17.50, 35.00),
    (1242, 409, 9, 16.25, 146.25),
    (1243, 401, 21, 21.50, 451.50),
    (1244, 410, 23, 22.50, 517.50),
    (1245, 402, 23, 39.95, 918.85),
    (1246, 411, 22, 19.95, 438.90),
    (1247, 406, 8, 8.25, 66.00),
    (1248, 402, 10, 39.95, 399.50),
    (1249, 408, 8, 17.50, 140.00),
    (1250, 403, 24, 19.25, 462.00),
    (1251, 401, 6, 21.50, 129.00),
    (1251, 407, 23, 12.95, 297.85),
    (1252, 402, 2, 39.95, 79.90),
    (1252, 404, 15, 11.50, 172.50),
    (1253, 405, 14, 8.95, 125.30),
    (1254, 403, 22, 19.25, 423.50),
    (1255, 401, 18, 21.50, 387.00),
    (1256, 401, 16, 21.50, 344.00),
    (1257, 405, 13, 8.95, 116.35),
    (1258, 405, 8, 8.95, 71.60),
    (1259, 409, 15, 16.25, 243.75),
    (1260, 411, 24, 19.95, 478.80),
    (1261, 407, 9, 12.95, 116.55),
    (1262, 405, 5, 8.95, 44.75),
    (1263, 403, 14, 19.25, 269.50),
    (1264, 411, 20, 19.95, 399.00),
    (1265, 411, 13, 19.95, 259.35),
    (1266, 410, 20, 22.50, 450.00),
    (1267, 411, 9, 19.95, 179.55),
    (1268, 405, 9, 8.95, 80.55),
    (1269, 401, 21, 21.50, 451.50),
    (1269, 411, 14, 19.95, 279.30),
    (1270, 405, 9, 8.95, 80.55),
    (1270, 406, 20, 8.25, 165.00),
    (1270, 409, 15, 16.25, 243.75),
    (1270, 410, 17, 22.50, 382.50),
    (1271, 410, 5, 22.50, 112.50),
    (1272, 410, 21, 22.50, 472.50),
    (1273, 410, 22, 22.50, 495.00),
    (1274, 401, 7, 21.50, 150.50),
    (1274, 402, 16, 39.95, 639.20),
    (1274, 404, 19, 11.50, 218.50),
    (1274, 407, 19, 12.95, 246.05),
    (1274, 409, 3, 16.25, 48.75),
    (1274, 411, 16, 19.95, 319.20),
    (1275, 410, 17, 22.50, 382.50),
    (1276, 411, 16, 19.95, 319.20),
    (1277, 407, 17, 12.95, 220.15),
    (1278, 408, 23, 17.50, 402.50),
    (1279, 405, 24, 8.95, 214.80),
    (1280, 404, 12, 11.50, 138.00),
    (1281, 403, 12, 19.25, 231.00),
    (1282, 403, 7, 19.25, 134.75),
    (1283, 402, 9, 39.95, 359.55),
    (1284, 411, 23, 19.95, 458.85),
    (1285, 401, 18, 21.50, 387.00),
    (1286, 402, 10, 37.00, 370.00),
    (1287, 406, 14, 8.25, 115.50),
    (1288, 402, 7, 37.00, 259.00),
    (1288, 403, 11, 19.25, 211.75),
    (1289, 407, 23, 12.95, 297.85),
    (1290, 403, 9, 19.25, 173.25),
    (1291, 411, 20, 19.95, 399.00),
    (1292, 403, 10, 19.25, 192.50),
    (1293, 403, 9, 19.25, 173.25),
    (1294, 411, 21, 19.95, 418.95),
    (1295, 409, 8, 16.25, 130.00),
    (1296, 407, 6, 12.95, 77.70),
    (1297, 405, 19, 8.95, 170.05),
    (1298, 411, 12, 19.95, 239.40),
    (1299, 411, 28, 19.95, 558.60),
    (1300, 407, 6, 12.95, 77.70),
    (1301, 401, 18, 21.50, 387.00),
    (1302, 401, 16, 21.50, 344.00),
    (1303, 402, 13, 37.00, 481.00),
    (1304, 410, 16, 22.50, 360.00),
    (1305, 411, 5, 19.95, 99.75),
    (1306, 405, 12, 8.95, 107.40),
    (1307, 409, 9, 16.25, 146.25),
    (1308, 405, 22, 8.95, 196.90),
    (1309, 403, 15, 19.25, 288.75),
    (1309, 406, 10, 8.25, 82.50),
    (1310, 404, 8, 11.50, 92.00),
    (1310, 408, 6, 17.50, 105.00),
    (1310, 409, 6, 16.25, 97.50),
    (1311, 405, 21, 8.95, 187.95),
    (1312, 401, 15, 21.50, 322.50),
    (1313, 411, 24, 19.95, 478.80),
    (1314, 404, 13, 11.50, 149.50),
    (1315, 409, 12, 16.25, 195.00),
    (1316, 410, 20, 22.50, 450.00),
    (1317, 405, 18, 8.95, 161.10),
    (1318, 408, 13, 17.50, 227.50),
    (1319, 401, 8, 21.50, 172.00),
    (1320, 406, 3, 8.25, 24.75),
    (1321, 406, 20, 8.25, 165.00),
    (1322, 405, 24, 8.95, 214.80),
    (1323, 407, 7, 12.95, 90.65),
    (1324, 404, 14, 11.50, 161.00),
    (1325, 407, 18, 12.95, 233.10),
    (1326, 405, 21, 8.95, 187.95),
    (1327, 407, 7, 12.95, 90.65),
    (1328, 404, 17, 11.50, 195.50),
    (1329, 408, 5, 17.50, 87.50),
    (1330, 407, 18, 12.95, 233.10),
    (1331, 401, 6, 21.50, 129.00),
    (1332, 405, 20, 8.95, 179.00),
    (1333, 405, 20, 8.95, 179.00),
    (1334, 411, 16, 19.95, 319.20),
    (1335, 403, 3, 15.25, 45.75),
    (1335, 406, 6, 8.25, 49.50),
    (1335, 407, 23, 12.95, 297.85),
    (1335, 408, 13, 17.50, 227.50),
    (1336, 408, 9, 17.50, 157.50),
    (1337, 410, 17, 22.50, 382.50),
    (1338, 408, 20, 17.50, 350.00),
    (1339, 402, 10, 37.00, 370.00),
    (1340, 410, 9, 22.50, 202.50),
    (1341, 408, 12, 17.50, 210.00),
    (1341, 409, 8, 16.25, 130.00),
    (1342, 408, 20, 17.50, 350.00),
    (1343, 408, 16, 17.50, 280.00),
    (1344, 401, 11, 21.50, 236.50),
    (1345, 407, 15, 12.95, 194.25),
    (1346, 401, 9, 21.50, 193.50),
    (1347, 406, 11, 8.25, 90.75),
    (1348, 407, 20, 12.95, 259.00),
    (1349, 409, 17, 16.25, 276.25),
    (1349, 411, 20, 21.95, 439.00),
    (1350, 403, 15, 15.25, 228.75),
    (1351, 409, 24, 16.25, 390.00),
    (1352, 406, 8, 8.25, 66.00),
    (1353, 404, 12, 12.50, 150.00),
    (1354, 401, 15, 21.50, 322.50),
    (1355, 411, 17, 21.95, 373.15),
    (1356, 411, 17, 21.95, 373.15),
    (1357, 411, 6, 21.95, 131.70),
    (1358, 409, 21, 16.25, 341.25),
    (1359, 401, 6, 21.50, 129.00),
    (1359, 406, 10, 8.25, 82.50),
    (1359, 409, 17, 16.25, 276.25),
    (1359, 410, 17, 22.50, 382.50),
    (1360, 410, 18, 22.50, 405.00),
    (1361, 410, 10, 22.50, 225.00),
    (1362, 405, 5, 8.95, 44.75),
    (1363, 406, 14, 8.25, 115.50),
    (1364, 411, 21, 21.95, 460.95),
    (1365, 407, 10, 12.95, 129.50),
    (1366, 411, 8, 21.95, 175.60),
    (1367, 401, 8, 21.50, 172.00),
    (1368, 405, 2, 8.95, 17.90),
    (1368, 407, 6, 12.95, 77.70),
    (1368, 410, 9, 22.50, 202.50),
    (1368, 411, 8, 21.95, 175.60),
    (1369, 402, 24, 37.00, 888.00),
    (1370, 402, 14, 37.00, 518.00),
    (1371, 403, 22, 15.25, 335.50),
    (1372, 410, 22, 22.50, 495.00),
    (1373, 404, 11, 12.50, 137.50),
    (1373, 408, 19, 17.50, 332.50),
    (1374, 410, 14, 22.50, 315.00),
    (1375, 405, 6, 8.95, 53.70),
    (1376, 404, 12, 12.50, 150.00),
    (1377, 407, 5, 12.95, 64.75),
    (1377, 408, 15, 17.50, 262.50),
    (1378, 410, 10, 22.50, 225.00),
    (1379, 404, 14, 12.50, 175.00),
    (1380, 406, 17, 8.25, 140.25),
    (1381, 411, 5, 21.95, 109.75),
    (1382, 407, 9, 12.95, 116.55),
    (1383, 402, 23, 37.00, 851.00),
    (1384, 404, 15, 12.50, 187.50),
    (1385, 401, 5, 21.50, 107.50),
    (1386, 411, 19, 21.95, 417.05),
    (1387, 404, 12, 12.50, 150.00),
    (1388, 405, 17, 8.95, 152.15),
    (1389, 406, 5, 8.25, 41.25),
    (1389, 407, 15, 12.95, 194.25),
    (1389, 408, 9, 17.50, 157.50),
    (1390, 407, 16, 12.95, 207.20),
    (1391, 407, 19, 12.95, 246.05),
    (1392, 409, 10, 16.25, 162.50),
    (1393, 401, 17, 21.50, 365.50),
    (1394, 402, 12, 37.00, 444.00),
    (1395, 408, 16, 17.50, 280.00),
    (1396, 402, 16, 37.00, 592.00),
    (1396, 403, 23, 15.25, 350.75),
    (1396, 406, 9, 8.25, 74.25),
    (1396, 407, 12, 12.95, 155.40),
    (1397, 411, 5, 21.95, 109.75),
    (1398, 406, 11, 8.25, 90.75),
    (1399, 402, 12, 37.00, 444.00),
    (1399, 403, 21, 15.25, 320.25),
    (1400, 406, 6, 8.25, 49.50),
    (1401, 405, 13, 8.95, 116.35),
    (1402, 402, 5, 37.00, 185.00),
    (1403, 402, 14, 37.00, 518.00),
    (1404, 402, 7, 37.00, 259.00),
    (1405, 405, 10, 8.95, 89.50),
    (1406, 401, 17, 21.50, 365.50),
    (1407, 405, 15, 8.95, 134.25),
    (1408, 411, 9, 21.95, 197.55),
    (1409, 411, 24, 21.95, 526.80),
    (1410, 403, 6, 15.25, 91.50),
    (1410, 407, 21, 12.95, 271.95),
    (1411, 410, 10, 22.50, 225.00),
    (1412, 404, 8, 12.50, 100.00),
    (1413, 404, 7, 12.50, 87.50),
    (1414, 402, 7, 37.00, 259.00),
    (1415, 407, 22, 12.95, 284.90),
    (1416, 408, 20, 17.50, 350.00),
    (1417, 403, 11, 15.25, 167.75),
    (1418, 401, 19, 21.50, 408.50),
    (1419, 406, 17, 8.25, 140.25),
    (1420, 407, 21, 12.95, 271.95),
    (1421, 402, 16, 37.00, 592.00),
    (1421, 406, 14, 8.25, 115.50),
    (1421, 410, 20, 22.50, 450.00),
    (1421, 411, 9, 21.95, 197.55),
    (1422, 410, 10, 22.50, 225.00),
    (1423, 402, 19, 37.00, 703.00),
    (1423, 407, 3, 12.95, 38.85),
    (1423, 409, 10, 16.25, 162.50),
    (1424, 409, 12, 16.25, 195.00),
    (1425, 404, 14, 12.50, 175.00),
    (1426, 410, 7, 22.50, 157.50),
    (1427, 408, 22, 17.50, 385.00),
    (1428, 408, 19, 17.50, 332.50),
    (1429, 408, 14, 17.50, 245.00),
    (1430, 405, 11, 8.95, 98.45),
    (1431, 407, 22, 12.95, 284.90),
    (1432, 401, 6, 21.50, 129.00),
    (1432, 407, 28, 12.95, 362.60),
    (1433, 407, 9, 12.95, 116.55),
    (1434, 409, 11, 16.25, 178.75),
    (1435, 411, 6, 21.95, 131.70),
    (1436, 402, 9, 37.00, 333.00),
    (1437, 404, 17, 12.50, 212.50),
    (1437, 405, 3, 8.95, 26.85),
    (1438, 402, 6, 37.00, 222.00),
    (1439, 407, 11, 12.95, 142.45);
go