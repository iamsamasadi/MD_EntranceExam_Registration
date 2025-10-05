CREATE DATABASE FINAL_DBPROJECT

USE FINAL_DBPROJECT

CREATE TABLE users (
email NVARCHAR(250) PRIMARY KEY,
username NVARCHAR(100) not null,
password NVARCHAR(100) not null
);

CREATE TABLE shahr (
    shahr_id INT PRIMARY KEY,
    shahr_name NVARCHAR(255) NOT NULL
);

CREATE TABLE code_reshte_karshenasi (
    code_reshte_karshenasi_id INT PRIMARY KEY,
    code_reshte_karshenasi_name NVARCHAR(255) NOT NULL
);

CREATE TABLE code_reshte_emtehani (
    code_reshte_emtehani_id INT IDENTITY(1,1) PRIMARY KEY,
    code_reshte_emtehani_name NVARCHAR(255) NOT NULL,
    code_zir_reshte INT,
    FOREIGN KEY (code_zir_reshte) REFERENCES code_reshte_karshenasi(code_reshte_karshenasi_id)
);

CREATE TABLE sabt_nam_konkour (
    nam NVARCHAR(255) NOT NULL,
    nam_khanevadegi NVARCHAR(255) NOT NULL,
	nam_pedar NVARCHAR(20) NOT NULL,
    code_meli INT PRIMARY KEY,
    shomare_shenasname_id INT NOT NULL,
    mahal_sodor_shenasname_id INT,
    jensiat NVARCHAR(10) NOT NULL,
    tarikh_tavalod DATE NOT NULL,
    code_karshenasi INT,
    code_emtehani INT,
    code_posti INT NOT NULL,
    shomare_hamrah INT NOT NULL,
    shomare_sabet INT NOT NULL,
    email NVARCHAR(255) NOT NULL,
    FOREIGN KEY (mahal_sodor_shenasname_id) REFERENCES shahr(shahr_id),
    FOREIGN KEY (code_karshenasi) REFERENCES code_reshte_karshenasi(code_reshte_karshenasi_id),
    FOREIGN KEY (code_emtehani) REFERENCES code_reshte_emtehani(code_reshte_emtehani_id)
);
CREATE TABLE users (
email NVARCHAR(250) PRIMARY KEY,
username NVARCHAR(100) not null,
password NVARCHAR(100) not null
);

CREATE TABLE shahr (
    shahr_id INT PRIMARY KEY,
    shahr_name NVARCHAR(255) NOT NULL
);

CREATE TABLE code_reshte_karshenasi (
    code_reshte_karshenasi_id INT PRIMARY KEY,
    code_reshte_karshenasi_name NVARCHAR(255) NOT NULL
);

CREATE TABLE code_reshte_emtehani (
    code_reshte_emtehani_id INT IDENTITY(1,1) PRIMARY KEY,
    code_reshte_emtehani_name NVARCHAR(255) NOT NULL,
    code_zir_reshte INT,
    FOREIGN KEY (code_zir_reshte) REFERENCES code_reshte_karshenasi(code_reshte_karshenasi_id)
);

CREATE TABLE sabt_nam_konkour (
    nam NVARCHAR(255) NOT NULL,
    nam_khanevadegi NVARCHAR(255) NOT NULL,
	nam_pedar NVARCHAR(20) NOT NULL,
    code_meli INT PRIMARY KEY,
    shomare_shenasname_id INT NOT NULL,
    mahal_sodor_shenasname_id INT,
    jensiat NVARCHAR(10) NOT NULL,
    tarikh_tavalod DATE NOT NULL,
    code_karshenasi INT,
    code_emtehani INT,
    code_posti INT NOT NULL,
    shomare_hamrah INT NOT NULL,
    shomare_sabet INT NOT NULL,
    email NVARCHAR(255) NOT NULL,
    FOREIGN KEY (mahal_sodor_shenasname_id) REFERENCES shahr(shahr_id),
    FOREIGN KEY (code_karshenasi) REFERENCES code_reshte_karshenasi(code_reshte_karshenasi_id),
    FOREIGN KEY (code_emtehani) REFERENCES code_reshte_emtehani(code_reshte_emtehani_id)
);


INSERT INTO shahr VALUES
(1111, N'Tehran'),
(2222, N'Guilan'),
(3333, N'Mazandaran'),
(4444, N'Mashhad'),
(5555, N'Isfahan'),
(6666, N'Shiraz'),
(7777, N'Karaj'),
(8888, N'Tabriz'),
(9999, N'Yazd');


INSERT INTO code_reshte_karshenasi VALUES
(1000, N'مهندسی کامپیوتر'),
(1100, N'مهندسی برق'),
(1200, N'مهندسی شیمی'),
(1300, N'مهندسی صنایع'),
(1400, N'مهندسی عمران'),
(1500, N'مهندسی مکانیک'),
(1600, N'مهندسی نساجی');

INSERT INTO code_reshte_emtehani (code_reshte_emtehani_name, code_zir_reshte) VALUES
(N'شبکه های کامپیوتری', 1000),
(N'علوم داده', 1000),
(N'هوش مصنوعی و رباتیک', 1000),
(N'بیوانفورماتیک', 1000),
(N'نرم افزار', 1000),
(N'طراحی و ساخت خودرو', 1500),
(N'طراحی کاربردی', 1500),
(N'ساخت و تولید', 1500),
(N'کامپوزیت', 1500),
(N'احتراق', 1500),
(N'سازه', 1400),
(N'زلزله', 1400),
(N'حمل و نقل', 1400),
(N'مهندسی و مدیریت ساخت', 1400),
(N'مهندسی و مدیریت منابع آب', 1400),
(N'الیاف', 1600),
(N'پوشاک', 1600),
(N'مدیریت تولید', 1600),
(N'شیمی نساجی و رنگ', 1600),
(N'فناوری نساجی', 1600),
(N'آینده پژوهی', 1300),
(N'لجستیک و زنجیره تامین', 1300),
(N'مدیریت پروژه', 1300),
(N'سیستم های سلامت', 1300),
(N'سیستم های مالی', 1300),
(N'پلیمر', 1200),
(N'نانوفناوری', 1200),
(N'زیست پزشکی', 1200),
(N'طراحی فرایند', 1200),
(N'صنایع غذایی', 1200),
(N'مدار های مجتمع الکترونیک', 1100),
(N'مخابرات امن و رمزگذاری', 1100),
(N'کنترل', 1100),
(N'رادار', 1100),
(N'مخابرات سیستم', 1100);
