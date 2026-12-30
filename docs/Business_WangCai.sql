USE [master]
GO
/****** Object:  Database [Business_WangCai]    Script Date: 2026-12-28 16:07:18 ******/
CREATE DATABASE [Business_WangCai] ON  PRIMARY 
( NAME = N'Business_DotNet', FILENAME = N'D:\Dbs\Business_WangCai.mdf' , SIZE = 30592KB , MAXSIZE = UNLIMITED, FILEGROWTH = 1024KB )
 LOG ON 
( NAME = N'Business_DotNet_log', FILENAME = N'D:\Dbs\Business_WangCai_log.ldf' , SIZE = 52416KB , MAXSIZE = 2048GB , FILEGROWTH = 10%)
GO
ALTER DATABASE [Business_WangCai] SET COMPATIBILITY_LEVEL = 100
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [Business_WangCai].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [Business_WangCai] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [Business_WangCai] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [Business_WangCai] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [Business_WangCai] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [Business_WangCai] SET ARITHABORT OFF 
GO
ALTER DATABASE [Business_WangCai] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [Business_WangCai] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [Business_WangCai] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [Business_WangCai] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [Business_WangCai] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [Business_WangCai] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [Business_WangCai] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [Business_WangCai] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [Business_WangCai] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [Business_WangCai] SET  DISABLE_BROKER 
GO
ALTER DATABASE [Business_WangCai] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [Business_WangCai] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [Business_WangCai] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [Business_WangCai] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [Business_WangCai] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [Business_WangCai] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [Business_WangCai] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [Business_WangCai] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [Business_WangCai] SET  MULTI_USER 
GO
ALTER DATABASE [Business_WangCai] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [Business_WangCai] SET DB_CHAINING OFF 
GO
EXEC sys.sp_db_vardecimal_storage_format N'Business_WangCai', N'ON'
GO
USE [Business_WangCai]
GO
/****** Object:  Table [dbo].[BaseSequence]    Script Date: 2026-12-28 16:07:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseSequence](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](100) NOT NULL,
	[Prefix] [nvarchar](50) NULL,
	[Delimiter] [nvarchar](50) NULL,
	[Sequence] [int] NOT NULL,
	[Reduction] [int] NOT NULL,
	[Step] [int] NOT NULL,
	[IsVisible] [tinyint] NOT NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [int] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [int] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [int] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseSequence] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ITAMS_ApplicationAsset]    Script Date: 2026-12-28 16:07:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ITAMS_ApplicationAsset](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[ApplicationCode] [nvarchar](50) NULL,
	[ApplicationName] [nvarchar](50) NOT NULL,
	[ApplicationGroup] [nvarchar](50) NULL,
	[ApplicationType] [nvarchar](50) NOT NULL,
	[ApplicationUrl] [nvarchar](100) NULL,
	[ApplicationServer] [nvarchar](50) NULL,
	[DatabaseServer] [nvarchar](50) NULL,
	[RedisServer] [nvarchar](50) NULL,
	[ApiServer] [nvarchar](50) NULL,
	[Location] [nvarchar](50) NOT NULL,
	[Owner] [nvarchar](50) NULL,
	[Status] [nvarchar](50) NOT NULL,
	[SourceCode] [nvarchar](max) NULL,
	[Dependency] [nvarchar](max) NULL,
	[ActivationDate] [date] NULL,
	[ExpirationDate] [date] NULL,
	[AdministratorAccount] [nvarchar](100) NULL,
	[TestAccount] [nvarchar](100) NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [int] NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [int] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [int] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_ITAMS_ApplicationAsset] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ITAMS_DailyWorkLog]    Script Date: 2026-12-28 16:07:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ITAMS_DailyWorkLog](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[WorkingDate] [date] NOT NULL,
	[RequestCompany] [nvarchar](50) NOT NULL,
	[RequestDepartment] [nvarchar](50) NULL,
	[RequestUser] [nvarchar](50) NULL,
	[RequestLocation] [nvarchar](50) NULL,
	[Category] [nvarchar](50) NULL,
	[AssetCode] [nvarchar](50) NULL,
	[Requirement] [nvarchar](max) NOT NULL,
	[Description] [nvarchar](max) NULL,
	[Solution] [nvarchar](max) NULL,
	[Remark] [nvarchar](max) NULL,
	[WorkOrderNumber] [nvarchar](50) NULL,
	[CurrentOwnerUserId] [int] NOT NULL,
	[CurrentOwner] [nvarchar](50) NULL,
	[IsClosed] [tinyint] NOT NULL,
	[CloseTime] [datetime] NULL,
	[CloseUserId] [int] NOT NULL,
	[CloseUserName] [nvarchar](50) NULL,
	[CloseBy] [nvarchar](50) NULL,
	[SortCode] [int] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [int] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [int] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_ITAMS_DailyWorkLog] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ITAMS_DailyWorkLogChangeLog]    Script Date: 2026-12-28 16:07:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ITAMS_DailyWorkLogChangeLog](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[DailyWorkLogId] [int] NOT NULL,
	[Action] [nvarchar](50) NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [int] NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [int] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [int] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_ITAMS_DailyWorkLogChangeLog] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ITAMS_DatabaseAsset]    Script Date: 2026-12-28 16:07:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ITAMS_DatabaseAsset](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[DatabaseCode] [nvarchar](50) NOT NULL,
	[DatabaseName] [nvarchar](50) NULL,
	[DatabaseServer] [nvarchar](50) NOT NULL,
	[DatabaseGroup] [nvarchar](50) NULL,
	[DatabaseType] [nvarchar](50) NOT NULL,
	[DatabaseVersion] [nvarchar](50) NOT NULL,
	[DatabaseSize] [nvarchar](50) NULL,
	[BackupStrategy] [nvarchar](max) NULL,
	[IsProduction] [tinyint] NOT NULL,
	[Owner] [nvarchar](50) NULL,
	[Status] [nvarchar](50) NOT NULL,
	[ActivationDate] [date] NULL,
	[ExpirationDate] [date] NULL,
	[AdministratorAccount] [nvarchar](50) NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [int] NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [int] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [int] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_ITAMS_DatabaseAsset] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ITAMS_DomainAsset]    Script Date: 2026-12-28 16:07:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ITAMS_DomainAsset](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[DomainName] [nvarchar](50) NOT NULL,
	[DomainGroup] [nvarchar](50) NULL,
	[Registrant] [nvarchar](50) NOT NULL,
	[Registrar] [nvarchar](50) NOT NULL,
	[RegistrarUrl] [nvarchar](100) NOT NULL,
	[DNSServiceProvider] [nvarchar](50) NOT NULL,
	[RegistrationDate] [date] NOT NULL,
	[ExpirationDate] [date] NOT NULL,
	[ContactEmail] [nvarchar](50) NOT NULL,
	[AdministratorAccount] [nvarchar](50) NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [int] NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [int] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [int] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_ITAMS_DomainAsset] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ITAMS_GtdProject]    Script Date: 2026-12-28 16:07:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ITAMS_GtdProject](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[ParentId] [int] NOT NULL,
	[ProjectName] [nvarchar](50) NOT NULL,
	[ProjectDescription] [nvarchar](max) NULL,
	[ProjectPurpose] [nvarchar](max) NULL,
	[PlannedStartDate] [date] NULL,
	[PlannedEndDate] [date] NULL,
	[CurrentOwnerUserId] [int] NOT NULL,
	[CurrentOwner] [nvarchar](50) NULL,
	[CurrentStatus] [nvarchar](50) NULL,
	[ActualStartDate] [date] NULL,
	[ActualEndDate] [date] NULL,
	[ProjectRemark] [nvarchar](max) NULL,
	[SortCode] [int] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [int] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [int] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_ITAMS_GtdProject] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ITAMS_GtdProjectChangeLog]    Script Date: 2026-12-28 16:07:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ITAMS_GtdProjectChangeLog](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[ProjectId] [int] NOT NULL,
	[Action] [nvarchar](50) NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [int] NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [int] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [int] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_ITAMS_GtdProjectChangeLog] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ITAMS_GtdTask]    Script Date: 2026-12-28 16:07:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ITAMS_GtdTask](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[ProjectId] [int] NOT NULL,
	[ParentId] [int] NOT NULL,
	[TaskName] [nvarchar](50) NOT NULL,
	[TaskDescription] [nvarchar](max) NULL,
	[PlannedStartTime] [datetime] NULL,
	[PlannedEndTime] [datetime] NULL,
	[Recurrence] [nvarchar](50) NULL,
	[Category] [nvarchar](50) NULL,
	[Priority] [nvarchar](50) NULL,
	[Importance] [nvarchar](50) NULL,
	[Urgency] [nvarchar](50) NULL,
	[Input] [nvarchar](max) NULL,
	[Output] [nvarchar](max) NULL,
	[CurrentOwnerUserId] [int] NOT NULL,
	[CurrentOwner] [nvarchar](50) NULL,
	[Progress] [numeric](18, 2) NULL,
	[ActualStartTime] [datetime] NULL,
	[ActualEndTime] [datetime] NULL,
	[TaskRemark] [nvarchar](max) NULL,
	[IsClosed] [tinyint] NOT NULL,
	[CloseTime] [datetime] NULL,
	[CloseUserId] [int] NOT NULL,
	[CloseUserName] [nvarchar](50) NULL,
	[CloseBy] [nvarchar](50) NULL,
	[SortCode] [int] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [int] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [int] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_ITAMS_GtdTask] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ITAMS_GtdTaskChangeLog]    Script Date: 2026-12-28 16:07:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ITAMS_GtdTaskChangeLog](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[TaskId] [int] NOT NULL,
	[Action] [nvarchar](50) NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [int] NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [int] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [int] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_ITAMS_GtdTaskChangeLog] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ITAMS_HardwareAsset]    Script Date: 2026-12-28 16:07:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ITAMS_HardwareAsset](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[AssetCode] [nvarchar](50) NULL,
	[AssetName] [nvarchar](50) NOT NULL,
	[CurrentCompany] [nvarchar](50) NULL,
	[CurrentDepartment] [nvarchar](50) NULL,
	[CurrentLocation] [nvarchar](50) NULL,
	[CurrentOwner] [nvarchar](50) NULL,
	[CurrentUserName] [nvarchar](50) NULL,
	[CurrentUser] [nvarchar](50) NULL,
	[TypeId] [int] NOT NULL,
	[TypeName] [nvarchar](50) NULL,
	[Brand] [nvarchar](50) NULL,
	[Model] [nvarchar](50) NULL,
	[InternalCode] [nvarchar](50) NULL,
	[FixAssetCode] [nvarchar](50) NULL,
	[PurchaseDate] [date] NOT NULL,
	[PurchasePrice] [numeric](18, 2) NULL,
	[FirstUser] [nvarchar](50) NULL,
	[ServiceTag] [nvarchar](50) NULL,
	[ExpressServiceTag] [nvarchar](50) NULL,
	[OS] [nvarchar](50) NULL,
	[CPU] [nvarchar](50) NULL,
	[HardDisk] [nvarchar](50) NULL,
	[Memory] [nvarchar](50) NULL,
	[Monitor] [nvarchar](50) NULL,
	[Configuration] [nvarchar](max) NULL,
	[CurrentStatus] [nvarchar](50) NOT NULL,
	[SupplierCode] [nvarchar](50) NULL,
	[SupplierName] [nvarchar](50) NULL,
	[Remark] [nvarchar](max) NULL,
	[IsScraped] [tinyint] NOT NULL,
	[ScrapedDate] [date] NULL,
	[SortCode] [int] NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [int] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [int] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_ITAMS_HardwareAsset] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ITAMS_HardwareAssetChangeLog]    Script Date: 2026-12-28 16:07:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ITAMS_HardwareAssetChangeLog](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[AssetId] [int] NOT NULL,
	[AssetCode] [nvarchar](50) NULL,
	[AssetName] [nvarchar](50) NOT NULL,
	[Action] [nvarchar](50) NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [int] NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [int] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [int] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_ITAMS_HardwareAssetChangeLog] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ITAMS_HardwareAssetMaintenance]    Script Date: 2026-12-28 16:07:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ITAMS_HardwareAssetMaintenance](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[AssetId] [int] NOT NULL,
	[AssetCode] [nvarchar](50) NULL,
	[AssetName] [nvarchar](50) NOT NULL,
	[StartTime] [datetime] NOT NULL,
	[EndTime] [datetime] NOT NULL,
	[Cost] [decimal](18, 2) NOT NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [int] NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [int] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [int] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_ITAMS_HardwareAssetMaintenance] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ITAMS_HardwareAssetType]    Script Date: 2026-12-28 16:07:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ITAMS_HardwareAssetType](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
	[Prefix] [nvarchar](50) NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [int] NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [int] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [int] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_ITAMS_HardwareAssetType] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ITAMS_Issue]    Script Date: 2026-12-28 16:07:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ITAMS_Issue](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Subject] [nvarchar](50) NOT NULL,
	[CategoryId] [int] NOT NULL,
	[Description] [nvarchar](max) NULL,
	[ReportBy] [nvarchar](50) NOT NULL,
	[ReportTime] [date] NOT NULL,
	[StartTime] [datetime] NOT NULL,
	[EndTime] [datetime] NOT NULL,
	[Owner] [nvarchar](50) NOT NULL,
	[Solution] [nvarchar](max) NOT NULL,
	[Attachment] [nvarchar](max) NULL,
	[SortCode] [int] NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [int] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [int] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_ITAMS_Issue] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ITAMS_IssueCategory]    Script Date: 2026-12-28 16:07:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ITAMS_IssueCategory](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [int] NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [int] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [int] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_ITAMS_IssueCategory] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ITAMS_ServerAsset]    Script Date: 2026-12-28 16:07:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ITAMS_ServerAsset](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[ServerCode] [nvarchar](50) NOT NULL,
	[ServerName] [nvarchar](50) NULL,
	[ServerIp] [nvarchar](50) NOT NULL,
	[ServerGroup] [nvarchar](50) NULL,
	[ServerType] [nvarchar](50) NOT NULL,
	[Location] [nvarchar](50) NOT NULL,
	[OS] [nvarchar](100) NOT NULL,
	[CPU] [nvarchar](50) NULL,
	[HardDisk] [nvarchar](50) NULL,
	[Memory] [nvarchar](50) NULL,
	[Configuration] [nvarchar](max) NULL,
	[Application] [nvarchar](max) NOT NULL,
	[Owner] [nvarchar](50) NULL,
	[Status] [nvarchar](50) NOT NULL,
	[ActivationDate] [date] NULL,
	[ExpirationDate] [date] NULL,
	[AdministratorAccount] [nvarchar](50) NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [int] NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [int] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [int] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_ITAMS_ServerAsset] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[WangCaiMa_MetadataColumn]    Script Date: 2026-12-28 16:07:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[WangCaiMa_MetadataColumn](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[TableId] [int] NOT NULL,
	[TableName] [nvarchar](50) NULL,
	[ColumnName] [nvarchar](50) NOT NULL,
	[ColumnDescription] [nvarchar](100) NULL,
	[PropertyName] [nvarchar](50) NULL,
	[PropertyDescription] [nvarchar](100) NULL,
	[LabelName] [nvarchar](100) NULL,
	[LabelChineseName] [nvarchar](100) NULL,
	[DomainType] [nvarchar](50) NULL,
	[DataType] [nvarchar](50) NULL,
	[IsPrimaryKey] [tinyint] NOT NULL,
	[IsIdentity] [tinyint] NOT NULL,
	[AllowNull] [tinyint] NOT NULL,
	[Length] [int] NULL,
	[Precision] [int] NULL,
	[Scale] [int] NULL,
	[DefaultValue] [nvarchar](50) NULL,
	[InputType] [nvarchar](50) NULL,
	[IsIndexed] [tinyint] NOT NULL,
	[IndexType] [nvarchar](50) NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [int] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [int] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [int] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_WangCaiMa_MetadataColumn] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[WangCaiMa_MetadataProject]    Script Date: 2026-12-28 16:07:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[WangCaiMa_MetadataProject](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[UserCompanyId] [int] NOT NULL,
	[ProjectName] [nvarchar](50) NOT NULL,
	[ProjectDescription] [nvarchar](max) NOT NULL,
	[Remark] [nvarchar](max) NULL,
	[SortCode] [int] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [int] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [int] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_WangCaiMa_MetadataProject] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[WangCaiMa_MetadataTable]    Script Date: 2026-12-28 16:07:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[WangCaiMa_MetadataTable](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[ProjectId] [int] NOT NULL,
	[GroupName] [nvarchar](50) NULL,
	[TableName] [nvarchar](50) NOT NULL,
	[TableDescription] [nvarchar](100) NULL,
	[TableChineseDescription] [nvarchar](100) NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [int] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [int] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [int] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_WangCaiMa_MetadataTable] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseSequence]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseSequence]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseSequence]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseSequence]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [FullName]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [FullName] ON [dbo].[BaseSequence]
(
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [IsVisible]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [IsVisible] ON [dbo].[BaseSequence]
(
	[IsVisible] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [Prefix]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [Prefix] ON [dbo].[BaseSequence]
(
	[Prefix] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseSequence]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseSequence]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseSequence]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[ITAMS_HardwareAsset]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[ITAMS_HardwareAsset]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[ITAMS_HardwareAsset]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[ITAMS_HardwareAsset]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[ITAMS_HardwareAsset]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[ITAMS_HardwareAsset]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[ITAMS_HardwareAsset]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[ITAMS_HardwareAssetChangeLog]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[ITAMS_HardwareAssetChangeLog]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[ITAMS_HardwareAssetChangeLog]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[ITAMS_HardwareAssetChangeLog]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[ITAMS_HardwareAssetChangeLog]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[ITAMS_HardwareAssetChangeLog]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[ITAMS_HardwareAssetChangeLog]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[ITAMS_HardwareAssetMaintenance]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[ITAMS_HardwareAssetMaintenance]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[ITAMS_HardwareAssetMaintenance]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[ITAMS_HardwareAssetMaintenance]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[ITAMS_HardwareAssetMaintenance]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[ITAMS_HardwareAssetMaintenance]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[ITAMS_HardwareAssetMaintenance]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[ITAMS_HardwareAssetType]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[ITAMS_HardwareAssetType]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[ITAMS_HardwareAssetType]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[ITAMS_HardwareAssetType]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[ITAMS_HardwareAssetType]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[ITAMS_HardwareAssetType]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[ITAMS_HardwareAssetType]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[ITAMS_Issue]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[ITAMS_Issue]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[ITAMS_Issue]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[ITAMS_Issue]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[ITAMS_Issue]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[ITAMS_Issue]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[ITAMS_Issue]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[ITAMS_IssueCategory]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[ITAMS_IssueCategory]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[ITAMS_IssueCategory]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[ITAMS_IssueCategory]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[ITAMS_IssueCategory]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[ITAMS_IssueCategory]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-28 16:07:18 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[ITAMS_IssueCategory]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
-- 列表查询通用复合索引：覆盖 Deleted/Enabled 软删与启用过滤，并按 CreateTime DESC 排序
-- 避免深分页排序全表扫描，替代多个低选择性的单列索引
CREATE NONCLUSTERED INDEX [IX_BaseSequence_Deleted_Enabled_CreateTime] ON [dbo].[BaseSequence]
(
	[Deleted] ASC,
	[Enabled] ASC,
	[CreateTime] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_ITAMS_ApplicationAsset_Deleted_Enabled_CreateTime] ON [dbo].[ITAMS_ApplicationAsset]
(
	[Deleted] ASC,
	[Enabled] ASC,
	[CreateTime] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_ITAMS_DailyWorkLog_Deleted_Enabled_CreateTime] ON [dbo].[ITAMS_DailyWorkLog]
(
	[Deleted] ASC,
	[Enabled] ASC,
	[CreateTime] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_ITAMS_DailyWorkLogChangeLog_Deleted_Enabled_CreateTime] ON [dbo].[ITAMS_DailyWorkLogChangeLog]
(
	[Deleted] ASC,
	[Enabled] ASC,
	[CreateTime] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_ITAMS_DatabaseAsset_Deleted_Enabled_CreateTime] ON [dbo].[ITAMS_DatabaseAsset]
(
	[Deleted] ASC,
	[Enabled] ASC,
	[CreateTime] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_ITAMS_DomainAsset_Deleted_Enabled_CreateTime] ON [dbo].[ITAMS_DomainAsset]
(
	[Deleted] ASC,
	[Enabled] ASC,
	[CreateTime] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_ITAMS_GtdProject_Deleted_Enabled_CreateTime] ON [dbo].[ITAMS_GtdProject]
(
	[Deleted] ASC,
	[Enabled] ASC,
	[CreateTime] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_ITAMS_GtdProjectChangeLog_Deleted_Enabled_CreateTime] ON [dbo].[ITAMS_GtdProjectChangeLog]
(
	[Deleted] ASC,
	[Enabled] ASC,
	[CreateTime] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_ITAMS_GtdTask_Deleted_Enabled_CreateTime] ON [dbo].[ITAMS_GtdTask]
(
	[Deleted] ASC,
	[Enabled] ASC,
	[CreateTime] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_ITAMS_GtdTaskChangeLog_Deleted_Enabled_CreateTime] ON [dbo].[ITAMS_GtdTaskChangeLog]
(
	[Deleted] ASC,
	[Enabled] ASC,
	[CreateTime] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_ITAMS_HardwareAsset_Deleted_Enabled_CreateTime] ON [dbo].[ITAMS_HardwareAsset]
(
	[Deleted] ASC,
	[Enabled] ASC,
	[CreateTime] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_ITAMS_HardwareAssetChangeLog_Deleted_Enabled_CreateTime] ON [dbo].[ITAMS_HardwareAssetChangeLog]
(
	[Deleted] ASC,
	[Enabled] ASC,
	[CreateTime] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_ITAMS_HardwareAssetMaintenance_Deleted_Enabled_CreateTime] ON [dbo].[ITAMS_HardwareAssetMaintenance]
(
	[Deleted] ASC,
	[Enabled] ASC,
	[CreateTime] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_ITAMS_HardwareAssetType_Deleted_Enabled_CreateTime] ON [dbo].[ITAMS_HardwareAssetType]
(
	[Deleted] ASC,
	[Enabled] ASC,
	[CreateTime] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_ITAMS_Issue_Deleted_Enabled_CreateTime] ON [dbo].[ITAMS_Issue]
(
	[Deleted] ASC,
	[Enabled] ASC,
	[CreateTime] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_ITAMS_IssueCategory_Deleted_Enabled_CreateTime] ON [dbo].[ITAMS_IssueCategory]
(
	[Deleted] ASC,
	[Enabled] ASC,
	[CreateTime] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_ITAMS_ServerAsset_Deleted_Enabled_CreateTime] ON [dbo].[ITAMS_ServerAsset]
(
	[Deleted] ASC,
	[Enabled] ASC,
	[CreateTime] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_WangCaiMa_MetadataColumn_Deleted_Enabled_CreateTime] ON [dbo].[WangCaiMa_MetadataColumn]
(
	[Deleted] ASC,
	[Enabled] ASC,
	[CreateTime] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_WangCaiMa_MetadataProject_Deleted_Enabled_CreateTime] ON [dbo].[WangCaiMa_MetadataProject]
(
	[Deleted] ASC,
	[Enabled] ASC,
	[CreateTime] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_WangCaiMa_MetadataTable_Deleted_Enabled_CreateTime] ON [dbo].[WangCaiMa_MetadataTable]
(
	[Deleted] ASC,
	[Enabled] ASC,
	[CreateTime] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
ALTER TABLE [dbo].[BaseSequence] ADD  CONSTRAINT [DF_Base_Sequence_Sequence]  DEFAULT ((10000000)) FOR [Sequence]
GO
ALTER TABLE [dbo].[BaseSequence] ADD  CONSTRAINT [DF_Base_Sequence_Degression]  DEFAULT ((9999999)) FOR [Reduction]
GO
ALTER TABLE [dbo].[BaseSequence] ADD  CONSTRAINT [DF_Base_Sequence_Step]  DEFAULT ((1)) FOR [Step]
GO
ALTER TABLE [dbo].[BaseSequence] ADD  CONSTRAINT [DF_BaseSequence_IsVisible]  DEFAULT ((1)) FOR [IsVisible]
GO
ALTER TABLE [dbo].[BaseSequence] ADD  CONSTRAINT [DF_BaseSequence_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseSequence] ADD  CONSTRAINT [DF_BaseSequence_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseSequence] ADD  CONSTRAINT [DF_BaseSequence_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseSequence] ADD  CONSTRAINT [DF_BaseSequence_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseSequence] ADD  CONSTRAINT [DF_BaseSequence_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseSequence] ADD  CONSTRAINT [DF_BaseSequence_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseSequence] ADD  CONSTRAINT [DF_BaseSequence_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[ITAMS_ApplicationAsset] ADD  CONSTRAINT [DF_ITAMS_ApplicationAsset_Status]  DEFAULT (N'使用中') FOR [Status]
GO
ALTER TABLE [dbo].[ITAMS_ApplicationAsset] ADD  CONSTRAINT [DF_ITAMS_ApplicationAsset_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[ITAMS_ApplicationAsset] ADD  CONSTRAINT [DF_ITAMS_ApplicationAsset_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[ITAMS_ApplicationAsset] ADD  CONSTRAINT [DF_ITAMS_ApplicationAsset_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[ITAMS_ApplicationAsset] ADD  CONSTRAINT [DF_ITAMS_ApplicationAsset_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[ITAMS_ApplicationAsset] ADD  CONSTRAINT [DF_ITAMS_ApplicationAsset_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[ITAMS_ApplicationAsset] ADD  CONSTRAINT [DF_ITAMS_ApplicationAsset_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[ITAMS_ApplicationAsset] ADD  CONSTRAINT [DF_ITAMS_ApplicationAsset_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[ITAMS_DailyWorkLog] ADD  CONSTRAINT [DF_ITAMS_DailyWorkLog_WorkingDate]  DEFAULT (getdate()) FOR [WorkingDate]
GO
ALTER TABLE [dbo].[ITAMS_DailyWorkLog] ADD  CONSTRAINT [DF_ITAMS_DailyWorkLog_CurrentUserId]  DEFAULT ((0)) FOR [CurrentOwnerUserId]
GO
ALTER TABLE [dbo].[ITAMS_DailyWorkLog] ADD  CONSTRAINT [DF_ITAMS_DailyWorkLog_IsClosed]  DEFAULT ((0)) FOR [IsClosed]
GO
ALTER TABLE [dbo].[ITAMS_DailyWorkLog] ADD  CONSTRAINT [DF_ITAMS_DailyWorkLog_CloseUserId]  DEFAULT ((0)) FOR [CloseUserId]
GO
ALTER TABLE [dbo].[ITAMS_DailyWorkLog] ADD  CONSTRAINT [DF_ITAMS_DailyWorkLog_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[ITAMS_DailyWorkLog] ADD  CONSTRAINT [DF_ITAMS_DailyWorkLog_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[ITAMS_DailyWorkLog] ADD  CONSTRAINT [DF_ITAMS_DailyWorkLog_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[ITAMS_DailyWorkLog] ADD  CONSTRAINT [DF_ITAMS_DailyWorkLog_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[ITAMS_DailyWorkLog] ADD  CONSTRAINT [DF_ITAMS_DailyWorkLog_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[ITAMS_DailyWorkLog] ADD  CONSTRAINT [DF_ITAMS_DailyWorkLog_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[ITAMS_DailyWorkLog] ADD  CONSTRAINT [DF_ITAMS_DailyWorkLog_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[ITAMS_DailyWorkLogChangeLog] ADD  CONSTRAINT [DF_ITAMS_DailyWorkLogChangeLog_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[ITAMS_DailyWorkLogChangeLog] ADD  CONSTRAINT [DF_ITAMS_DailyWorkLogChangeLog_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[ITAMS_DailyWorkLogChangeLog] ADD  CONSTRAINT [DF_ITAMS_DailyWorkLogChangeLog_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[ITAMS_DailyWorkLogChangeLog] ADD  CONSTRAINT [DF_ITAMS_DailyWorkLogChangeLog_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[ITAMS_DailyWorkLogChangeLog] ADD  CONSTRAINT [DF_ITAMS_DailyWorkLogChangeLog_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[ITAMS_DailyWorkLogChangeLog] ADD  CONSTRAINT [DF_ITAMS_DailyWorkLogChangeLog_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[ITAMS_DailyWorkLogChangeLog] ADD  CONSTRAINT [DF_ITAMS_DailyWorkLogChangeLog_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[ITAMS_DatabaseAsset] ADD  CONSTRAINT [DF_ITAMS_DatabaseAsset_IsProduction]  DEFAULT ((1)) FOR [IsProduction]
GO
ALTER TABLE [dbo].[ITAMS_DatabaseAsset] ADD  CONSTRAINT [DF_ITAMS_DatabaseAsset_Status]  DEFAULT (N'使用中') FOR [Status]
GO
ALTER TABLE [dbo].[ITAMS_DatabaseAsset] ADD  CONSTRAINT [DF_ITAMS_DatabaseAsset_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[ITAMS_DatabaseAsset] ADD  CONSTRAINT [DF_ITAMS_DatabaseAsset_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[ITAMS_DatabaseAsset] ADD  CONSTRAINT [DF_ITAMS_DatabaseAsset_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[ITAMS_DatabaseAsset] ADD  CONSTRAINT [DF_ITAMS_DatabaseAsset_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[ITAMS_DatabaseAsset] ADD  CONSTRAINT [DF_ITAMS_DatabaseAsset_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[ITAMS_DatabaseAsset] ADD  CONSTRAINT [DF_ITAMS_DatabaseAsset_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[ITAMS_DatabaseAsset] ADD  CONSTRAINT [DF_ITAMS_DatabaseAsset_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[ITAMS_DomainAsset] ADD  CONSTRAINT [DF_ITAMS_DomainAsset_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[ITAMS_DomainAsset] ADD  CONSTRAINT [DF_ITAMS_DomainAsset_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[ITAMS_DomainAsset] ADD  CONSTRAINT [DF_ITAMS_DomainAsset_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[ITAMS_DomainAsset] ADD  CONSTRAINT [DF_ITAMS_DomainAsset_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[ITAMS_DomainAsset] ADD  CONSTRAINT [DF_ITAMS_DomainAsset_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[ITAMS_DomainAsset] ADD  CONSTRAINT [DF_ITAMS_DomainAsset_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[ITAMS_DomainAsset] ADD  CONSTRAINT [DF_ITAMS_DomainAsset_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[ITAMS_GtdProject] ADD  CONSTRAINT [DF_ITAMS_GtdProject_ParentId]  DEFAULT ((0)) FOR [ParentId]
GO
ALTER TABLE [dbo].[ITAMS_GtdProject] ADD  CONSTRAINT [DF_ITAMS_GtdProject_CurrentUserId]  DEFAULT ((0)) FOR [CurrentOwnerUserId]
GO
ALTER TABLE [dbo].[ITAMS_GtdProject] ADD  CONSTRAINT [DF_ITAMS_GtdProject_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[ITAMS_GtdProject] ADD  CONSTRAINT [DF_ITAMS_GtdProject_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[ITAMS_GtdProject] ADD  CONSTRAINT [DF_ITAMS_GtdProject_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[ITAMS_GtdProject] ADD  CONSTRAINT [DF_ITAMS_GtdProject_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[ITAMS_GtdProject] ADD  CONSTRAINT [DF_ITAMS_GtdProject_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[ITAMS_GtdProject] ADD  CONSTRAINT [DF_ITAMS_GtdProject_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[ITAMS_GtdProject] ADD  CONSTRAINT [DF_ITAMS_GtdProject_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[ITAMS_GtdProjectChangeLog] ADD  CONSTRAINT [DF_ITAMS_GtdProjectChangeLog_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[ITAMS_GtdProjectChangeLog] ADD  CONSTRAINT [DF_ITAMS_GtdProjectChangeLog_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[ITAMS_GtdProjectChangeLog] ADD  CONSTRAINT [DF_ITAMS_GtdProjectChangeLog_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[ITAMS_GtdProjectChangeLog] ADD  CONSTRAINT [DF_ITAMS_GtdProjectChangeLog_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[ITAMS_GtdProjectChangeLog] ADD  CONSTRAINT [DF_ITAMS_GtdProjectChangeLog_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[ITAMS_GtdProjectChangeLog] ADD  CONSTRAINT [DF_ITAMS_GtdProjectChangeLog_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[ITAMS_GtdProjectChangeLog] ADD  CONSTRAINT [DF_ITAMS_GtdProjectChangeLog_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[ITAMS_GtdTask] ADD  CONSTRAINT [DF_ITAMS_GtdTask_ParentId]  DEFAULT ((0)) FOR [ParentId]
GO
ALTER TABLE [dbo].[ITAMS_GtdTask] ADD  CONSTRAINT [DF_ITAMS_GtdTask_Recurring]  DEFAULT (N'无') FOR [Recurrence]
GO
ALTER TABLE [dbo].[ITAMS_GtdTask] ADD  CONSTRAINT [DF_ITAMS_GtdTask_CurrentUserId]  DEFAULT ((0)) FOR [CurrentOwnerUserId]
GO
ALTER TABLE [dbo].[ITAMS_GtdTask] ADD  CONSTRAINT [DF_ITAMS_GtdTask_Progress]  DEFAULT ((0)) FOR [Progress]
GO
ALTER TABLE [dbo].[ITAMS_GtdTask] ADD  CONSTRAINT [DF_ITAMS_GtdTask_IsClosed]  DEFAULT ((0)) FOR [IsClosed]
GO
ALTER TABLE [dbo].[ITAMS_GtdTask] ADD  CONSTRAINT [DF_ITAMS_GtdTask_CloseUserId]  DEFAULT ((0)) FOR [CloseUserId]
GO
ALTER TABLE [dbo].[ITAMS_GtdTask] ADD  CONSTRAINT [DF_ITAMS_GtdTask_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[ITAMS_GtdTask] ADD  CONSTRAINT [DF_ITAMS_GtdTask_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[ITAMS_GtdTask] ADD  CONSTRAINT [DF_ITAMS_GtdTask_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[ITAMS_GtdTask] ADD  CONSTRAINT [DF_ITAMS_GtdTask_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[ITAMS_GtdTask] ADD  CONSTRAINT [DF_ITAMS_GtdTask_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[ITAMS_GtdTask] ADD  CONSTRAINT [DF_ITAMS_GtdTask_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[ITAMS_GtdTask] ADD  CONSTRAINT [DF_ITAMS_GtdTask_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[ITAMS_GtdTaskChangeLog] ADD  CONSTRAINT [DF_ITAMS_GtdTaskChangeLog_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[ITAMS_GtdTaskChangeLog] ADD  CONSTRAINT [DF_ITAMS_GtdTaskChangeLog_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[ITAMS_GtdTaskChangeLog] ADD  CONSTRAINT [DF_ITAMS_GtdTaskChangeLog_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[ITAMS_GtdTaskChangeLog] ADD  CONSTRAINT [DF_ITAMS_GtdTaskChangeLog_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[ITAMS_GtdTaskChangeLog] ADD  CONSTRAINT [DF_ITAMS_GtdTaskChangeLog_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[ITAMS_GtdTaskChangeLog] ADD  CONSTRAINT [DF_ITAMS_GtdTaskChangeLog_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[ITAMS_GtdTaskChangeLog] ADD  CONSTRAINT [DF_ITAMS_GtdTaskChangeLog_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAsset] ADD  CONSTRAINT [DF_ITAMS_HardwareAsset_IsScraped]  DEFAULT ((0)) FOR [IsScraped]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAsset] ADD  CONSTRAINT [DF_ITAMS_HardwareAsset_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAsset] ADD  CONSTRAINT [DF_ITAMS_HardwareAsset_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAsset] ADD  CONSTRAINT [DF_ITAMS_HardwareAsset_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAsset] ADD  CONSTRAINT [DF_ITAMS_HardwareAsset_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAsset] ADD  CONSTRAINT [DF_ITAMS_HardwareAsset_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAsset] ADD  CONSTRAINT [DF_ITAMS_HardwareAsset_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAsset] ADD  CONSTRAINT [DF_ITAMS_HardwareAsset_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetChangeLog] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetChangeLog_AssetId]  DEFAULT ((0)) FOR [AssetId]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetChangeLog] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetChangeLog_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetChangeLog] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetChangeLog_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetChangeLog] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetChangeLog_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetChangeLog] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetChangeLog_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetChangeLog] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetChangeLog_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetChangeLog] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetChangeLog_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetChangeLog] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetChangeLog_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetMaintenance] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetMaintenance_AssetId]  DEFAULT ((0)) FOR [AssetId]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetMaintenance] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetMaintenance_Cost]  DEFAULT ((0)) FOR [Cost]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetMaintenance] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetMaintenance_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetMaintenance] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetMaintenance_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetMaintenance] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetMaintenance_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetMaintenance] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetMaintenance_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetMaintenance] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetMaintenance_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetMaintenance] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetMaintenance_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetMaintenance] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetMaintenance_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetType] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetType_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetType] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetType_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetType] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetType_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetType] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetType_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetType] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetType_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetType] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetType_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[ITAMS_HardwareAssetType] ADD  CONSTRAINT [DF_ITAMS_HardwareAssetType_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[ITAMS_Issue] ADD  CONSTRAINT [DF_ITAMS_Issue_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[ITAMS_Issue] ADD  CONSTRAINT [DF_ITAMS_Issue_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[ITAMS_Issue] ADD  CONSTRAINT [DF_ITAMS_Issue_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[ITAMS_Issue] ADD  CONSTRAINT [DF_ITAMS_Issue_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[ITAMS_Issue] ADD  CONSTRAINT [DF_ITAMS_Issue_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[ITAMS_Issue] ADD  CONSTRAINT [DF_ITAMS_Issue_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[ITAMS_Issue] ADD  CONSTRAINT [DF_ITAMS_Issue_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[ITAMS_IssueCategory] ADD  CONSTRAINT [DF_ITAMS_IssueCategory_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[ITAMS_IssueCategory] ADD  CONSTRAINT [DF_ITAMS_IssueCategory_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[ITAMS_IssueCategory] ADD  CONSTRAINT [DF_ITAMS_IssueCategory_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[ITAMS_IssueCategory] ADD  CONSTRAINT [DF_ITAMS_IssueCategory_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[ITAMS_IssueCategory] ADD  CONSTRAINT [DF_ITAMS_IssueCategory_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[ITAMS_IssueCategory] ADD  CONSTRAINT [DF_ITAMS_IssueCategory_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[ITAMS_IssueCategory] ADD  CONSTRAINT [DF_ITAMS_IssueCategory_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[ITAMS_ServerAsset] ADD  CONSTRAINT [DF_ITAMS_ServerAsset_Status]  DEFAULT (N'使用中') FOR [Status]
GO
ALTER TABLE [dbo].[ITAMS_ServerAsset] ADD  CONSTRAINT [DF_ITAMS_ServerAsset_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[ITAMS_ServerAsset] ADD  CONSTRAINT [DF_ITAMS_ServerAsset_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[ITAMS_ServerAsset] ADD  CONSTRAINT [DF_ITAMS_ServerAsset_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[ITAMS_ServerAsset] ADD  CONSTRAINT [DF_ITAMS_ServerAsset_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[ITAMS_ServerAsset] ADD  CONSTRAINT [DF_ITAMS_ServerAsset_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[ITAMS_ServerAsset] ADD  CONSTRAINT [DF_ITAMS_ServerAsset_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[ITAMS_ServerAsset] ADD  CONSTRAINT [DF_ITAMS_ServerAsset_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataColumn] ADD  CONSTRAINT [DF_WangCaiMa_MetadataColumn_TableId]  DEFAULT ((0)) FOR [TableId]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataColumn] ADD  CONSTRAINT [DF_WangCaiMa_MetadataColumn_IsPrimaryKey]  DEFAULT ((0)) FOR [IsPrimaryKey]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataColumn] ADD  CONSTRAINT [DF_WangCaiMa_MetadataColumn_IsIdentity]  DEFAULT ((0)) FOR [IsIdentity]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataColumn] ADD  CONSTRAINT [DF_WangCaiMa_MetadataColumn_AllowNull]  DEFAULT ((1)) FOR [AllowNull]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataColumn] ADD  CONSTRAINT [DF_WangCaiMa_MetadataColumn_IsIndexed]  DEFAULT ((0)) FOR [IsIndexed]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataColumn] ADD  CONSTRAINT [DF_WangCaiMa_MetadataColumn_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataColumn] ADD  CONSTRAINT [DF_WangCaiMa_MetadataColumn_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataColumn] ADD  CONSTRAINT [DF_WangCaiMa_MetadataColumn_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataColumn] ADD  CONSTRAINT [DF_WangCaiMa_MetadataColumn_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataColumn] ADD  CONSTRAINT [DF_WangCaiMa_MetadataColumn_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataColumn] ADD  CONSTRAINT [DF_WangCaiMa_MetadataColumn_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataColumn] ADD  CONSTRAINT [DF_WangCaiMa_MetadataColumn_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataProject] ADD  CONSTRAINT [DF_WangCaiMa_MetadataProject_UserCompanyId]  DEFAULT ((0)) FOR [UserCompanyId]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataProject] ADD  CONSTRAINT [DF_WangCaiMa_MetadataProject_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataProject] ADD  CONSTRAINT [DF_WangCaiMa_MetadataProject_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataProject] ADD  CONSTRAINT [DF_WangCaiMa_MetadataProject_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataProject] ADD  CONSTRAINT [DF_WangCaiMa_MetadataProject_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataProject] ADD  CONSTRAINT [DF_WangCaiMa_MetadataProject_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataProject] ADD  CONSTRAINT [DF_WangCaiMa_MetadataProject_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataProject] ADD  CONSTRAINT [DF_WangCaiMa_MetadataProject_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataTable] ADD  CONSTRAINT [DF_WangCaiMa_MetadataTable_ProjectId]  DEFAULT ((0)) FOR [ProjectId]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataTable] ADD  CONSTRAINT [DF_WangCaiMa_MetadataTable_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataTable] ADD  CONSTRAINT [DF_WangCaiMa_MetadataTable_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataTable] ADD  CONSTRAINT [DF_WangCaiMa_MetadataTable_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataTable] ADD  CONSTRAINT [DF_WangCaiMa_MetadataTable_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataTable] ADD  CONSTRAINT [DF_WangCaiMa_MetadataTable_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataTable] ADD  CONSTRAINT [DF_WangCaiMa_MetadataTable_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[WangCaiMa_MetadataTable] ADD  CONSTRAINT [DF_WangCaiMa_MetadataTable_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
/****** Object:  StoredProcedure [dbo].[GetRecordByPage]    Script Date: 2026-12-28 16:07:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:      Troy Cui 崔文远
-- Description: 分页存储过程（建库脚本已内置修正版；SQL Server 2008 / 2008 R2 及以上通用）
--   如需原生 OFFSET/FETCH 版本（SQL Server 2012+），导入本脚本后可另行执行 docs/GetRecordByPage_SQL2012.sql
-- =============================================
CREATE PROCEDURE [dbo].[GetRecordByPage]
    @TableName          NVARCHAR(MAX),              -- 表名（支持 Table、[Table]、dbo.Table、[dbo].[Table]）
    @SelectField        NVARCHAR(MAX) = N'*',       -- 查询字段（支持 '*' 或逗号分隔列名，列名可带 [ ]）
    @WhereConditional   NVARCHAR(MAX) = N'',        -- 查询条件（不带 WHERE；支持 NULL）
    @SortExpression     NVARCHAR(MAX) = N'Id',      -- 排序字段（支持逗号分隔多列，如 'CreateTime DESC, Id'）
    @PageSize           INT = 20,                   -- 每页条数（必须 > 0）
    @PageNo             INT = 1,                    -- 页码（从 1 开始；超出末页时钳制到最后一页）
    @RecordCount        INT OUTPUT,                 -- 输出参数：满足条件的总记录数
    @SortDirection      NVARCHAR(MAX) = N'DESC'     -- 默认排序方向（ASC 或 DESC）
AS
BEGIN
    SET NOCOUNT ON;
    SET ANSI_NULLS ON;
    SET QUOTED_IDENTIFIER ON;

    DECLARE @MajorVersion   INT;
    DECLARE @ProductVersion NVARCHAR(128);
    DECLARE @VersionPos     INT;
    DECLARE @SafeTable      NVARCHAR(516);
    DECLARE @SafeSelect     NVARCHAR(MAX);
    DECLARE @SafeOrderBy    NVARCHAR(MAX);
    DECLARE @WhereClause    NVARCHAR(MAX) = N'';
    DECLARE @CountSql       NVARCHAR(MAX);
    DECLARE @PageSql        NVARCHAR(MAX);
    DECLARE @PageParams     NVARCHAR(200);
    DECLARE @PageCount      INT;
    DECLARE @Offset         INT;
    DECLARE @BeginRow       INT;
    DECLARE @EndRow         INT;
    DECLARE @StarCols       NVARCHAR(MAX);
    DECLARE @RowNumCol      NVARCHAR(128) = N'_GrbpRowNum';

    DECLARE @Item   NVARCHAR(MAX);
    DECLARE @Part   NVARCHAR(MAX);
    DECLARE @Seg1   NVARCHAR(128);
    DECLARE @Seg2   NVARCHAR(128);
    DECLARE @DotPos INT;
    DECLARE @Pos    INT;
    DECLARE @Dir    NVARCHAR(4);

    -- 1. 校验分页参数与排序方向
    IF @PageSize IS NULL OR @PageSize <= 0
    BEGIN
        RAISERROR(N'GetRecordByPage: @PageSize must be greater than 0.', 16, 1);
        RETURN;
    END
    IF @PageNo IS NULL OR @PageNo < 1
        SET @PageNo = 1;

    SET @SortDirection = UPPER(LTRIM(RTRIM(ISNULL(@SortDirection, N'DESC'))));
    IF @SortDirection NOT IN (N'ASC', N'DESC')
    BEGIN
        RAISERROR(N'GetRecordByPage: @SortDirection must be ASC or DESC.', 16, 1);
        RETURN;
    END

    -- 2. 表名规范化：[schema.]table 逐段去括号并 QUOTENAME，禁止跨库三段/四段及注入字符
    SET @TableName = LTRIM(RTRIM(ISNULL(@TableName, N'')));
    IF @TableName = N'' OR CHARINDEX(N';', @TableName) > 0 OR CHARINDEX(N'''', @TableName) > 0
        OR CHARINDEX(N'--', @TableName) > 0 OR CHARINDEX(N'/*', @TableName) > 0
        OR CHARINDEX(N' ', @TableName) > 0
        OR PARSENAME(@TableName, 3) IS NOT NULL OR PARSENAME(@TableName, 4) IS NOT NULL
        OR PARSENAME(@TableName, 1) IS NULL
    BEGIN
        RAISERROR(N'GetRecordByPage: invalid @TableName.', 16, 1);
        RETURN;
    END

    IF PARSENAME(@TableName, 2) IS NOT NULL
    BEGIN
        SET @Seg1 = PARSENAME(@TableName, 2);
        SET @Seg2 = PARSENAME(@TableName, 1);
        IF LEFT(@Seg1, 1) = N'[' AND RIGHT(@Seg1, 1) = N']'
            SET @Seg1 = REPLACE(SUBSTRING(@Seg1, 2, LEN(@Seg1) - 2), N']]', N']');
        IF LEFT(@Seg2, 1) = N'[' AND RIGHT(@Seg2, 1) = N']'
            SET @Seg2 = REPLACE(SUBSTRING(@Seg2, 2, LEN(@Seg2) - 2), N']]', N']');
        SET @SafeTable = QUOTENAME(@Seg1) + N'.' + QUOTENAME(@Seg2);
    END
    ELSE
    BEGIN
        SET @Seg1 = PARSENAME(@TableName, 1);
        IF LEFT(@Seg1, 1) = N'[' AND RIGHT(@Seg1, 1) = N']'
            SET @Seg1 = REPLACE(SUBSTRING(@Seg1, 2, LEN(@Seg1) - 2), N']]', N']');
        SET @SafeTable = QUOTENAME(@Seg1);
    END
    IF @SafeTable IS NULL OR QUOTENAME(@Seg1) IS NULL
    BEGIN
        RAISERROR(N'GetRecordByPage: identifier too long in @TableName.', 16, 1);
        RETURN;
    END

    -- 规范化查询字段列表（兼容带 [ ] 的列名，逐段 QUOTENAME 防注入）
    SET @SelectField = LTRIM(RTRIM(ISNULL(@SelectField, N'*')));
    IF @SelectField = N'' OR @SelectField = N'*'
    BEGIN
        SET @SafeSelect = N'*';
    END
    ELSE
    BEGIN
        SET @SafeSelect = N'';
        SET @Item = @SelectField + N',';
        WHILE CHARINDEX(N',', @Item) > 0
        BEGIN
            SET @Pos = CHARINDEX(N',', @Item);
            SET @Part = LTRIM(RTRIM(SUBSTRING(@Item, 1, @Pos - 1)));
            SET @Item = SUBSTRING(@Item, @Pos + 1, LEN(@Item) - @Pos);
            IF @Part = N'' OR CHARINDEX(N'''', @Part) > 0 OR CHARINDEX(N';', @Part) > 0
                OR CHARINDEX(N'(', @Part) > 0 OR CHARINDEX(N')', @Part) > 0
                OR CHARINDEX(N'--', @Part) > 0 OR CHARINDEX(N'/*', @Part) > 0
            BEGIN
                RAISERROR(N'GetRecordByPage: invalid @SelectField.', 16, 1);
                RETURN;
            END
            SET @DotPos = CHARINDEX(N'.', @Part);
            IF @DotPos > 0
            BEGIN
                SET @Seg1 = LTRIM(RTRIM(LEFT(@Part, @DotPos - 1)));
                SET @Seg2 = LTRIM(RTRIM(SUBSTRING(@Part, @DotPos + 1, LEN(@Part))));
                IF CHARINDEX(N'.', @Seg2) > 0
                BEGIN
                    RAISERROR(N'GetRecordByPage: invalid @SelectField.', 16, 1);
                    RETURN;
                END
                IF LEFT(@Seg1, 1) = N'[' AND RIGHT(@Seg1, 1) = N']'
                    SET @Seg1 = REPLACE(SUBSTRING(@Seg1, 2, LEN(@Seg1) - 2), N']]', N']');
                IF LEFT(@Seg2, 1) = N'[' AND RIGHT(@Seg2, 1) = N']'
                    SET @Seg2 = REPLACE(SUBSTRING(@Seg2, 2, LEN(@Seg2) - 2), N']]', N']');
                IF QUOTENAME(@Seg1) IS NULL OR QUOTENAME(@Seg2) IS NULL
                BEGIN
                    RAISERROR(N'GetRecordByPage: identifier too long in @SelectField.', 16, 1);
                    RETURN;
                END
                SET @Part = QUOTENAME(@Seg1) + N'.' + QUOTENAME(@Seg2);
            END
            ELSE
            BEGIN
                IF LEFT(@Part, 1) = N'[' AND RIGHT(@Part, 1) = N']'
                    SET @Part = REPLACE(SUBSTRING(@Part, 2, LEN(@Part) - 2), N']]', N']');
                IF QUOTENAME(@Part) IS NULL
                BEGIN
                    RAISERROR(N'GetRecordByPage: identifier too long in @SelectField.', 16, 1);
                    RETURN;
                END
                SET @Part = QUOTENAME(@Part);
            END
            SET @SafeSelect = @SafeSelect + CASE WHEN @SafeSelect = N'' THEN N'' ELSE N', ' END + @Part;
        END
    END

    -- 3. 排序字段规范化：支持 'Col DESC, Col2 ASC' 及带中括号/表别名前缀写法，逐段 QUOTENAME
    SET @SortExpression = LTRIM(RTRIM(ISNULL(@SortExpression, N'Id')));
    IF @SortExpression = N''
        SET @SortExpression = N'Id';
    SET @SafeOrderBy = N'';
    SET @Item = @SortExpression + N',';
    WHILE CHARINDEX(N',', @Item) > 0
    BEGIN
        SET @Pos = CHARINDEX(N',', @Item);
        SET @Part = LTRIM(RTRIM(SUBSTRING(@Item, 1, @Pos - 1)));
        SET @Item = SUBSTRING(@Item, @Pos + 1, LEN(@Item) - @Pos);
        SET @Dir = @SortDirection;
        IF UPPER(RIGHT(@Part, 5)) = N' DESC'
        BEGIN
            SET @Part = LTRIM(RTRIM(LEFT(@Part, LEN(@Part) - 5)));
            SET @Dir = N'DESC';
        END
        ELSE IF UPPER(RIGHT(@Part, 4)) = N' ASC'
        BEGIN
            SET @Part = LTRIM(RTRIM(LEFT(@Part, LEN(@Part) - 4)));
            SET @Dir = N'ASC';
        END
        IF @Part = N'' OR CHARINDEX(N'''', @Part) > 0 OR CHARINDEX(N';', @Part) > 0
            OR CHARINDEX(N'(', @Part) > 0 OR CHARINDEX(N')', @Part) > 0
            OR CHARINDEX(N'--', @Part) > 0 OR CHARINDEX(N'/*', @Part) > 0
        BEGIN
            RAISERROR(N'GetRecordByPage: invalid @SortExpression.', 16, 1);
            RETURN;
        END
        SET @DotPos = CHARINDEX(N'.', @Part);
        IF @DotPos > 0
        BEGIN
            SET @Seg1 = LTRIM(RTRIM(LEFT(@Part, @DotPos - 1)));
            SET @Seg2 = LTRIM(RTRIM(SUBSTRING(@Part, @DotPos + 1, LEN(@Part))));
            IF CHARINDEX(N'.', @Seg2) > 0
            BEGIN
                RAISERROR(N'GetRecordByPage: invalid @SortExpression.', 16, 1);
                RETURN;
            END
            IF LEFT(@Seg1, 1) = N'[' AND RIGHT(@Seg1, 1) = N']'
                SET @Seg1 = REPLACE(SUBSTRING(@Seg1, 2, LEN(@Seg1) - 2), N']]', N']');
            IF LEFT(@Seg2, 1) = N'[' AND RIGHT(@Seg2, 1) = N']'
                SET @Seg2 = REPLACE(SUBSTRING(@Seg2, 2, LEN(@Seg2) - 2), N']]', N']');
            IF QUOTENAME(@Seg1) IS NULL OR QUOTENAME(@Seg2) IS NULL
            BEGIN
                RAISERROR(N'GetRecordByPage: identifier too long in @SortExpression.', 16, 1);
                RETURN;
            END
            SET @Part = QUOTENAME(@Seg1) + N'.' + QUOTENAME(@Seg2);
        END
        ELSE
        BEGIN
            IF LEFT(@Part, 1) = N'[' AND RIGHT(@Part, 1) = N']'
                SET @Part = REPLACE(SUBSTRING(@Part, 2, LEN(@Part) - 2), N']]', N']');
            IF QUOTENAME(@Part) IS NULL
            BEGIN
                RAISERROR(N'GetRecordByPage: identifier too long in @SortExpression.', 16, 1);
                RETURN;
            END
            SET @Part = QUOTENAME(@Part);
        END
        SET @SafeOrderBy = @SafeOrderBy + CASE WHEN @SafeOrderBy = N'' THEN N'' ELSE N', ' END + @Part + N' ' + @Dir;
    END

    -- 4. 条件文本安全过滤与总数查询
    SET @WhereConditional = LTRIM(RTRIM(ISNULL(@WhereConditional, N'')));
    IF CHARINDEX(N';', @WhereConditional) > 0 OR CHARINDEX(N'--', @WhereConditional) > 0
        OR CHARINDEX(N'/*', @WhereConditional) > 0 OR CHARINDEX(N'*/', @WhereConditional) > 0
    BEGIN
        RAISERROR(N'GetRecordByPage: invalid @WhereConditional.', 16, 1);
        RETURN;
    END
    IF @WhereConditional <> N''
        SET @WhereClause = N' WHERE ' + @WhereConditional;

    SET @CountSql = N'SELECT @RecordCount = COUNT(*) FROM ' + @SafeTable + @WhereClause;
    BEGIN TRY
        EXEC sp_executesql @CountSql, N'@RecordCount INT OUTPUT', @RecordCount = @RecordCount OUTPUT;
    END TRY
    BEGIN CATCH
        DECLARE @ErrMsg NVARCHAR(4000) = ERROR_MESSAGE();
        RAISERROR(N'GetRecordByPage count failed: %s', 16, 1, @ErrMsg);
        RETURN;
    END CATCH

    -- 5. 向上取整总页数（避免整除时多出一个空页），页码越界钳制到最后一页
    SET @PageCount = @RecordCount / @PageSize
        + CASE WHEN @RecordCount % @PageSize > 0 THEN 1 ELSE 0 END;
    IF @PageCount > 0 AND @PageNo > @PageCount
        SET @PageNo = @PageCount;
    SET @Offset = (@PageNo - 1) * @PageSize;
    SET @BeginRow = @Offset + 1;
    SET @EndRow = @PageNo * @PageSize;

    -- 6. ROW_NUMBER() 分页（SQL Server 2005 起支持，2008/2008 R2 原生可用）
    IF @SafeSelect = N'*'
    BEGIN
        -- '*' 时从系统目录按 ordinal 顺序展开真实列名，避免派生表的行号辅助列泄露到结果集
        DECLARE @LastColId INT = 0;
        DECLARE @OneCol NVARCHAR(128);
        SET @StarCols = N'';
        WHILE 1 = 1
        BEGIN
            SET @OneCol = NULL;
            SELECT TOP 1 @OneCol = QUOTENAME(name), @LastColId = column_id
            FROM sys.columns
            WHERE object_id = OBJECT_ID(@SafeTable) AND column_id > @LastColId
            ORDER BY column_id;
            IF @OneCol IS NULL BREAK;
            SET @StarCols = @StarCols + CASE WHEN @StarCols = N'' THEN N'' ELSE N', ' END + @OneCol;
        END
        IF @StarCols = N''
            SET @StarCols = N'*';
    END
    ELSE
    BEGIN
        SET @StarCols = @SafeSelect;
    END

    -- 确保行号别名绝不与表内真实列重名
    WHILE EXISTS (SELECT 1 FROM sys.columns WHERE object_id = OBJECT_ID(@SafeTable) AND name = @RowNumCol)
        SET @RowNumCol = @RowNumCol + N'_';

    SET @PageSql = N'SELECT ' + @StarCols + N' FROM ('
        + N'SELECT ' + @SafeSelect + N', ROW_NUMBER() OVER (ORDER BY ' + @SafeOrderBy + N') AS '
        + QUOTENAME(@RowNumCol) + N' FROM ' + @SafeTable + @WhereClause
        + N') AS [_GrbpPage] WHERE ' + QUOTENAME(@RowNumCol)
        + N' BETWEEN @BeginRow AND @EndRow';

    SET @PageParams = N'@BeginRow INT, @EndRow INT';
    EXEC sp_executesql @PageSql, @PageParams, @BeginRow = @BeginRow, @EndRow = @EndRow;
END
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'Name'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'序列号前缀' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'Prefix'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'序列号分隔符' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'Delimiter'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'升序序列' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'Sequence'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'倒序序列' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'Reduction'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'步长' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'Step'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否显示' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'IsVisible'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'序列' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'应用编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'ApplicationCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'应用' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'ApplicationName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'应用分组' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'ApplicationGroup'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'应用类型' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'ApplicationType'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'应用网址' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'ApplicationUrl'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'应用服务器' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'ApplicationServer'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'数据库服务器' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'DatabaseServer'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Redis服务器' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'RedisServer'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Api服务器' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'ApiServer'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'地点' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'Location'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'负责人' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'Owner'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'状态' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'Status'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'源码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'SourceCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'第三方依赖' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'Dependency'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'启用日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'ActivationDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'到期日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'ExpirationDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'管理员账户' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'AdministratorAccount'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'测试账号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'TestAccount'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'应用资产' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ApplicationAsset'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'工作日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'WorkingDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'公司' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'RequestCompany'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'部门' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'RequestDepartment'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'报修人' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'RequestUser'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'地点' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'RequestLocation'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'类别' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'Category'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'资产编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'AssetCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'需求/问题' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'Requirement'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'解决方案' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'Solution'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'备注' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'Remark'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'工单号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'WorkOrderNumber'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'当前负责人用户编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'CurrentOwnerUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'当前负责人' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'CurrentOwner'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否关闭' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'IsClosed'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'关闭时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'CloseTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'关闭人用户编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'CloseUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'关闭人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'CloseUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'关闭人' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'CloseBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'每日工作日志' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLog'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLogChangeLog', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'每日工作日志编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLogChangeLog', @level2type=N'COLUMN',@level2name=N'DailyWorkLogId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'操作' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLogChangeLog', @level2type=N'COLUMN',@level2name=N'Action'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLogChangeLog', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLogChangeLog', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLogChangeLog', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLogChangeLog', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLogChangeLog', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLogChangeLog', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLogChangeLog', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLogChangeLog', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLogChangeLog', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLogChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLogChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLogChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLogChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLogChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'每日工作日志更改日志' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DailyWorkLogChangeLog'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'数据库编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'DatabaseCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'数据库名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'DatabaseName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'数据库服务器' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'DatabaseServer'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'数据库分组' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'DatabaseGroup'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'数据库类型' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'DatabaseType'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'数据库版本' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'DatabaseVersion'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'数据库大小' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'DatabaseSize'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'备份策略' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'BackupStrategy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否正式库' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'IsProduction'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'负责人' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'Owner'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'状态' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'Status'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'启用日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'ActivationDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'到期日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'ExpirationDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'管理员账户' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'AdministratorAccount'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'数据库资产' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DatabaseAsset'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'域名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'DomainName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'域名分组' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'DomainGroup'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'注册主体' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'Registrant'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'注册商' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'Registrar'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'注册商网址' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'RegistrarUrl'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'DNS服务提供商' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'DNSServiceProvider'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'注册日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'RegistrationDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'到期日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'ExpirationDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'联系人邮箱' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'ContactEmail'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'管理员账户' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'AdministratorAccount'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'域名资产' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_DomainAsset'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'上级项目编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'ParentId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'项目名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'ProjectName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'项目描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'ProjectDescription'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'项目目标' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'ProjectPurpose'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'计划开始日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'PlannedStartDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'计划结束日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'PlannedEndDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'当前负责人用户编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'CurrentOwnerUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'当前负责人' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'CurrentOwner'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'当前状态' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'CurrentStatus'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'实际开始日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'ActualStartDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'实际结束日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'ActualEndDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'项目备注' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'ProjectRemark'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'GTD项目' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProject'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProjectChangeLog', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'项目编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProjectChangeLog', @level2type=N'COLUMN',@level2name=N'ProjectId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'操作' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProjectChangeLog', @level2type=N'COLUMN',@level2name=N'Action'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProjectChangeLog', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProjectChangeLog', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProjectChangeLog', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProjectChangeLog', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProjectChangeLog', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProjectChangeLog', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProjectChangeLog', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProjectChangeLog', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProjectChangeLog', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProjectChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProjectChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProjectChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProjectChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProjectChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'项目更改日志' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdProjectChangeLog'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'项目编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'ProjectId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'上级任务编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'ParentId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'任务名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'TaskName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'任务描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'TaskDescription'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'计划开始时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'PlannedStartTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'计划完成时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'PlannedEndTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'重复周期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'Recurrence'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'类别' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'Category'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'优先级' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'Priority'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'重要性' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'Importance'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'紧急程度' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'Urgency'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'投入' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'Input'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'产出' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'Output'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'当前负责人用户编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'CurrentOwnerUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'当前负责人' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'CurrentOwner'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'进度' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'Progress'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'实际开始时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'ActualStartTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'实际完成时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'ActualEndTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'任务备注' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'TaskRemark'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否关闭' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'IsClosed'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'关闭时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'CloseTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'关闭人用户编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'CloseUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'关闭人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'CloseUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'关闭人' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'CloseBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'GTD任务' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTask'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTaskChangeLog', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'任务编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTaskChangeLog', @level2type=N'COLUMN',@level2name=N'TaskId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'操作' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTaskChangeLog', @level2type=N'COLUMN',@level2name=N'Action'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTaskChangeLog', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTaskChangeLog', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTaskChangeLog', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTaskChangeLog', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTaskChangeLog', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTaskChangeLog', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTaskChangeLog', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTaskChangeLog', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTaskChangeLog', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTaskChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTaskChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTaskChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTaskChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTaskChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'任务更改日志' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_GtdTaskChangeLog'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'资产编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'AssetCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'资产名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'AssetName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'使用公司' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'CurrentCompany'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'使用部门' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'CurrentDepartment'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'存放地点' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'CurrentLocation'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'负责人' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'CurrentOwner'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'当前使用人账号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'CurrentUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'当前使用人' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'CurrentUser'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'类别编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'TypeId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'类别' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'TypeName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'品牌' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'Brand'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'型号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'Model'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'内部编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'InternalCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'固定资产编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'FixAssetCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'采购日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'PurchaseDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'采购价格' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'PurchasePrice'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'初次使用者' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'FirstUser'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'服务编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'ServiceTag'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'快速服务代码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'ExpressServiceTag'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'操作系统' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'OS'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CPU' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'CPU'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'硬盘' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'HardDisk'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'内存' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'Memory'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'显示器' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'Monitor'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'配置' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'Configuration'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'当前状态' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'CurrentStatus'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'供应商编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'SupplierCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'供应商名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'SupplierName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'备注' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'Remark'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否报废' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'IsScraped'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'报废日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'ScrapedDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'硬件资产' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAsset'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetChangeLog', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'资产编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetChangeLog', @level2type=N'COLUMN',@level2name=N'AssetId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'资产编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetChangeLog', @level2type=N'COLUMN',@level2name=N'AssetCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'资产名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetChangeLog', @level2type=N'COLUMN',@level2name=N'AssetName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'操作' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetChangeLog', @level2type=N'COLUMN',@level2name=N'Action'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetChangeLog', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetChangeLog', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetChangeLog', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetChangeLog', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetChangeLog', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetChangeLog', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetChangeLog', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetChangeLog', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetChangeLog', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'硬件资产更改日志' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetChangeLog'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetMaintenance', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'资产编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetMaintenance', @level2type=N'COLUMN',@level2name=N'AssetId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'资产编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetMaintenance', @level2type=N'COLUMN',@level2name=N'AssetCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'资产名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetMaintenance', @level2type=N'COLUMN',@level2name=N'AssetName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'开始时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetMaintenance', @level2type=N'COLUMN',@level2name=N'StartTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'结束时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetMaintenance', @level2type=N'COLUMN',@level2name=N'EndTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'成本' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetMaintenance', @level2type=N'COLUMN',@level2name=N'Cost'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetMaintenance', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetMaintenance', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetMaintenance', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetMaintenance', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetMaintenance', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetMaintenance', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetMaintenance', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetMaintenance', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetMaintenance', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetMaintenance', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetMaintenance', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetMaintenance', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetMaintenance', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetMaintenance', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'硬件资产维护日志' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetMaintenance'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetType', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetType', @level2type=N'COLUMN',@level2name=N'Name'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'前缀' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetType', @level2type=N'COLUMN',@level2name=N'Prefix'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetType', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetType', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetType', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetType', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetType', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetType', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetType', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetType', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetType', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetType', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetType', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetType', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetType', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetType', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'硬件资产类别' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_HardwareAssetType'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主题' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'Subject'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'类型编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'CategoryId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'报告人' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'ReportBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'报告日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'ReportTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'故障开始时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'StartTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'故障排除时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'EndTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'负责人' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'Owner'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'解决方案' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'Solution'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'附件' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'Attachment'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'IT故障' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_Issue'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_IssueCategory', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_IssueCategory', @level2type=N'COLUMN',@level2name=N'Name'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_IssueCategory', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_IssueCategory', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_IssueCategory', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_IssueCategory', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_IssueCategory', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_IssueCategory', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_IssueCategory', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_IssueCategory', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_IssueCategory', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_IssueCategory', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_IssueCategory', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_IssueCategory', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_IssueCategory', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_IssueCategory', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'IT故障类型' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_IssueCategory'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'服务器编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'ServerCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'服务器名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'ServerName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'服务器IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'ServerIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'服务器分组' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'ServerGroup'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'服务器类型' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'ServerType'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'地点' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'Location'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'OS' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'OS'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CPU' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'CPU'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'硬盘' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'HardDisk'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'内存' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'Memory'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'配置' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'Configuration'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'应用' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'Application'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'负责人' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'Owner'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'状态' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'Status'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'启用日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'ActivationDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'到期日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'ExpirationDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'管理员账户' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'AdministratorAccount'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'服务器资产' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'ITAMS_ServerAsset'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'表编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'TableId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'表名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'TableName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'字段/列名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'ColumnName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'字段/列描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'ColumnDescription'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'属性名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'PropertyName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'属性描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'PropertyDescription'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'标签文本' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'LabelName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'标签中文文本' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'LabelChineseName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'数据域类型' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'DomainType'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'数据类型' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'DataType'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'IsPrimaryKey'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'自增' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'IsIdentity'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'允许为空' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'AllowNull'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'长度' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'Length'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'精度' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'Precision'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'刻度' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'Scale'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'默认值' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'DefaultValue'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'前端输入类型' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'InputType'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'索引' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'IsIndexed'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'索引类型' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'IndexType'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'备注' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'元数据字段' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataColumn'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataProject', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户公司编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataProject', @level2type=N'COLUMN',@level2name=N'UserCompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'项目名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataProject', @level2type=N'COLUMN',@level2name=N'ProjectName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'项目描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataProject', @level2type=N'COLUMN',@level2name=N'ProjectDescription'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'备注' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataProject', @level2type=N'COLUMN',@level2name=N'Remark'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataProject', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataProject', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataProject', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataProject', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataProject', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataProject', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataProject', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataProject', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataProject', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataProject', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataProject', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataProject', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataProject', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'元数据项目' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataProject'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataTable', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'项目编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataTable', @level2type=N'COLUMN',@level2name=N'ProjectId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'分组名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataTable', @level2type=N'COLUMN',@level2name=N'GroupName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'表名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataTable', @level2type=N'COLUMN',@level2name=N'TableName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'表描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataTable', @level2type=N'COLUMN',@level2name=N'TableDescription'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'表中文描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataTable', @level2type=N'COLUMN',@level2name=N'TableChineseDescription'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'备注' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataTable', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataTable', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataTable', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataTable', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataTable', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataTable', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataTable', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataTable', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataTable', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataTable', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataTable', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataTable', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataTable', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataTable', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'元数据表' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WangCaiMa_MetadataTable'
GO
USE [master]
GO
ALTER DATABASE [Business_WangCai] SET  READ_WRITE 
GO
