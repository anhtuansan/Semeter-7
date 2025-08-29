/*
 Navicat Premium Data Transfer

 Source Server         : sql
 Source Server Type    : SQL Server
 Source Server Version : 15002000
 Source Host           : localhost:1433
 Source Catalog        : PartyPRN221
 Source Schema         : dbo

 Target Server Type    : SQL Server
 Target Server Version : 15002000
 File Encoding         : 65001

 Date: 19/02/2024 13:33:00
*/
IF EXISTS (SELECT * FROM sys.databases WHERE name = 'ProjectPrn221')
BEGIN
    -- Nếu tồn tại, thực hiện DROP
    ALTER DATABASE ProjectPrn221 SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE ProjectPrn221;
END
create database ProjectPrn221;
use ProjectPrn221;

-- ----------------------------
-- Table structure for account
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[account]') AND type IN ('U'))
	DROP TABLE [dbo].[account]
GO

CREATE TABLE [dbo].[account] (
  [id] int  IDENTITY(1,1) NOT NULL,
  [username] nvarchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [password] nvarchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [email] nvarchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [role] tinyint  NOT NULL,
  [status] tinyint  NOT NULL,
  [created_time] datetime2(7)  NOT NULL
)
GO

ALTER TABLE [dbo].[account] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of account
-- ----------------------------
SET IDENTITY_INSERT [dbo].[account] ON
GO

SET IDENTITY_INSERT [dbo].[account] OFF
GO


-- ----------------------------
-- Table structure for account_pack
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[account_pack]') AND type IN ('U'))
	DROP TABLE [dbo].[account_pack]
GO

CREATE TABLE [dbo].[account_pack] (
  [id] int  IDENTITY(1,1) NOT NULL,
  [id_pack] int  NOT NULL,
  [id_account] int  NOT NULL,
  [start_date] datetime2(7)  NOT NULL,
  [end_date] datetime2(7)  NOT NULL,
  [actual_price] money  NOT NULL,
  [status] tinyint  NOT NULL
)
GO

ALTER TABLE [dbo].[account_pack] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of account_pack
-- ----------------------------
SET IDENTITY_INSERT [dbo].[account_pack] ON
GO

SET IDENTITY_INSERT [dbo].[account_pack] OFF
GO


-- ----------------------------
-- Table structure for decor
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[decor]') AND type IN ('U'))
	DROP TABLE [dbo].[decor]
GO

CREATE TABLE [dbo].[decor] (
  [id] int  IDENTITY(1,1) NOT NULL,
  [name] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [description] text COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [status] tinyint  NOT NULL,
  [price] decimal(18)  NOT NULL,
  [created_by] int  NOT NULL,
  [created_time] datetime2(7)  NOT NULL
)
GO

ALTER TABLE [dbo].[decor] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of decor
-- ----------------------------
SET IDENTITY_INSERT [dbo].[decor] ON
GO

SET IDENTITY_INSERT [dbo].[decor] OFF
GO


-- ----------------------------
-- Table structure for food
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[food]') AND type IN ('U'))
	DROP TABLE [dbo].[food]
GO

CREATE TABLE [dbo].[food] (
  [id] int  IDENTITY(1,1) NOT NULL,
  [name] nvarchar(1) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [price] decimal(18,2)  NOT NULL,
  [content] text COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [type] tinyint  NOT NULL,
  [status] tinyint  NOT NULL,
  [created_by] int  NOT NULL,
  [created_time] datetime2(7)  NOT NULL
)
GO

ALTER TABLE [dbo].[food] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of food
-- ----------------------------
SET IDENTITY_INSERT [dbo].[food] ON
GO

SET IDENTITY_INSERT [dbo].[food] OFF
GO


-- ----------------------------
-- Table structure for order
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[order]') AND type IN ('U'))
	DROP TABLE [dbo].[order]
GO

CREATE TABLE [dbo].[order] (
  [id] int  IDENTITY(1,1) NOT NULL,
  [created_by] int  NOT NULL,
  [created_time] datetime2(7)  NOT NULL,
  [total_money] varchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [status] tinyint  NOT NULL
)
GO

ALTER TABLE [dbo].[order] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of order
-- ----------------------------
SET IDENTITY_INSERT [dbo].[order] ON
GO

SET IDENTITY_INSERT [dbo].[order] OFF
GO


-- ----------------------------
-- Table structure for order_decor
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[order_decor]') AND type IN ('U'))
	DROP TABLE [dbo].[order_decor]
GO

CREATE TABLE [dbo].[order_decor] (
  [id] int  IDENTITY(1,1) NOT NULL,
  [id_order] int  NOT NULL,
  [id_decor] int  NOT NULL,
  [quality] int  NOT NULL,
  [total_price] money  NOT NULL
)
GO

ALTER TABLE [dbo].[order_decor] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of order_decor
-- ----------------------------
SET IDENTITY_INSERT [dbo].[order_decor] ON
GO

SET IDENTITY_INSERT [dbo].[order_decor] OFF
GO


-- ----------------------------
-- Table structure for order_food
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[order_food]') AND type IN ('U'))
	DROP TABLE [dbo].[order_food]
GO

CREATE TABLE [dbo].[order_food] (
  [id] int  IDENTITY(1,1) NOT NULL,
  [id_food] int  NOT NULL,
  [id_order] int  NOT NULL,
  [quality] int  NOT NULL,
  [total_money] money  NOT NULL
)
GO

ALTER TABLE [dbo].[order_food] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of order_food
-- ----------------------------
SET IDENTITY_INSERT [dbo].[order_food] ON
GO

SET IDENTITY_INSERT [dbo].[order_food] OFF
GO


-- ----------------------------
-- Table structure for order_room
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[order_room]') AND type IN ('U'))
	DROP TABLE [dbo].[order_room]
GO

CREATE TABLE [dbo].[order_room] (
  [id] int  IDENTITY(1,1) NOT NULL,
  [id_room] int  NOT NULL,
  [id_order] int  NOT NULL,
  [start_date] datetime2(7)  NOT NULL,
  [end_date] datetime2(7)  NOT NULL,
  [money] money  NOT NULL
)
GO

ALTER TABLE [dbo].[order_room] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of order_room
-- ----------------------------
SET IDENTITY_INSERT [dbo].[order_room] ON
GO

SET IDENTITY_INSERT [dbo].[order_room] OFF
GO


-- ----------------------------
-- Table structure for package
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[package]') AND type IN ('U'))
	DROP TABLE [dbo].[package]
GO

CREATE TABLE [dbo].[package] (
  [id] int  IDENTITY(1,1) NOT NULL,
  [name] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [description] ntext COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [status] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [price] decimal(18)  NOT NULL,
  [created_by] int  NOT NULL,
  [created_time] datetime2(7)  NOT NULL
)
GO

ALTER TABLE [dbo].[package] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of package
-- ----------------------------
SET IDENTITY_INSERT [dbo].[package] ON
GO

SET IDENTITY_INSERT [dbo].[package] OFF
GO


-- ----------------------------
-- Table structure for room
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[room]') AND type IN ('U'))
	DROP TABLE [dbo].[room]
GO

CREATE TABLE [dbo].[room] (
  [id] int  IDENTITY(1,1) NOT NULL,
  [room_number] nvarchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [name] nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [size] tinyint  NOT NULL,
  [max_capacity] int  NOT NULL,
  [status] tinyint  NOT NULL,
  [price] decimal(18,2)  NOT NULL,
  [Note] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [created_by] int  NOT NULL,
  [created_time] datetime2(7)  NOT NULL
)
GO

ALTER TABLE [dbo].[room] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of room
-- ----------------------------
SET IDENTITY_INSERT [dbo].[room] ON
GO

SET IDENTITY_INSERT [dbo].[room] OFF
GO


-- ----------------------------
-- procedure structure for sp_upgraddiagrams
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_upgraddiagrams]') AND type IN ('P', 'PC', 'RF', 'X'))
	DROP PROCEDURE[dbo].[sp_upgraddiagrams]
GO

CREATE PROCEDURE [dbo].[sp_upgraddiagrams]
	AS
	BEGIN
		IF OBJECT_ID(N'dbo.sysdiagrams') IS NOT NULL
			return 0;
	
		CREATE TABLE dbo.sysdiagrams
		(
			name sysname NOT NULL,
			principal_id int NOT NULL,	-- we may change it to varbinary(85)
			diagram_id int PRIMARY KEY IDENTITY,
			version int,
	
			definition varbinary(max)
			CONSTRAINT UK_principal_name UNIQUE
			(
				principal_id,
				name
			)
		);


		/* Add this if we need to have some form of extended properties for diagrams */
		/*
		IF OBJECT_ID(N'dbo.sysdiagram_properties') IS NULL
		BEGIN
			CREATE TABLE dbo.sysdiagram_properties
			(
				diagram_id int,
				name sysname,
				value varbinary(max) NOT NULL
			)
		END
		*/

		IF OBJECT_ID(N'dbo.dtproperties') IS NOT NULL
		begin
			insert into dbo.sysdiagrams
			(
				[name],
				[principal_id],
				[version],
				[definition]
			)
			select	 
				convert(sysname, dgnm.[uvalue]),
				DATABASE_PRINCIPAL_ID(N'dbo'),			-- will change to the sid of sa
				0,							-- zero for old format, dgdef.[version],
				dgdef.[lvalue]
			from dbo.[dtproperties] dgnm
				inner join dbo.[dtproperties] dggd on dggd.[property] = 'DtgSchemaGUID' and dggd.[objectid] = dgnm.[objectid]	
				inner join dbo.[dtproperties] dgdef on dgdef.[property] = 'DtgSchemaDATA' and dgdef.[objectid] = dgnm.[objectid]
				
			where dgnm.[property] = 'DtgSchemaNAME' and dggd.[uvalue] like N'_EA3E6268-D998-11CE-9454-00AA00A3F36E_' 
			return 2;
		end
		return 1;
	END
GO


-- ----------------------------
-- procedure structure for sp_helpdiagrams
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_helpdiagrams]') AND type IN ('P', 'PC', 'RF', 'X'))
	DROP PROCEDURE[dbo].[sp_helpdiagrams]
GO

CREATE PROCEDURE [dbo].[sp_helpdiagrams]
	(
		@diagramname sysname = NULL,
		@owner_id int = NULL
	)
	WITH EXECUTE AS N'dbo'
	AS
	BEGIN
		DECLARE @user sysname
		DECLARE @dboLogin bit
		EXECUTE AS CALLER;
			SET @user = USER_NAME();
			SET @dboLogin = CONVERT(bit,IS_MEMBER('db_owner'));
		REVERT;
		SELECT
			[Database] = DB_NAME(),
			[Name] = name,
			[ID] = diagram_id,
			[Owner] = USER_NAME(principal_id),
			[OwnerID] = principal_id
		FROM
			sysdiagrams
		WHERE
			(@dboLogin = 1 OR USER_NAME(principal_id) = @user) AND
			(@diagramname IS NULL OR name = @diagramname) AND
			(@owner_id IS NULL OR principal_id = @owner_id)
		ORDER BY
			4, 5, 1
	END
GO


-- ----------------------------
-- procedure structure for sp_helpdiagramdefinition
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_helpdiagramdefinition]') AND type IN ('P', 'PC', 'RF', 'X'))
	DROP PROCEDURE[dbo].[sp_helpdiagramdefinition]
GO

CREATE PROCEDURE [dbo].[sp_helpdiagramdefinition]
	(
		@diagramname 	sysname,
		@owner_id	int	= null 		
	)
	WITH EXECUTE AS N'dbo'
	AS
	BEGIN
		set nocount on

		declare @theId 		int
		declare @IsDbo 		int
		declare @DiagId		int
		declare @UIDFound	int
	
		if(@diagramname is null)
		begin
			RAISERROR (N'E_INVALIDARG', 16, 1);
			return -1
		end
	
		execute as caller;
		select @theId = DATABASE_PRINCIPAL_ID();
		select @IsDbo = IS_MEMBER(N'db_owner');
		if(@owner_id is null)
			select @owner_id = @theId;
		revert; 
	
		select @DiagId = diagram_id, @UIDFound = principal_id from dbo.sysdiagrams where principal_id = @owner_id and name = @diagramname;
		if(@DiagId IS NULL or (@IsDbo = 0 and @UIDFound <> @theId ))
		begin
			RAISERROR ('Diagram does not exist or you do not have permission.', 16, 1);
			return -3
		end

		select version, definition FROM dbo.sysdiagrams where diagram_id = @DiagId ; 
		return 0
	END
GO


-- ----------------------------
-- procedure structure for sp_creatediagram
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_creatediagram]') AND type IN ('P', 'PC', 'RF', 'X'))
	DROP PROCEDURE[dbo].[sp_creatediagram]
GO

CREATE PROCEDURE [dbo].[sp_creatediagram]
	(
		@diagramname 	sysname,
		@owner_id		int	= null, 	
		@version 		int,
		@definition 	varbinary(max)
	)
	WITH EXECUTE AS 'dbo'
	AS
	BEGIN
		set nocount on
	
		declare @theId int
		declare @retval int
		declare @IsDbo	int
		declare @userName sysname
		if(@version is null or @diagramname is null)
		begin
			RAISERROR (N'E_INVALIDARG', 16, 1);
			return -1
		end
	
		execute as caller;
		select @theId = DATABASE_PRINCIPAL_ID(); 
		select @IsDbo = IS_MEMBER(N'db_owner');
		revert; 
		
		if @owner_id is null
		begin
			select @owner_id = @theId;
		end
		else
		begin
			if @theId <> @owner_id
			begin
				if @IsDbo = 0
				begin
					RAISERROR (N'E_INVALIDARG', 16, 1);
					return -1
				end
				select @theId = @owner_id
			end
		end
		-- next 2 line only for test, will be removed after define name unique
		if EXISTS(select diagram_id from dbo.sysdiagrams where principal_id = @theId and name = @diagramname)
		begin
			RAISERROR ('The name is already used.', 16, 1);
			return -2
		end
	
		insert into dbo.sysdiagrams(name, principal_id , version, definition)
				VALUES(@diagramname, @theId, @version, @definition) ;
		
		select @retval = @@IDENTITY 
		return @retval
	END
GO


-- ----------------------------
-- procedure structure for sp_renamediagram
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_renamediagram]') AND type IN ('P', 'PC', 'RF', 'X'))
	DROP PROCEDURE[dbo].[sp_renamediagram]
GO

CREATE PROCEDURE [dbo].[sp_renamediagram]
	(
		@diagramname 		sysname,
		@owner_id		int	= null,
		@new_diagramname	sysname
	
	)
	WITH EXECUTE AS 'dbo'
	AS
	BEGIN
		set nocount on
		declare @theId 			int
		declare @IsDbo 			int
		
		declare @UIDFound 		int
		declare @DiagId			int
		declare @DiagIdTarg		int
		declare @u_name			sysname
		if((@diagramname is null) or (@new_diagramname is null))
		begin
			RAISERROR ('Invalid value', 16, 1);
			return -1
		end
	
		EXECUTE AS CALLER;
		select @theId = DATABASE_PRINCIPAL_ID();
		select @IsDbo = IS_MEMBER(N'db_owner'); 
		if(@owner_id is null)
			select @owner_id = @theId;
		REVERT;
	
		select @u_name = USER_NAME(@owner_id)
	
		select @DiagId = diagram_id, @UIDFound = principal_id from dbo.sysdiagrams where principal_id = @owner_id and name = @diagramname 
		if(@DiagId IS NULL or (@IsDbo = 0 and @UIDFound <> @theId))
		begin
			RAISERROR ('Diagram does not exist or you do not have permission.', 16, 1)
			return -3
		end
	
		-- if((@u_name is not null) and (@new_diagramname = @diagramname))	-- nothing will change
		--	return 0;
	
		if(@u_name is null)
			select @DiagIdTarg = diagram_id from dbo.sysdiagrams where principal_id = @theId and name = @new_diagramname
		else
			select @DiagIdTarg = diagram_id from dbo.sysdiagrams where principal_id = @owner_id and name = @new_diagramname
	
		if((@DiagIdTarg is not null) and  @DiagId <> @DiagIdTarg)
		begin
			RAISERROR ('The name is already used.', 16, 1);
			return -2
		end		
	
		if(@u_name is null)
			update dbo.sysdiagrams set [name] = @new_diagramname, principal_id = @theId where diagram_id = @DiagId
		else
			update dbo.sysdiagrams set [name] = @new_diagramname where diagram_id = @DiagId
		return 0
	END
GO


-- ----------------------------
-- procedure structure for sp_alterdiagram
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_alterdiagram]') AND type IN ('P', 'PC', 'RF', 'X'))
	DROP PROCEDURE[dbo].[sp_alterdiagram]
GO

CREATE PROCEDURE [dbo].[sp_alterdiagram]
	(
		@diagramname 	sysname,
		@owner_id	int	= null,
		@version 	int,
		@definition 	varbinary(max)
	)
	WITH EXECUTE AS 'dbo'
	AS
	BEGIN
		set nocount on
	
		declare @theId 			int
		declare @retval 		int
		declare @IsDbo 			int
		
		declare @UIDFound 		int
		declare @DiagId			int
		declare @ShouldChangeUID	int
	
		if(@diagramname is null)
		begin
			RAISERROR ('Invalid ARG', 16, 1)
			return -1
		end
	
		execute as caller;
		select @theId = DATABASE_PRINCIPAL_ID();	 
		select @IsDbo = IS_MEMBER(N'db_owner'); 
		if(@owner_id is null)
			select @owner_id = @theId;
		revert;
	
		select @ShouldChangeUID = 0
		select @DiagId = diagram_id, @UIDFound = principal_id from dbo.sysdiagrams where principal_id = @owner_id and name = @diagramname 
		
		if(@DiagId IS NULL or (@IsDbo = 0 and @theId <> @UIDFound))
		begin
			RAISERROR ('Diagram does not exist or you do not have permission.', 16, 1);
			return -3
		end
	
		if(@IsDbo <> 0)
		begin
			if(@UIDFound is null or USER_NAME(@UIDFound) is null) -- invalid principal_id
			begin
				select @ShouldChangeUID = 1 ;
			end
		end

		-- update dds data			
		update dbo.sysdiagrams set definition = @definition where diagram_id = @DiagId ;

		-- change owner
		if(@ShouldChangeUID = 1)
			update dbo.sysdiagrams set principal_id = @theId where diagram_id = @DiagId ;

		-- update dds version
		if(@version is not null)
			update dbo.sysdiagrams set version = @version where diagram_id = @DiagId ;

		return 0
	END
GO


-- ----------------------------
-- procedure structure for sp_dropdiagram
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_dropdiagram]') AND type IN ('P', 'PC', 'RF', 'X'))
	DROP PROCEDURE[dbo].[sp_dropdiagram]
GO

CREATE PROCEDURE [dbo].[sp_dropdiagram]
	(
		@diagramname 	sysname,
		@owner_id	int	= null
	)
	WITH EXECUTE AS 'dbo'
	AS
	BEGIN
		set nocount on
		declare @theId 			int
		declare @IsDbo 			int
		
		declare @UIDFound 		int
		declare @DiagId			int
	
		if(@diagramname is null)
		begin
			RAISERROR ('Invalid value', 16, 1);
			return -1
		end
	
		EXECUTE AS CALLER;
		select @theId = DATABASE_PRINCIPAL_ID();
		select @IsDbo = IS_MEMBER(N'db_owner'); 
		if(@owner_id is null)
			select @owner_id = @theId;
		REVERT; 
		
		select @DiagId = diagram_id, @UIDFound = principal_id from dbo.sysdiagrams where principal_id = @owner_id and name = @diagramname 
		if(@DiagId IS NULL or (@IsDbo = 0 and @UIDFound <> @theId))
		begin
			RAISERROR ('Diagram does not exist or you do not have permission.', 16, 1)
			return -3
		end
	
		delete from dbo.sysdiagrams where diagram_id = @DiagId;
	
		return 0;
	END
GO


-- ----------------------------
-- function structure for fn_diagramobjects
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[fn_diagramobjects]') AND type IN ('FN', 'FS', 'FT', 'IF', 'TF'))
	DROP FUNCTION[dbo].[fn_diagramobjects]
GO

CREATE FUNCTION [dbo].[fn_diagramobjects]() 
	RETURNS int
	WITH EXECUTE AS N'dbo'
	AS
	BEGIN
		declare @id_upgraddiagrams		int
		declare @id_sysdiagrams			int
		declare @id_helpdiagrams		int
		declare @id_helpdiagramdefinition	int
		declare @id_creatediagram	int
		declare @id_renamediagram	int
		declare @id_alterdiagram 	int 
		declare @id_dropdiagram		int
		declare @InstalledObjects	int

		select @InstalledObjects = 0

		select 	@id_upgraddiagrams = object_id(N'dbo.sp_upgraddiagrams'),
			@id_sysdiagrams = object_id(N'dbo.sysdiagrams'),
			@id_helpdiagrams = object_id(N'dbo.sp_helpdiagrams'),
			@id_helpdiagramdefinition = object_id(N'dbo.sp_helpdiagramdefinition'),
			@id_creatediagram = object_id(N'dbo.sp_creatediagram'),
			@id_renamediagram = object_id(N'dbo.sp_renamediagram'),
			@id_alterdiagram = object_id(N'dbo.sp_alterdiagram'), 
			@id_dropdiagram = object_id(N'dbo.sp_dropdiagram')

		if @id_upgraddiagrams is not null
			select @InstalledObjects = @InstalledObjects + 1
		if @id_sysdiagrams is not null
			select @InstalledObjects = @InstalledObjects + 2
		if @id_helpdiagrams is not null
			select @InstalledObjects = @InstalledObjects + 4
		if @id_helpdiagramdefinition is not null
			select @InstalledObjects = @InstalledObjects + 8
		if @id_creatediagram is not null
			select @InstalledObjects = @InstalledObjects + 16
		if @id_renamediagram is not null
			select @InstalledObjects = @InstalledObjects + 32
		if @id_alterdiagram  is not null
			select @InstalledObjects = @InstalledObjects + 64
		if @id_dropdiagram is not null
			select @InstalledObjects = @InstalledObjects + 128
		
		return @InstalledObjects 
	END
GO


-- ----------------------------
-- Auto increment value for account
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[account]', RESEED, 1)
GO


-- ----------------------------
-- Primary Key structure for table account
-- ----------------------------
ALTER TABLE [dbo].[account] ADD CONSTRAINT [PK_Account] PRIMARY KEY CLUSTERED ([id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for account_pack
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[account_pack]', RESEED, 1)
GO


-- ----------------------------
-- Primary Key structure for table account_pack
-- ----------------------------
ALTER TABLE [dbo].[account_pack] ADD CONSTRAINT [PK__account___3213E83FF61FA6A2] PRIMARY KEY CLUSTERED ([id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for decor
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[decor]', RESEED, 1)
GO


-- ----------------------------
-- Primary Key structure for table decor
-- ----------------------------
ALTER TABLE [dbo].[decor] ADD CONSTRAINT [PK_decors] PRIMARY KEY CLUSTERED ([id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for food
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[food]', RESEED, 1)
GO


-- ----------------------------
-- Primary Key structure for table food
-- ----------------------------
ALTER TABLE [dbo].[food] ADD CONSTRAINT [PK_Foods] PRIMARY KEY CLUSTERED ([id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for order
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[order]', RESEED, 1)
GO


-- ----------------------------
-- Primary Key structure for table order
-- ----------------------------
ALTER TABLE [dbo].[order] ADD CONSTRAINT [PK_Orders] PRIMARY KEY CLUSTERED ([id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for order_decor
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[order_decor]', RESEED, 1)
GO


-- ----------------------------
-- Primary Key structure for table order_decor
-- ----------------------------
ALTER TABLE [dbo].[order_decor] ADD CONSTRAINT [PK__order_de__3213E83F38E0085B] PRIMARY KEY CLUSTERED ([id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for order_food
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[order_food]', RESEED, 1)
GO


-- ----------------------------
-- Primary Key structure for table order_food
-- ----------------------------
ALTER TABLE [dbo].[order_food] ADD CONSTRAINT [PK__order_fo__3213E83F52822274] PRIMARY KEY CLUSTERED ([id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for order_room
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[order_room]', RESEED, 1)
GO


-- ----------------------------
-- Uniques structure for table order_room
-- ----------------------------
ALTER TABLE [dbo].[order_room] ADD CONSTRAINT [room_unique] UNIQUE NONCLUSTERED ([id_room] ASC)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table order_room
-- ----------------------------
ALTER TABLE [dbo].[order_room] ADD CONSTRAINT [PK__order_ro__3213E83F0E518FEB] PRIMARY KEY CLUSTERED ([id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for package
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[package]', RESEED, 1)
GO


-- ----------------------------
-- Primary Key structure for table package
-- ----------------------------
ALTER TABLE [dbo].[package] ADD CONSTRAINT [PK_packages] PRIMARY KEY CLUSTERED ([id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for room
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[room]', RESEED, 1)
GO


-- ----------------------------
-- Primary Key structure for table room
-- ----------------------------
ALTER TABLE [dbo].[room] ADD CONSTRAINT [PK_Rooms] PRIMARY KEY CLUSTERED ([id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Foreign Keys structure for table account_pack
-- ----------------------------
ALTER TABLE [dbo].[account_pack] ADD CONSTRAINT [account_pack_pack_fk] FOREIGN KEY ([id_account]) REFERENCES [dbo].[account] ([id]) ON DELETE NO ACTION ON UPDATE NO ACTION
GO

ALTER TABLE [dbo].[account_pack] ADD CONSTRAINT [pack_pack_fk] FOREIGN KEY ([id_pack]) REFERENCES [dbo].[package] ([id]) ON DELETE NO ACTION ON UPDATE NO ACTION
GO


-- ----------------------------
-- Foreign Keys structure for table decor
-- ----------------------------
ALTER TABLE [dbo].[decor] ADD CONSTRAINT [account_decor_fk] FOREIGN KEY ([created_by]) REFERENCES [dbo].[account] ([id]) ON DELETE NO ACTION ON UPDATE NO ACTION
GO


-- ----------------------------
-- Foreign Keys structure for table food
-- ----------------------------
ALTER TABLE [dbo].[food] ADD CONSTRAINT [account_food_fk] FOREIGN KEY ([created_by]) REFERENCES [dbo].[account] ([id]) ON DELETE NO ACTION ON UPDATE NO ACTION
GO


-- ----------------------------
-- Foreign Keys structure for table order
-- ----------------------------
ALTER TABLE [dbo].[order] ADD CONSTRAINT [account_fk] FOREIGN KEY ([created_by]) REFERENCES [dbo].[account] ([id]) ON DELETE CASCADE ON UPDATE CASCADE
GO


-- ----------------------------
-- Foreign Keys structure for table order_decor
-- ----------------------------
ALTER TABLE [dbo].[order_decor] ADD CONSTRAINT [order_decor_fk] FOREIGN KEY ([id_order]) REFERENCES [dbo].[order] ([id]) ON DELETE CASCADE ON UPDATE CASCADE
GO

ALTER TABLE [dbo].[order_decor] ADD CONSTRAINT [decor_fk] FOREIGN KEY ([id_decor]) REFERENCES [dbo].[decor] ([id]) ON DELETE CASCADE ON UPDATE CASCADE
GO


-- ----------------------------
-- Foreign Keys structure for table order_food
-- ----------------------------
ALTER TABLE [dbo].[order_food] ADD CONSTRAINT [order_food_fk] FOREIGN KEY ([id_order]) REFERENCES [dbo].[order] ([id]) ON DELETE CASCADE ON UPDATE CASCADE
GO

ALTER TABLE [dbo].[order_food] ADD CONSTRAINT [food_fk] FOREIGN KEY ([id_food]) REFERENCES [dbo].[food] ([id]) ON DELETE CASCADE ON UPDATE CASCADE
GO


-- ----------------------------
-- Foreign Keys structure for table order_room
-- ----------------------------
ALTER TABLE [dbo].[order_room] ADD CONSTRAINT [order_room_fk] FOREIGN KEY ([id_order]) REFERENCES [dbo].[order] ([id]) ON DELETE CASCADE ON UPDATE CASCADE
GO

ALTER TABLE [dbo].[order_room] ADD CONSTRAINT [room_fk] FOREIGN KEY ([id_room]) REFERENCES [dbo].[room] ([id]) ON DELETE CASCADE ON UPDATE CASCADE
GO


-- ----------------------------
-- Foreign Keys structure for table package
-- ----------------------------
ALTER TABLE [dbo].[package] ADD CONSTRAINT [account_pack_fk] FOREIGN KEY ([created_by]) REFERENCES [dbo].[account] ([id]) ON DELETE NO ACTION ON UPDATE NO ACTION
GO


-- ----------------------------
-- Foreign Keys structure for table room
-- ----------------------------IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[account]') AND type IN ('U'))
	DROP TABLE [dbo].[account]
GO

CREATE TABLE [dbo].[account] (
  [id] int  IDENTITY(1,1) NOT NULL,
  [username] nvarchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [password] nvarchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [email] nvarchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [role] tinyint  NOT NULL,
  [status] tinyint  NOT NULL,
  [created_time] datetime2(7)  NOT NULL
)
GO

ALTER TABLE [dbo].[account] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of account
-- ----------------------------
SET IDENTITY_INSERT [dbo].[account] ON
GO

SET IDENTITY_INSERT [dbo].[account] OFF
GO


-- ----------------------------
-- Table structure for account_pack
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[account_pack]') AND type IN ('U'))
	DROP TABLE [dbo].[account_pack]
GO

CREATE TABLE [dbo].[account_pack] (
  [id] int  IDENTITY(1,1) NOT NULL,
  [id_pack] int  NOT NULL,
  [id_account] int  NOT NULL,
  [start_date] datetime2(7)  NOT NULL,
  [end_date] datetime2(7)  NOT NULL,
  [actual_price] money  NOT NULL,
  [status] tinyint  NOT NULL
)
GO

ALTER TABLE [dbo].[account_pack] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of account_pack
-- ----------------------------
SET IDENTITY_INSERT [dbo].[account_pack] ON
GO

SET IDENTITY_INSERT [dbo].[account_pack] OFF
GO


-- ----------------------------
-- Table structure for decor
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[decor]') AND type IN ('U'))
	DROP TABLE [dbo].[decor]
GO

CREATE TABLE [dbo].[decor] (
  [id] int  IDENTITY(1,1) NOT NULL,
  [name] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [description] text COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [status] tinyint  NOT NULL,
  [price] decimal(18)  NOT NULL,
  [created_by] int  NOT NULL,
  [created_time] datetime2(7)  NOT NULL
)
GO

ALTER TABLE [dbo].[decor] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of decor
-- ----------------------------
SET IDENTITY_INSERT [dbo].[decor] ON
GO

SET IDENTITY_INSERT [dbo].[decor] OFF
GO


-- ----------------------------
-- Table structure for food
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[food]') AND type IN ('U'))
	DROP TABLE [dbo].[food]
GO

CREATE TABLE [dbo].[food] (
  [id] int  IDENTITY(1,1) NOT NULL,
  [name] nvarchar(1) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [price] decimal(18,2)  NOT NULL,
  [content] text COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [type] tinyint  NOT NULL,
  [status] tinyint  NOT NULL,
  [created_by] int  NOT NULL,
  [created_time] datetime2(7)  NOT NULL
)
GO

ALTER TABLE [dbo].[food] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of food
-- ----------------------------
SET IDENTITY_INSERT [dbo].[food] ON
GO

SET IDENTITY_INSERT [dbo].[food] OFF
GO


-- ----------------------------
-- Table structure for order
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[order]') AND type IN ('U'))
	DROP TABLE [dbo].[order]
GO

CREATE TABLE [dbo].[order] (
  [id] int  IDENTITY(1,1) NOT NULL,
  [created_by] int  NOT NULL,
  [created_time] datetime2(7)  NOT NULL,
  [total_money] varchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [status] tinyint  NOT NULL
)
GO

ALTER TABLE [dbo].[order] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of order
-- ----------------------------
SET IDENTITY_INSERT [dbo].[order] ON
GO

SET IDENTITY_INSERT [dbo].[order] OFF
GO


-- ----------------------------
-- Table structure for order_decor
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[order_decor]') AND type IN ('U'))
	DROP TABLE [dbo].[order_decor]
GO

CREATE TABLE [dbo].[order_decor] (
  [id] int  IDENTITY(1,1) NOT NULL,
  [id_order] int  NOT NULL,
  [id_decor] int  NOT NULL,
  [quality] int  NOT NULL,
  [total_price] money  NOT NULL
)
GO

ALTER TABLE [dbo].[order_decor] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of order_decor
-- ----------------------------
SET IDENTITY_INSERT [dbo].[order_decor] ON
GO

SET IDENTITY_INSERT [dbo].[order_decor] OFF
GO


-- ----------------------------
-- Table structure for order_food
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[order_food]') AND type IN ('U'))
	DROP TABLE [dbo].[order_food]
GO

CREATE TABLE [dbo].[order_food] (
  [id] int  IDENTITY(1,1) NOT NULL,
  [id_food] int  NOT NULL,
  [id_order] int  NOT NULL,
  [quality] int  NOT NULL,
  [total_money] money  NOT NULL
)
GO

ALTER TABLE [dbo].[order_food] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of order_food
-- ----------------------------
SET IDENTITY_INSERT [dbo].[order_food] ON
GO

SET IDENTITY_INSERT [dbo].[order_food] OFF
GO


-- ----------------------------
-- Table structure for order_room
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[order_room]') AND type IN ('U'))
	DROP TABLE [dbo].[order_room]
GO

CREATE TABLE [dbo].[order_room] (
  [id] int  IDENTITY(1,1) NOT NULL,
  [id_room] int  NOT NULL,
  [id_order] int  NOT NULL,
  [start_date] datetime2(7)  NOT NULL,
  [end_date] datetime2(7)  NOT NULL,
  [money] money  NOT NULL
)
GO

ALTER TABLE [dbo].[order_room] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of order_room
-- ----------------------------
SET IDENTITY_INSERT [dbo].[order_room] ON
GO

SET IDENTITY_INSERT [dbo].[order_room] OFF
GO


-- ----------------------------
-- Table structure for package
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[package]') AND type IN ('U'))
	DROP TABLE [dbo].[package]
GO

CREATE TABLE [dbo].[package] (
  [id] int  IDENTITY(1,1) NOT NULL,
  [name] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [description] ntext COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [status] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [price] decimal(18)  NOT NULL,
  [created_by] int  NOT NULL,
  [created_time] datetime2(7)  NOT NULL
)
GO

ALTER TABLE [dbo].[package] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of package
-- ----------------------------
SET IDENTITY_INSERT [dbo].[package] ON
GO

SET IDENTITY_INSERT [dbo].[package] OFF
GO


-- ----------------------------
-- Table structure for room
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[room]') AND type IN ('U'))
	DROP TABLE [dbo].[room]
GO

CREATE TABLE [dbo].[room] (
  [id] int  IDENTITY(1,1) NOT NULL,
  [room_number] nvarchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [name] nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [size] tinyint  NOT NULL,
  [max_capacity] int  NOT NULL,
  [status] tinyint  NOT NULL,
  [price] decimal(18,2)  NOT NULL,
  [Note] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS  NOT NULL,
  [created_by] int  NOT NULL,
  [created_time] datetime2(7)  NOT NULL
)
GO

ALTER TABLE [dbo].[room] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of room
-- ----------------------------
SET IDENTITY_INSERT [dbo].[room] ON
GO

SET IDENTITY_INSERT [dbo].[room] OFF
GO


-- ----------------------------
-- procedure structure for sp_upgraddiagrams
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_upgraddiagrams]') AND type IN ('P', 'PC', 'RF', 'X'))
	DROP PROCEDURE[dbo].[sp_upgraddiagrams]
GO

CREATE PROCEDURE [dbo].[sp_upgraddiagrams]
	AS
	BEGIN
		IF OBJECT_ID(N'dbo.sysdiagrams') IS NOT NULL
			return 0;
	
		CREATE TABLE dbo.sysdiagrams
		(
			name sysname NOT NULL,
			principal_id int NOT NULL,	-- we may change it to varbinary(85)
			diagram_id int PRIMARY KEY IDENTITY,
			version int,
	
			definition varbinary(max)
			CONSTRAINT UK_principal_name UNIQUE
			(
				principal_id,
				name
			)
		);


		/* Add this if we need to have some form of extended properties for diagrams */
		/*
		IF OBJECT_ID(N'dbo.sysdiagram_properties') IS NULL
		BEGIN
			CREATE TABLE dbo.sysdiagram_properties
			(
				diagram_id int,
				name sysname,
				value varbinary(max) NOT NULL
			)
		END
		*/

		IF OBJECT_ID(N'dbo.dtproperties') IS NOT NULL
		begin
			insert into dbo.sysdiagrams
			(
				[name],
				[principal_id],
				[version],
				[definition]
			)
			select	 
				convert(sysname, dgnm.[uvalue]),
				DATABASE_PRINCIPAL_ID(N'dbo'),			-- will change to the sid of sa
				0,							-- zero for old format, dgdef.[version],
				dgdef.[lvalue]
			from dbo.[dtproperties] dgnm
				inner join dbo.[dtproperties] dggd on dggd.[property] = 'DtgSchemaGUID' and dggd.[objectid] = dgnm.[objectid]	
				inner join dbo.[dtproperties] dgdef on dgdef.[property] = 'DtgSchemaDATA' and dgdef.[objectid] = dgnm.[objectid]
				
			where dgnm.[property] = 'DtgSchemaNAME' and dggd.[uvalue] like N'_EA3E6268-D998-11CE-9454-00AA00A3F36E_' 
			return 2;
		end
		return 1;
	END
GO


-- ----------------------------
-- procedure structure for sp_helpdiagrams
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_helpdiagrams]') AND type IN ('P', 'PC', 'RF', 'X'))
	DROP PROCEDURE[dbo].[sp_helpdiagrams]
GO

CREATE PROCEDURE [dbo].[sp_helpdiagrams]
	(
		@diagramname sysname = NULL,
		@owner_id int = NULL
	)
	WITH EXECUTE AS N'dbo'
	AS
	BEGIN
		DECLARE @user sysname
		DECLARE @dboLogin bit
		EXECUTE AS CALLER;
			SET @user = USER_NAME();
			SET @dboLogin = CONVERT(bit,IS_MEMBER('db_owner'));
		REVERT;
		SELECT
			[Database] = DB_NAME(),
			[Name] = name,
			[ID] = diagram_id,
			[Owner] = USER_NAME(principal_id),
			[OwnerID] = principal_id
		FROM
			sysdiagrams
		WHERE
			(@dboLogin = 1 OR USER_NAME(principal_id) = @user) AND
			(@diagramname IS NULL OR name = @diagramname) AND
			(@owner_id IS NULL OR principal_id = @owner_id)
		ORDER BY
			4, 5, 1
	END
GO


-- ----------------------------
-- procedure structure for sp_helpdiagramdefinition
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_helpdiagramdefinition]') AND type IN ('P', 'PC', 'RF', 'X'))
	DROP PROCEDURE[dbo].[sp_helpdiagramdefinition]
GO

CREATE PROCEDURE [dbo].[sp_helpdiagramdefinition]
	(
		@diagramname 	sysname,
		@owner_id	int	= null 		
	)
	WITH EXECUTE AS N'dbo'
	AS
	BEGIN
		set nocount on

		declare @theId 		int
		declare @IsDbo 		int
		declare @DiagId		int
		declare @UIDFound	int
	
		if(@diagramname is null)
		begin
			RAISERROR (N'E_INVALIDARG', 16, 1);
			return -1
		end
	
		execute as caller;
		select @theId = DATABASE_PRINCIPAL_ID();
		select @IsDbo = IS_MEMBER(N'db_owner');
		if(@owner_id is null)
			select @owner_id = @theId;
		revert; 
	
		select @DiagId = diagram_id, @UIDFound = principal_id from dbo.sysdiagrams where principal_id = @owner_id and name = @diagramname;
		if(@DiagId IS NULL or (@IsDbo = 0 and @UIDFound <> @theId ))
		begin
			RAISERROR ('Diagram does not exist or you do not have permission.', 16, 1);
			return -3
		end

		select version, definition FROM dbo.sysdiagrams where diagram_id = @DiagId ; 
		return 0
	END
GO


-- ----------------------------
-- procedure structure for sp_creatediagram
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_creatediagram]') AND type IN ('P', 'PC', 'RF', 'X'))
	DROP PROCEDURE[dbo].[sp_creatediagram]
GO

CREATE PROCEDURE [dbo].[sp_creatediagram]
	(
		@diagramname 	sysname,
		@owner_id		int	= null, 	
		@version 		int,
		@definition 	varbinary(max)
	)
	WITH EXECUTE AS 'dbo'
	AS
	BEGIN
		set nocount on
	
		declare @theId int
		declare @retval int
		declare @IsDbo	int
		declare @userName sysname
		if(@version is null or @diagramname is null)
		begin
			RAISERROR (N'E_INVALIDARG', 16, 1);
			return -1
		end
	
		execute as caller;
		select @theId = DATABASE_PRINCIPAL_ID(); 
		select @IsDbo = IS_MEMBER(N'db_owner');
		revert; 
		
		if @owner_id is null
		begin
			select @owner_id = @theId;
		end
		else
		begin
			if @theId <> @owner_id
			begin
				if @IsDbo = 0
				begin
					RAISERROR (N'E_INVALIDARG', 16, 1);
					return -1
				end
				select @theId = @owner_id
			end
		end
		-- next 2 line only for test, will be removed after define name unique
		if EXISTS(select diagram_id from dbo.sysdiagrams where principal_id = @theId and name = @diagramname)
		begin
			RAISERROR ('The name is already used.', 16, 1);
			return -2
		end
	
		insert into dbo.sysdiagrams(name, principal_id , version, definition)
				VALUES(@diagramname, @theId, @version, @definition) ;
		
		select @retval = @@IDENTITY 
		return @retval
	END
GO


-- ----------------------------
-- procedure structure for sp_renamediagram
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_renamediagram]') AND type IN ('P', 'PC', 'RF', 'X'))
	DROP PROCEDURE[dbo].[sp_renamediagram]
GO

CREATE PROCEDURE [dbo].[sp_renamediagram]
	(
		@diagramname 		sysname,
		@owner_id		int	= null,
		@new_diagramname	sysname
	
	)
	WITH EXECUTE AS 'dbo'
	AS
	BEGIN
		set nocount on
		declare @theId 			int
		declare @IsDbo 			int
		
		declare @UIDFound 		int
		declare @DiagId			int
		declare @DiagIdTarg		int
		declare @u_name			sysname
		if((@diagramname is null) or (@new_diagramname is null))
		begin
			RAISERROR ('Invalid value', 16, 1);
			return -1
		end
	
		EXECUTE AS CALLER;
		select @theId = DATABASE_PRINCIPAL_ID();
		select @IsDbo = IS_MEMBER(N'db_owner'); 
		if(@owner_id is null)
			select @owner_id = @theId;
		REVERT;
	
		select @u_name = USER_NAME(@owner_id)
	
		select @DiagId = diagram_id, @UIDFound = principal_id from dbo.sysdiagrams where principal_id = @owner_id and name = @diagramname 
		if(@DiagId IS NULL or (@IsDbo = 0 and @UIDFound <> @theId))
		begin
			RAISERROR ('Diagram does not exist or you do not have permission.', 16, 1)
			return -3
		end
	
		-- if((@u_name is not null) and (@new_diagramname = @diagramname))	-- nothing will change
		--	return 0;
	
		if(@u_name is null)
			select @DiagIdTarg = diagram_id from dbo.sysdiagrams where principal_id = @theId and name = @new_diagramname
		else
			select @DiagIdTarg = diagram_id from dbo.sysdiagrams where principal_id = @owner_id and name = @new_diagramname
	
		if((@DiagIdTarg is not null) and  @DiagId <> @DiagIdTarg)
		begin
			RAISERROR ('The name is already used.', 16, 1);
			return -2
		end		
	
		if(@u_name is null)
			update dbo.sysdiagrams set [name] = @new_diagramname, principal_id = @theId where diagram_id = @DiagId
		else
			update dbo.sysdiagrams set [name] = @new_diagramname where diagram_id = @DiagId
		return 0
	END
GO


-- ----------------------------
-- procedure structure for sp_alterdiagram
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_alterdiagram]') AND type IN ('P', 'PC', 'RF', 'X'))
	DROP PROCEDURE[dbo].[sp_alterdiagram]
GO

CREATE PROCEDURE [dbo].[sp_alterdiagram]
	(
		@diagramname 	sysname,
		@owner_id	int	= null,
		@version 	int,
		@definition 	varbinary(max)
	)
	WITH EXECUTE AS 'dbo'
	AS
	BEGIN
		set nocount on
	
		declare @theId 			int
		declare @retval 		int
		declare @IsDbo 			int
		
		declare @UIDFound 		int
		declare @DiagId			int
		declare @ShouldChangeUID	int
	
		if(@diagramname is null)
		begin
			RAISERROR ('Invalid ARG', 16, 1)
			return -1
		end
	
		execute as caller;
		select @theId = DATABASE_PRINCIPAL_ID();	 
		select @IsDbo = IS_MEMBER(N'db_owner'); 
		if(@owner_id is null)
			select @owner_id = @theId;
		revert;
	
		select @ShouldChangeUID = 0
		select @DiagId = diagram_id, @UIDFound = principal_id from dbo.sysdiagrams where principal_id = @owner_id and name = @diagramname 
		
		if(@DiagId IS NULL or (@IsDbo = 0 and @theId <> @UIDFound))
		begin
			RAISERROR ('Diagram does not exist or you do not have permission.', 16, 1);
			return -3
		end
	
		if(@IsDbo <> 0)
		begin
			if(@UIDFound is null or USER_NAME(@UIDFound) is null) -- invalid principal_id
			begin
				select @ShouldChangeUID = 1 ;
			end
		end

		-- update dds data			
		update dbo.sysdiagrams set definition = @definition where diagram_id = @DiagId ;

		-- change owner
		if(@ShouldChangeUID = 1)
			update dbo.sysdiagrams set principal_id = @theId where diagram_id = @DiagId ;

		-- update dds version
		if(@version is not null)
			update dbo.sysdiagrams set version = @version where diagram_id = @DiagId ;

		return 0
	END
GO


-- ----------------------------
-- procedure structure for sp_dropdiagram
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_dropdiagram]') AND type IN ('P', 'PC', 'RF', 'X'))
	DROP PROCEDURE[dbo].[sp_dropdiagram]
GO

CREATE PROCEDURE [dbo].[sp_dropdiagram]
	(
		@diagramname 	sysname,
		@owner_id	int	= null
	)
	WITH EXECUTE AS 'dbo'
	AS
	BEGIN
		set nocount on
		declare @theId 			int
		declare @IsDbo 			int
		
		declare @UIDFound 		int
		declare @DiagId			int
	
		if(@diagramname is null)
		begin
			RAISERROR ('Invalid value', 16, 1);
			return -1
		end
	
		EXECUTE AS CALLER;
		select @theId = DATABASE_PRINCIPAL_ID();
		select @IsDbo = IS_MEMBER(N'db_owner'); 
		if(@owner_id is null)
			select @owner_id = @theId;
		REVERT; 
		
		select @DiagId = diagram_id, @UIDFound = principal_id from dbo.sysdiagrams where principal_id = @owner_id and name = @diagramname 
		if(@DiagId IS NULL or (@IsDbo = 0 and @UIDFound <> @theId))
		begin
			RAISERROR ('Diagram does not exist or you do not have permission.', 16, 1)
			return -3
		end
	
		delete from dbo.sysdiagrams where diagram_id = @DiagId;
	
		return 0;
	END
GO


-- ----------------------------
-- function structure for fn_diagramobjects
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[fn_diagramobjects]') AND type IN ('FN', 'FS', 'FT', 'IF', 'TF'))
	DROP FUNCTION[dbo].[fn_diagramobjects]
GO

CREATE FUNCTION [dbo].[fn_diagramobjects]() 
	RETURNS int
	WITH EXECUTE AS N'dbo'
	AS
	BEGIN
		declare @id_upgraddiagrams		int
		declare @id_sysdiagrams			int
		declare @id_helpdiagrams		int
		declare @id_helpdiagramdefinition	int
		declare @id_creatediagram	int
		declare @id_renamediagram	int
		declare @id_alterdiagram 	int 
		declare @id_dropdiagram		int
		declare @InstalledObjects	int

		select @InstalledObjects = 0

		select 	@id_upgraddiagrams = object_id(N'dbo.sp_upgraddiagrams'),
			@id_sysdiagrams = object_id(N'dbo.sysdiagrams'),
			@id_helpdiagrams = object_id(N'dbo.sp_helpdiagrams'),
			@id_helpdiagramdefinition = object_id(N'dbo.sp_helpdiagramdefinition'),
			@id_creatediagram = object_id(N'dbo.sp_creatediagram'),
			@id_renamediagram = object_id(N'dbo.sp_renamediagram'),
			@id_alterdiagram = object_id(N'dbo.sp_alterdiagram'), 
			@id_dropdiagram = object_id(N'dbo.sp_dropdiagram')

		if @id_upgraddiagrams is not null
			select @InstalledObjects = @InstalledObjects + 1
		if @id_sysdiagrams is not null
			select @InstalledObjects = @InstalledObjects + 2
		if @id_helpdiagrams is not null
			select @InstalledObjects = @InstalledObjects + 4
		if @id_helpdiagramdefinition is not null
			select @InstalledObjects = @InstalledObjects + 8
		if @id_creatediagram is not null
			select @InstalledObjects = @InstalledObjects + 16
		if @id_renamediagram is not null
			select @InstalledObjects = @InstalledObjects + 32
		if @id_alterdiagram  is not null
			select @InstalledObjects = @InstalledObjects + 64
		if @id_dropdiagram is not null
			select @InstalledObjects = @InstalledObjects + 128
		
		return @InstalledObjects 
	END
GO


-- ----------------------------
-- Auto increment value for account
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[account]', RESEED, 1)
GO


-- ----------------------------
-- Primary Key structure for table account
-- ----------------------------
ALTER TABLE [dbo].[account] ADD CONSTRAINT [PK_Account] PRIMARY KEY CLUSTERED ([id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for account_pack
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[account_pack]', RESEED, 1)
GO


-- ----------------------------
-- Primary Key structure for table account_pack
-- ----------------------------
ALTER TABLE [dbo].[account_pack] ADD CONSTRAINT [PK__account___3213E83FF61FA6A2] PRIMARY KEY CLUSTERED ([id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for decor
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[decor]', RESEED, 1)
GO


-- ----------------------------
-- Primary Key structure for table decor
-- ----------------------------
ALTER TABLE [dbo].[decor] ADD CONSTRAINT [PK_decors] PRIMARY KEY CLUSTERED ([id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for food
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[food]', RESEED, 1)
GO


-- ----------------------------
-- Primary Key structure for table food
-- ----------------------------
ALTER TABLE [dbo].[food] ADD CONSTRAINT [PK_Foods] PRIMARY KEY CLUSTERED ([id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for order
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[order]', RESEED, 1)
GO


-- ----------------------------
-- Primary Key structure for table order
-- ----------------------------
ALTER TABLE [dbo].[order] ADD CONSTRAINT [PK_Orders] PRIMARY KEY CLUSTERED ([id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for order_decor
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[order_decor]', RESEED, 1)
GO


-- ----------------------------
-- Primary Key structure for table order_decor
-- ----------------------------
ALTER TABLE [dbo].[order_decor] ADD CONSTRAINT [PK__order_de__3213E83F38E0085B] PRIMARY KEY CLUSTERED ([id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for order_food
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[order_food]', RESEED, 1)
GO


-- ----------------------------
-- Primary Key structure for table order_food
-- ----------------------------
ALTER TABLE [dbo].[order_food] ADD CONSTRAINT [PK__order_fo__3213E83F52822274] PRIMARY KEY CLUSTERED ([id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for order_room
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[order_room]', RESEED, 1)
GO


-- ----------------------------
-- Uniques structure for table order_room
-- ----------------------------
ALTER TABLE [dbo].[order_room] ADD CONSTRAINT [room_unique] UNIQUE NONCLUSTERED ([id_room] ASC)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table order_room
-- ----------------------------
ALTER TABLE [dbo].[order_room] ADD CONSTRAINT [PK__order_ro__3213E83F0E518FEB] PRIMARY KEY CLUSTERED ([id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for package
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[package]', RESEED, 1)
GO


-- ----------------------------
-- Primary Key structure for table package
-- ----------------------------
ALTER TABLE [dbo].[package] ADD CONSTRAINT [PK_packages] PRIMARY KEY CLUSTERED ([id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for room
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[room]', RESEED, 1)
GO


-- ----------------------------
-- Primary Key structure for table room
-- ----------------------------
ALTER TABLE [dbo].[room] ADD CONSTRAINT [PK_Rooms] PRIMARY KEY CLUSTERED ([id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Foreign Keys structure for table account_pack
-- ----------------------------
ALTER TABLE [dbo].[account_pack] ADD CONSTRAINT [account_pack_pack_fk] FOREIGN KEY ([id_account]) REFERENCES [dbo].[account] ([id]) ON DELETE NO ACTION ON UPDATE NO ACTION
GO

ALTER TABLE [dbo].[account_pack] ADD CONSTRAINT [pack_pack_fk] FOREIGN KEY ([id_pack]) REFERENCES [dbo].[package] ([id]) ON DELETE NO ACTION ON UPDATE NO ACTION
GO


-- ----------------------------
-- Foreign Keys structure for table decor
-- ----------------------------
ALTER TABLE [dbo].[decor] ADD CONSTRAINT [account_decor_fk] FOREIGN KEY ([created_by]) REFERENCES [dbo].[account] ([id]) ON DELETE NO ACTION ON UPDATE NO ACTION
GO


-- ----------------------------
-- Foreign Keys structure for table food
-- ----------------------------
ALTER TABLE [dbo].[food] ADD CONSTRAINT [account_food_fk] FOREIGN KEY ([created_by]) REFERENCES [dbo].[account] ([id]) ON DELETE NO ACTION ON UPDATE NO ACTION
GO


-- ----------------------------
-- Foreign Keys structure for table order
-- ----------------------------
ALTER TABLE [dbo].[order] ADD CONSTRAINT [account_fk] FOREIGN KEY ([created_by]) REFERENCES [dbo].[account] ([id]) ON DELETE CASCADE ON UPDATE CASCADE
GO


-- ----------------------------
-- Foreign Keys structure for table order_decor
-- ----------------------------
ALTER TABLE [dbo].[order_decor] ADD CONSTRAINT [order_decor_fk] FOREIGN KEY ([id_order]) REFERENCES [dbo].[order] ([id]) ON DELETE CASCADE ON UPDATE CASCADE
GO

ALTER TABLE [dbo].[order_decor] ADD CONSTRAINT [decor_fk] FOREIGN KEY ([id_decor]) REFERENCES [dbo].[decor] ([id]) ON DELETE CASCADE ON UPDATE CASCADE
GO


-- ----------------------------
-- Foreign Keys structure for table order_food
-- ----------------------------
ALTER TABLE [dbo].[order_food] ADD CONSTRAINT [order_food_fk] FOREIGN KEY ([id_order]) REFERENCES [dbo].[order] ([id]) ON DELETE CASCADE ON UPDATE CASCADE
GO

ALTER TABLE [dbo].[order_food] ADD CONSTRAINT [food_fk] FOREIGN KEY ([id_food]) REFERENCES [dbo].[food] ([id]) ON DELETE CASCADE ON UPDATE CASCADE
GO


-- ----------------------------
-- Foreign Keys structure for table order_room
-- ----------------------------
ALTER TABLE [dbo].[order_room] ADD CONSTRAINT [order_room_fk] FOREIGN KEY ([id_order]) REFERENCES [dbo].[order] ([id]) ON DELETE CASCADE ON UPDATE CASCADE
GO

ALTER TABLE [dbo].[order_room] ADD CONSTRAINT [room_fk] FOREIGN KEY ([id_room]) REFERENCES [dbo].[room] ([id]) ON DELETE CASCADE ON UPDATE CASCADE
GO


-- ----------------------------
-- Foreign Keys structure for table package
-- ----------------------------
ALTER TABLE [dbo].[package] ADD CONSTRAINT [account_pack_fk] FOREIGN KEY ([created_by]) REFERENCES [dbo].[account] ([id]) ON DELETE NO ACTION ON UPDATE NO ACTION
GO


-- ----------------------------
-- Foreign Keys structure for table room
-- ----------------------------
ALTER TABLE [dbo].[room] ADD CONSTRAINT [account_room_fk] FOREIGN KEY ([created_by]) REFERENCES [dbo].[account] ([id]) ON DELETE NO ACTION ON UPDATE NO ACTION
GO

