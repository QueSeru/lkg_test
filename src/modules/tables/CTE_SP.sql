/****** Object:  StoredProcedure [dbo].[CTESP]    Script Date: 2026/11/16 18:31:22   ******/
DROP PROCEDURE IF EXISTS [dbo].[CTESP]
GO

/****** Object:  StoredProcedure [dbo].[CTESP]    Script Date: 2026/11/16 18:31:22 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


CREATE   PROCEDURE [dbo].[CTESP]
(
    @query NVARCHAR(MAX)
)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        EXEC sp_executesql @query;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

