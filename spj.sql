/* =========================================================
   SPJ 数据库 - SQL Server (MSSQL)
   S = Supplier 供应商, P = Part 零件
   J = Project 项目,   SPJ = 供应关系表
   ========================================================= */

-- 1. 建库
IF DB_ID(N'spj') IS NOT NULL
    DROP DATABASE spj;
GO
CREATE DATABASE spj;
GO
USE spj;
GO

/* ---------------------------------------------------------
   2. 建表
   --------------------------------------------------------- */

-- 供应商表 S
CREATE TABLE S (
    SNO   CHAR(2)      NOT NULL PRIMARY KEY,   -- 供应商代码
    SNAME NVARCHAR(20) NOT NULL,               -- 供应商姓名
    STATUS INT         NULL,                   -- 状态
    CITY  NVARCHAR(20) NULL                    -- 所在城市
);
GO

-- 零件表 P
CREATE TABLE P (
    PNO   CHAR(2)      NOT NULL PRIMARY KEY,   -- 零件代码
    PNAME NVARCHAR(20) NOT NULL,               -- 零件名
    COLOR NVARCHAR(10) NULL,                   -- 颜色
    WEIGHT INT         NULL                    -- 重量
);
GO

-- 项目表 J
CREATE TABLE J (
    JNO   CHAR(2)      NOT NULL PRIMARY KEY,   -- 项目代码
    JNAME NVARCHAR(20) NOT NULL,               -- 项目名
    CITY  NVARCHAR(20) NULL                    -- 所在城市
);
GO

-- 供应关系表 SPJ
CREATE TABLE SPJ (
    SNO CHAR(2) NOT NULL,                      -- 供应商代码
    PNO CHAR(2) NOT NULL,                      -- 零件代码
    JNO CHAR(2) NOT NULL,                      -- 项目代码
    QTY INT     NOT NULL,                      -- 供应数量
    CONSTRAINT PK_SPJ PRIMARY KEY (SNO, PNO, JNO),
    CONSTRAINT FK_SPJ_S FOREIGN KEY (SNO) REFERENCES S(SNO),
    CONSTRAINT FK_SPJ_P FOREIGN KEY (PNO) REFERENCES P(PNO),
    CONSTRAINT FK_SPJ_J FOREIGN KEY (JNO) REFERENCES J(JNO)
);
GO

/* ---------------------------------------------------------
   3. 插入测试数据
   --------------------------------------------------------- */

-- S 供应商
INSERT INTO S (SNO, SNAME, STATUS, CITY) VALUES
(N'S1', N'精诚', 20, N'北京'),
(N'S2', N'盛泰', 10, N'上海'),
(N'S3', N'常青', 30, N'天津'),
(N'S4', N'万能', 20, N'天津'),
(N'S5', N'华宏', 15, N'成都');
GO

-- P 零件
INSERT INTO P (PNO, PNAME, COLOR, WEIGHT) VALUES
(N'P1', N'螺母', N'红', 12),
(N'P2', N'螺栓', N'绿', 17),
(N'P3', N'螺丝刀', N'蓝', 14),
(N'P4', N'螺丝刀', N'红', 14),
(N'P5', N'凸轮', N'蓝', 40),
(N'P6', N'齿轮', N'红', 30);
GO

-- J 项目
INSERT INTO J (JNO, JNAME, CITY) VALUES
(N'J1', N'三建', N'北京'),
(N'J2', N'一汽', N'长春'),
(N'J3', N'弹簧厂', N'天津'),
(N'J4', N'造船厂', N'天津'),
(N'J5', N'机车厂', N'唐山'),
(N'J6', N'无线电厂', N'常州'),
(N'J7', N'半导体厂', N'南京');
GO

-- SPJ 供应关系
INSERT INTO SPJ (SNO, PNO, JNO, QTY) VALUES
(N'S1', N'P1', N'J1', 200),
(N'S1', N'P1', N'J3', 100),
(N'S1', N'P1', N'J4', 700),
(N'S1', N'P2', N'J2', 100),
(N'S2', N'P3', N'J1', 400),
(N'S2', N'P3', N'J2', 200),
(N'S2', N'P3', N'J4', 500),
(N'S2', N'P3', N'J5', 400),
(N'S2', N'P5', N'J1', 400),
(N'S2', N'P5', N'J2', 100),
(N'S3', N'P1', N'J1', 200),
(N'S3', N'P3', N'J1', 200),
(N'S3', N'P4', N'J2', 500),
(N'S4', N'P6', N'J3', 300),
(N'S4', N'P6', N'J7', 300),
(N'S5', N'P2', N'J2', 200),
(N'S5', N'P2', N'J4', 100),
(N'S5', N'P5', N'J5', 500),
(N'S5', N'P5', N'J7', 100),
(N'S5', N'P6', N'J2', 200),
(N'S5', N'P1', N'J4', 1000),
(N'S5', N'P3', N'J4', 1200),
(N'S5', N'P4', N'J4', 800),
(N'S5', N'P5', N'J4', 800),
(N'S5', N'P6', N'J4', 500);
GO

/* ---------------------------------------------------------
   4. 示例查询
   --------------------------------------------------------- */

-- 查询1：所有供应商及其所在城市
SELECT SNO, SNAME, CITY FROM S;
GO

-- 查询2：供应数量大于 400 的供应记录（含供应商名、零件名、项目名）
SELECT spj.SNO, s.SNAME, spj.PNO, p.PNAME, spj.JNO, j.JNAME, spj.QTY
FROM SPJ spj
JOIN S s ON spj.SNO = s.SNO
JOIN P p ON spj.PNO = p.PNO
JOIN J j ON spj.JNO = j.JNO
WHERE spj.QTY > 400
ORDER BY spj.QTY DESC;
GO

-- 查询3：每个项目的零件供应总数量
SELECT j.JNO, j.JNAME, SUM(spj.QTY) AS TotalQTY
FROM J j
JOIN SPJ spj ON j.JNO = spj.JNO
GROUP BY j.JNO, j.JNAME
ORDER BY TotalQTY DESC;
GO

-- 查询4：没有使用天津供应商供应的红色零件的项目名
SELECT JNAME
FROM J
WHERE JNO NOT IN (
    SELECT spj.JNO
    FROM SPJ spj
    JOIN S s ON spj.SNO = s.SNO
    JOIN P p ON spj.PNO = p.PNO
    WHERE s.CITY = N'天津' AND p.COLOR = N'红'
);
GO

-- 查询5：供应了全部零件的供应商名
SELECT s.SNAME
FROM S s
WHERE NOT EXISTS (
    SELECT *
    FROM P p
    WHERE NOT EXISTS (
        SELECT *
        FROM SPJ spj
        WHERE spj.SNO = s.SNO AND spj.PNO = p.PNO
    )
);
GO

-- 查询6：每个供应商供应的零件种类数
SELECT s.SNO, s.SNAME, COUNT(DISTINCT spj.PNO) AS PartKinds
FROM S s
LEFT JOIN SPJ spj ON s.SNO = spj.SNO
GROUP BY s.SNO, s.SNAME;
GO
