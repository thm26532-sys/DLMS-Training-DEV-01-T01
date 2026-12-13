/* ============================================================================
   «·„‘—Ê⁄: ‰Ÿ«„ ≈œ«—… „Œ »— «·√”‰«‰ «· œ—Ì»Ì (DLMS)
   «· ﬂ·Ì›: DEV-01-T01
   ﬁ«⁄œ… «·»Ì«‰« : DLMS_Training
   ============================================================================ */

-- 1. ≈‰‘«¡ ﬁ«⁄œ… «·»Ì«‰« 
IF DB_ID(N'DLMS_Training') IS NULL
BEGIN
    CREATE DATABASE DLMS_Training;
END
GO

USE DLMS_Training;
GO

-- 2. ≈‰‘«¡ ÃœÊ· «·›‰ÌÌ‰ (Technicians)
IF OBJECT_ID(N'dbo.Technicians', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Technicians
    (
        technician_id   INT IDENTITY(1,1) NOT NULL,
        technician_name NVARCHAR(100)     NOT NULL,
        CONSTRAINT PK_Technicians PRIMARY KEY CLUSTERED (technician_id)
    );
END
GO

-- 3. ≈‰‘«¡ ÃœÊ· √Ê«„— «·⁄„· (WorkOrders) „⁄ ﬁÌÊœ PRIMARY KEY ÊUNIQUE ÊFOREIGN KEY
IF OBJECT_ID(N'dbo.WorkOrders', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.WorkOrders
    (
        work_order_id    INT IDENTITY(1,1) NOT NULL,
        reference_number NVARCHAR(40)      NOT NULL,
        work_type        NVARCHAR(120)     NOT NULL,
        technician_id    INT               NOT NULL,
        CONSTRAINT PK_WorkOrders PRIMARY KEY CLUSTERED (work_order_id),
        CONSTRAINT UQ_WorkOrders_ReferenceNumber UNIQUE (reference_number),
        CONSTRAINT FK_WorkOrders_Technicians FOREIGN KEY (technician_id)
            REFERENCES dbo.Technicians (technician_id)
    );
END
GO

-- 4. ≈œŒ«· »Ì«‰«  «·›‰ÌÌ‰ (≈–« ﬂ«‰ «·ÃœÊ· ›«—€«)
IF NOT EXISTS (SELECT 1 FROM dbo.Technicians)
BEGIN
    INSERT INTO dbo.Technicians (technician_name)
    VALUES
        (N'√Õ„œ «·”«·„'),
        (N'”«·„ «·Õ—»Ì'),
        (N'„Õ„Êœ «·⁄ Ì»Ì');
END
GO

-- 5. ≈œŒ«· √Ê«„— «·⁄„· «· Ã—Ì»Ì… («·«Œ »«— —ﬁ„ 3)
INSERT INTO dbo.WorkOrders (reference_number, work_type, technician_id)
VALUES
    (N'WO-DLMS-101', N' ’‰Ì⁄  «Ã “Ì—ﬂÊ‰Ì«', 1),
    (N'WO-DLMS-102', N' —ﬂÌ» Ã”— »Ê—”·Ì‰', 2),
    (N'WO-DLMS-103', N' ⁄œÌ· Ê≈’·«Õ ÿﬁ„ ⁄·ÊÌ', 3);
GO

SELECT work_order_id, reference_number, work_type, technician_id
FROM dbo.WorkOrders;
GO

-- 6. ⁄—÷ √Ê«„— «·⁄„· „⁄ √”„«¡ «·›‰ÌÌ‰ »«” Œœ«„ INNER JOIN («·«Œ »«— —ﬁ„ 4)
SELECT
    wo.work_order_id,
    wo.reference_number,
    wo.work_type,
    wo.technician_id,
    t.technician_name
FROM dbo.WorkOrders AS wo
INNER JOIN dbo.Technicians AS t
    ON wo.technician_id = t.technician_id;
GO

-- 7. «·»ÕÀ ⁄‰ √„— ⁄„· »—ﬁ„ „—Ã⁄Ì „Õœœ («·«Œ »«— —ﬁ„ 5)
SELECT
    wo.work_order_id,
    wo.reference_number,
    wo.work_type,
    wo.technician_id,
    t.technician_name
FROM dbo.WorkOrders AS wo
INNER JOIN dbo.Technicians AS t
    ON wo.technician_id = t.technician_id
WHERE wo.reference_number = N'WO-DLMS-102';
GO

-- 8.  ⁄œÌ· ‰Ê⁄ ⁄„· ›Ì ”Ã·  Ã—Ì»Ì Ê«· Õﬁﬁ „‰Â («·«Œ »«— —ﬁ„ 6)
UPDATE dbo.WorkOrders
SET work_type = N' —ﬂÌ» Ã”— ≈Ì„«ﬂ”'
WHERE reference_number = N'WO-DLMS-102';
GO

SELECT work_order_id, reference_number, work_type, technician_id
FROM dbo.WorkOrders
WHERE reference_number = N'WO-DLMS-102';
GO

-- 9. «Œ »«—«  ”·«„… «·»Ì«‰«  (Negative Tests)
-- „·«ÕŸ…: Â–Â «·√Ê«„— ’ı„„  · ›‘· Ê ıŸÂ— —”«∆· Œÿ√  À»  ⁄„· «·ﬁÌÊœ.

-- √) «Œ »«— —›÷  ﬂ—«— «·—ﬁ„ «·„—Ã⁄Ì (UNIQUE)
-- INSERT INTO dbo.WorkOrders (reference_number, work_type, technician_id)
-- VALUES (N'WO-DLMS-101', N' Ã—»… —ﬁ„ „ﬂ——', 1);
-- GO

-- ») «Œ »«— ›‘· —»ÿ ›‰Ì €Ì— „ÊÃÊœ (FOREIGN KEY)
-- INSERT INTO dbo.WorkOrders (reference_number, work_type, technician_id)
-- VALUES (N'WO-DLMS-999', N' Ã—»… ›‰Ì €Ì— „ÊÃÊœ', 999);
-- GO