CREATE TRIGGER tr_mahal_sodor_shenasname
ON sabt_nam_konkour
AFTER INSERT, UPDATE
AS
BEGIN
  SET NOCOUNT ON;

  IF EXISTS (
    SELECT 1
    FROM inserted i
    LEFT JOIN shahr ON i.mahal_sodor_shenasname_id = shahr_id
    WHERE shahr_id IS NULL
  )
  BEGIN
    RAISERROR('Invalid mahal_sodor_shenasname_id', 16, 1);
    ROLLBACK;
  END
END;
GO

CREATE TRIGGER tr_code_karshenasi
ON sabt_nam_konkour
AFTER INSERT, UPDATE
AS
BEGIN
  SET NOCOUNT ON;

  IF EXISTS (
    SELECT 1
    FROM inserted i
    LEFT JOIN code_reshte_karshenasi ON i.code_karshenasi = code_reshte_karshenasi_id
    WHERE code_reshte_karshenasi_id IS NULL
  )
  BEGIN
    RAISERROR('Invalid code_reshte_karshenasi', 16, 1);
    ROLLBACK;
  END
END;
GO

CREATE TRIGGER tr_code_emtehani
ON sabt_nam_konkour
AFTER INSERT, UPDATE
AS
BEGIN
  SET NOCOUNT ON;

  IF EXISTS (
    SELECT 1
    FROM inserted i
    LEFT JOIN code_reshte_emtehani ON i.code_emtehani = code_reshte_emtehani_id
    WHERE code_reshte_emtehani_id IS NULL
  )
  BEGIN
    RAISERROR('Invalid code_emtehani', 16, 1);
    ROLLBACK;
  END
END;
GO

CREATE TRIGGER tr_ertebat_code_zir_reshte
ON sabt_nam_konkour
AFTER INSERT, UPDATE
AS
BEGIN
  SET NOCOUNT ON;

  IF EXISTS (
    SELECT 1
    FROM inserted i
    LEFT JOIN code_reshte_karshenasi ON i.code_karshenasi = code_reshte_karshenasi_id
    LEFT JOIN code_reshte_emtehani ON i.code_emtehani = code_reshte_emtehani_id
    WHERE code_reshte_karshenasi_id != code_zir_reshte
  )
  BEGIN
    RAISERROR('code_karshenasi must be equal to code_reshte_emtehani(code_zir_reshte)', 16, 1);
    ROLLBACK;
  END
END;
GO