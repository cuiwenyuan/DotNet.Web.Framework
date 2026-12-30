USE [master]
GO
/****** Object:  Database [UserCenter5_WangCai]    Script Date: 2026-12-29 13:12:52 ******/
CREATE DATABASE [UserCenter5_WangCai] ON  PRIMARY 
( NAME = N'UserCenter5', FILENAME = N'D:\Dbs\UserCenter5_WangCai.mdf' , SIZE = 30272KB , MAXSIZE = UNLIMITED, FILEGROWTH = 1024KB )
 LOG ON 
( NAME = N'UserCenter5_log', FILENAME = N'D:\Dbs\UserCenter5_WangCai_log.ldf' , SIZE = 18240KB , MAXSIZE = 2048GB , FILEGROWTH = 10%)
GO
ALTER DATABASE [UserCenter5_WangCai] SET COMPATIBILITY_LEVEL = 100
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [UserCenter5_WangCai].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [UserCenter5_WangCai] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [UserCenter5_WangCai] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [UserCenter5_WangCai] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [UserCenter5_WangCai] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [UserCenter5_WangCai] SET ARITHABORT OFF 
GO
ALTER DATABASE [UserCenter5_WangCai] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [UserCenter5_WangCai] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [UserCenter5_WangCai] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [UserCenter5_WangCai] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [UserCenter5_WangCai] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [UserCenter5_WangCai] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [UserCenter5_WangCai] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [UserCenter5_WangCai] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [UserCenter5_WangCai] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [UserCenter5_WangCai] SET  DISABLE_BROKER 
GO
ALTER DATABASE [UserCenter5_WangCai] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [UserCenter5_WangCai] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [UserCenter5_WangCai] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [UserCenter5_WangCai] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [UserCenter5_WangCai] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [UserCenter5_WangCai] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [UserCenter5_WangCai] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [UserCenter5_WangCai] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [UserCenter5_WangCai] SET  MULTI_USER 
GO
ALTER DATABASE [UserCenter5_WangCai] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [UserCenter5_WangCai] SET DB_CHAINING OFF 
GO
EXEC sys.sp_db_vardecimal_storage_format N'UserCenter5_WangCai', N'ON'
GO
USE [UserCenter5_WangCai]
GO
/****** Object:  Table [dbo].[BaseCalendar]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseCalendar](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[UserCompanyId] [bigint] NOT NULL,
	[UserSubCompanyId] [bigint] NOT NULL,
	[FiscalYear] [smallint] NULL,
	[FiscalMonth] [tinyint] NULL,
	[FiscalDay] [tinyint] NULL,
	[TransactionDate] [date] NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseCalendar] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseChangeLog]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseChangeLog](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[SystemCode] [nvarchar](50) NOT NULL,
	[TableName] [nvarchar](50) NULL,
	[TableDescription] [nvarchar](200) NULL,
	[ColumnName] [nvarchar](50) NULL,
	[ColumnDescription] [nvarchar](200) NULL,
	[RecordKey] [nvarchar](50) NULL,
	[OldKey] [nvarchar](50) NULL,
	[OldValue] [nvarchar](200) NULL,
	[NewKey] [nvarchar](50) NULL,
	[NewValue] [nvarchar](200) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseChangeLog] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseDictionary]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseDictionary](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[TenantId] [bigint] NOT NULL,
	[Code] [nvarchar](50) NOT NULL,
	[Name] [nvarchar](100) NOT NULL,
	[IsTree] [tinyint] NOT NULL,
	[AllowEdit] [tinyint] NOT NULL,
	[AllowDelete] [tinyint] NOT NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseDictionary] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseDictionaryItem]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseDictionaryItem](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[DictionaryId] [bigint] NOT NULL,
	[ParentId] [bigint] NOT NULL,
	[ItemKey] [nvarchar](50) NOT NULL,
	[ItemName] [nvarchar](200) NULL,
	[ItemValue] [nvarchar](200) NOT NULL,
	[Language] [nvarchar](50) NOT NULL,
	[AllowEdit] [tinyint] NOT NULL,
	[AllowDelete] [tinyint] NOT NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseDictionaryItem] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseException]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseException](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[SystemCode] [nvarchar](50) NULL,
	[EventId] [bigint] NULL,
	[Category] [nvarchar](100) NULL,
	[Priority] [int] NULL,
	[Severity] [nvarchar](50) NULL,
	[Title] [nvarchar](256) NULL,
	[Timestamp] [datetime] NULL,
	[MachineName] [nvarchar](50) NULL,
	[IpAddress] [nvarchar](50) NULL,
	[AppDomainName] [nvarchar](max) NULL,
	[ProcessId] [nvarchar](256) NULL,
	[ProcessName] [nvarchar](max) NULL,
	[ThreadName] [nvarchar](max) NULL,
	[Win32ThreadId] [nvarchar](128) NULL,
	[Message] [nvarchar](max) NULL,
	[FormattedMessage] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseException] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseLog]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseLog](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[CompanyId] [bigint] NOT NULL,
	[UserId] [bigint] NOT NULL,
	[UserName] [nvarchar](50) NULL,
	[RealName] [nvarchar](50) NULL,
	[Service] [nvarchar](50) NULL,
	[TaskId] [nvarchar](50) NULL,
	[Parameters] [nvarchar](max) NULL,
	[ClientIp] [nvarchar](50) NULL,
	[ServerIp] [nvarchar](50) NULL,
	[UrlReferrer] [nvarchar](max) NULL,
	[WebUrl] [nvarchar](max) NULL,
	[ElapsedTicks] [decimal](18, 6) NULL,
	[StartTime] [datetime] NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseLog] PRIMARY KEY CLUSTERED 
(
	[Id] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseLogonLog]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseLogonLog](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[SystemCode] [nvarchar](50) NULL,
	[SourceType] [nvarchar](50) NULL,
	[UserId] [bigint] NOT NULL,
	[UserName] [nvarchar](50) NULL,
	[NickName] [nvarchar](50) NULL,
	[RealName] [nvarchar](50) NULL,
	[CompanyId] [bigint] NOT NULL,
	[CompanyName] [nvarchar](50) NULL,
	[CompanyCode] [nvarchar](50) NULL,
	[Province] [nvarchar](50) NULL,
	[City] [nvarchar](50) NULL,
	[Service] [nvarchar](50) NULL,
	[ElapsedTicks] [int] NOT NULL,
	[TargetApplication] [nvarchar](50) NULL,
	[TargetIp] [nvarchar](50) NULL,
	[Result] [tinyint] NOT NULL,
	[OperationType] [tinyint] NOT NULL,
	[LogonStatus] [nvarchar](50) NULL,
	[LogLevel] [tinyint] NOT NULL,
	[IpAddress] [nvarchar](50) NULL,
	[IpAddressName] [nvarchar](200) NULL,
	[MacAddress] [nvarchar](50) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseLogonLog] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseMessageFailed]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseMessageFailed](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[UserCompanyId] [bigint] NOT NULL,
	[UserSubCompanyId] [bigint] NOT NULL,
	[Source] [nvarchar](50) NULL,
	[MessageType] [nvarchar](50) NULL,
	[Recipient] [nvarchar](1024) NULL,
	[Subject] [nvarchar](255) NULL,
	[Body] [nvarchar](max) NULL,
	[FailCount] [int] NULL,
	[Error] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseMessageFailed] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseMessageQueue]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseMessageQueue](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[UserCompanyId] [bigint] NOT NULL,
	[UserSubCompanyId] [bigint] NOT NULL,
	[Source] [nvarchar](50) NULL,
	[MessageType] [nvarchar](50) NULL,
	[Recipient] [nvarchar](1024) NULL,
	[Subject] [nvarchar](255) NULL,
	[Body] [nvarchar](max) NULL,
	[FailCount] [int] NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseMessageQueue] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseMessageSucceed]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseMessageSucceed](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[UserCompanyId] [bigint] NOT NULL,
	[UserSubCompanyId] [bigint] NOT NULL,
	[Source] [nvarchar](50) NULL,
	[MessageType] [nvarchar](50) NULL,
	[Recipient] [nvarchar](1024) NULL,
	[Subject] [nvarchar](255) NULL,
	[Body] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseMessageSucceed] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseModule]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseModule](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[SystemCode] [nvarchar](50) NOT NULL,
	[ParentId] [bigint] NOT NULL,
	[Code] [nvarchar](100) NULL,
	[Name] [nvarchar](100) NULL,
	[CategoryCode] [nvarchar](50) NULL,
	[ImageUrl] [nvarchar](200) NULL,
	[ImageIndex] [nvarchar](50) NULL,
	[SelectedImageIndex] [nvarchar](50) NULL,
	[NavigateUrl] [nvarchar](200) NULL,
	[Target] [nvarchar](100) NULL,
	[FormName] [nvarchar](100) NULL,
	[AssemblyName] [nvarchar](100) NULL,
	[PermissionScopeTables] [nvarchar](max) NULL,
	[IsMenu] [tinyint] NOT NULL,
	[IsPublic] [tinyint] NOT NULL,
	[IsExpand] [tinyint] NOT NULL,
	[IsScope] [tinyint] NOT NULL,
	[IsVisible] [tinyint] NOT NULL,
	[AllowEdit] [tinyint] NOT NULL,
	[AllowDelete] [tinyint] NOT NULL,
	[LastCall] [datetime] NULL,
	[WebBrowser] [nvarchar](50) NULL,
	[AuthorizedDays] [int] NOT NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseModule] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseOperationLog]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseOperationLog](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[SystemCode] [nvarchar](50) NOT NULL,
	[TableName] [nvarchar](50) NOT NULL,
	[TableDescription] [nvarchar](200) NULL,
	[Operation] [nvarchar](50) NOT NULL,
	[RecordKey] [nvarchar](50) NOT NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseOperationLog] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseOrganization]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseOrganization](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[ParentId] [bigint] NOT NULL,
	[ParentName] [nvarchar](50) NULL,
	[Code] [nvarchar](50) NULL,
	[Name] [nvarchar](50) NOT NULL,
	[ShortName] [nvarchar](50) NULL,
	[StandardName] [nvarchar](50) NULL,
	[StandardCode] [nvarchar](50) NULL,
	[QuickQuery] [nvarchar](100) NULL,
	[SimpleSpelling] [nvarchar](50) NULL,
	[CategoryCode] [nvarchar](50) NULL,
	[OuterPhone] [nvarchar](100) NULL,
	[InnerPhone] [nvarchar](100) NULL,
	[Fax] [nvarchar](50) NULL,
	[PostalCode] [nvarchar](50) NULL,
	[Province] [nvarchar](50) NULL,
	[City] [nvarchar](50) NULL,
	[District] [nvarchar](50) NULL,
	[CompanyId] [bigint] NOT NULL,
	[CompanyCode] [nvarchar](50) NULL,
	[CompanyName] [nvarchar](50) NULL,
	[Area] [nvarchar](50) NULL,
	[CostCenter] [nvarchar](50) NULL,
	[FinancialCenter] [nvarchar](50) NULL,
	[Address] [nvarchar](50) NULL,
	[Web] [nvarchar](50) NULL,
	[Bank] [nvarchar](50) NULL,
	[BankAccount] [nvarchar](50) NULL,
	[Layer] [int] NULL,
	[Longitude] [nvarchar](16) NULL,
	[Latitude] [nvarchar](16) NULL,
	[ContainChildNodes] [tinyint] NOT NULL,
	[IsInnerOrganization] [tinyint] NOT NULL,
	[ProvinceId] [int] NULL,
	[CityId] [int] NULL,
	[DistrictId] [int] NULL,
	[StreetId] [int] NULL,
	[Street] [nvarchar](50) NULL,
	[CostCenterId] [nvarchar](50) NULL,
	[FinancialCenterId] [nvarchar](50) NULL,
	[Leader] [nvarchar](50) NULL,
	[LeaderMobile] [nvarchar](50) NULL,
	[Manager] [nvarchar](50) NULL,
	[ManagerMobile] [nvarchar](50) NULL,
	[EmergencyCall] [nvarchar](50) NULL,
	[BusinessPhone] [nvarchar](50) NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseOrganization] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseOrganizationScope]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseOrganizationScope](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[SystemCode] [nvarchar](50) NOT NULL,
	[ResourceCategory] [nvarchar](50) NULL,
	[ResourceId] [nvarchar](50) NULL,
	[PermissionId] [bigint] NULL,
	[AllData] [tinyint] NULL,
	[Province] [tinyint] NULL,
	[City] [tinyint] NULL,
	[District] [tinyint] NULL,
	[Street] [tinyint] NULL,
	[UserCompany] [tinyint] NULL,
	[UserSubCompany] [tinyint] NULL,
	[UserDepartment] [tinyint] NULL,
	[UserSubDepartment] [tinyint] NULL,
	[UserWorkgroup] [tinyint] NULL,
	[OnlyOwnData] [tinyint] NOT NULL,
	[NotAllowed] [tinyint] NULL,
	[ByDetails] [tinyint] NULL,
	[ContainChild] [tinyint] NOT NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseOrganizationScope] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseParameter]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseParameter](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[SystemCode] [nvarchar](50) NOT NULL,
	[CategoryCode] [nvarchar](100) NULL,
	[ParameterId] [nvarchar](100) NULL,
	[ParameterCode] [nvarchar](100) NULL,
	[ParameterContent] [nvarchar](max) NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseParameter] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BasePermission]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BasePermission](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[SystemCode] [nvarchar](50) NOT NULL,
	[ResourceCategory] [nvarchar](50) NULL,
	[ResourceId] [nvarchar](50) NULL,
	[PermissionId] [nvarchar](50) NULL,
	[CompanyId] [bigint] NOT NULL,
	[CompanyName] [nvarchar](50) NULL,
	[PermissionConstraint] [nvarchar](200) NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseResourcePermission] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BasePermissionScope]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BasePermissionScope](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[SystemCode] [nvarchar](50) NOT NULL,
	[ResourceCategory] [nvarchar](50) NULL,
	[ResourceId] [bigint] NOT NULL,
	[TargetCategory] [nvarchar](50) NULL,
	[TargetId] [bigint] NOT NULL,
	[PermissionId] [bigint] NOT NULL,
	[ContainChild] [tinyint] NOT NULL,
	[PermissionConstraint] [nvarchar](200) NULL,
	[StartTime] [datetime] NULL,
	[EndTime] [datetime] NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseResourcePermissionScope] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseRole]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseRole](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[SystemCode] [nvarchar](50) NOT NULL,
	[OrganizationId] [bigint] NOT NULL,
	[Code] [nvarchar](100) NULL,
	[Name] [nvarchar](200) NULL,
	[CategoryCode] [nvarchar](50) NULL,
	[AllowEdit] [tinyint] NOT NULL,
	[AllowDelete] [tinyint] NOT NULL,
	[IsVisible] [tinyint] NOT NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseRole] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseRoleOrganization]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseRoleOrganization](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[SystemCode] [nvarchar](50) NOT NULL,
	[RoleId] [bigint] NOT NULL,
	[OrganizationId] [bigint] NOT NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseRoleOrganization] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseSequence]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseSequence](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](100) NOT NULL,
	[Prefix] [nvarchar](50) NULL,
	[Delimiter] [nvarchar](50) NULL,
	[Sequence] [bigint] NOT NULL,
	[Reduction] [bigint] NOT NULL,
	[Step] [int] NOT NULL,
	[IsVisible] [tinyint] NOT NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseSequence] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseStaff]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseStaff](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[UserId] [bigint] NOT NULL,
	[UserName] [nvarchar](50) NULL,
	[EmployeeNumber] [nvarchar](50) NULL,
	[RealName] [nvarchar](50) NULL,
	[ChineseName] [nvarchar](50) NULL,
	[EnglishName] [nvarchar](50) NULL,
	[QuickQuery] [nvarchar](100) NULL,
	[CompanyId] [bigint] NOT NULL,
	[CompanyName] [nvarchar](50) NULL,
	[SubCompanyId] [bigint] NOT NULL,
	[SubCompanyName] [nvarchar](50) NULL,
	[DepartmentId] [bigint] NOT NULL,
	[DepartmentName] [nvarchar](50) NULL,
	[WorkgroupId] [bigint] NOT NULL,
	[WorkgroupName] [nvarchar](50) NULL,
	[DutyId] [bigint] NOT NULL,
	[Gender] [nvarchar](50) NULL,
	[Birthday] [date] NULL,
	[Age] [smallint] NULL,
	[Height] [nvarchar](10) NULL,
	[Weight] [nvarchar](10) NULL,
	[IdentificationCode] [nvarchar](50) NULL,
	[IdCard] [nvarchar](50) NULL,
	[Nation] [nvarchar](50) NULL,
	[Education] [nvarchar](50) NULL,
	[School] [nvarchar](200) NULL,
	[GraduationDate] [date] NULL,
	[Major] [nvarchar](50) NULL,
	[Degree] [nvarchar](50) NULL,
	[TitleId] [nvarchar](50) NULL,
	[TitleDate] [nvarchar](50) NULL,
	[TitleLevel] [nvarchar](50) NULL,
	[WorkingDate] [date] NULL,
	[JoinInDate] [date] NULL,
	[OfficePostCode] [nvarchar](50) NULL,
	[OfficeAddress] [nvarchar](200) NULL,
	[OfficePhone] [nvarchar](50) NULL,
	[OfficeFax] [nvarchar](50) NULL,
	[HomePostCode] [nvarchar](50) NULL,
	[HomeAddress] [nvarchar](50) NULL,
	[HomePhone] [nvarchar](50) NULL,
	[HomeFax] [nvarchar](50) NULL,
	[PlateNumber1] [nvarchar](50) NULL,
	[PlateNumber2] [nvarchar](50) NULL,
	[PlateNumber3] [nvarchar](50) NULL,
	[RewardCard] [nvarchar](50) NULL,
	[MedicalCard] [nvarchar](50) NULL,
	[UnionMember] [nvarchar](50) NULL,
	[Email] [nvarchar](100) NULL,
	[Mobile] [nvarchar](50) NULL,
	[QQ] [nvarchar](50) NULL,
	[WeChat] [nvarchar](50) NULL,
	[ShortNumber] [nvarchar](50) NULL,
	[Telephone] [nvarchar](50) NULL,
	[Extension] [nvarchar](50) NULL,
	[EmergencyContact] [nvarchar](200) NULL,
	[EmergencyMobile] [nvarchar](50) NULL,
	[EmergencyTelephone] [nvarchar](50) NULL,
	[NativePlace] [nvarchar](100) NULL,
	[BankName] [nvarchar](50) NULL,
	[BankAccount] [nvarchar](50) NULL,
	[BankUserName] [nvarchar](50) NULL,
	[Province] [nvarchar](50) NULL,
	[City] [nvarchar](50) NULL,
	[District] [nvarchar](50) NULL,
	[CurrentProvince] [nvarchar](50) NULL,
	[CurrentCity] [nvarchar](50) NULL,
	[CurrentDistrict] [nvarchar](50) NULL,
	[Party] [nvarchar](50) NULL,
	[Nationality] [nvarchar](50) NULL,
	[WorkingProperty] [nvarchar](50) NULL,
	[Competency] [nvarchar](50) NULL,
	[Marriage] [nvarchar](50) NULL,
	[WeddingDate] [date] NULL,
	[DivorceDate] [date] NULL,
	[Child1Birthday] [date] NULL,
	[Child2Birthday] [date] NULL,
	[Child3Birthday] [date] NULL,
	[Child4Birthday] [date] NULL,
	[Child5Birthday] [date] NULL,
	[IsDimission] [tinyint] NOT NULL,
	[DimissionDate] [date] NULL,
	[DimissionCause] [nvarchar](50) NULL,
	[DimissionWhereabouts] [nvarchar](100) NULL,
	[Ext1] [nvarchar](max) NULL,
	[Ext2] [nvarchar](max) NULL,
	[Ext3] [nvarchar](max) NULL,
	[Ext4] [nvarchar](max) NULL,
	[Ext5] [nvarchar](max) NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseStaff] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseUploadLog]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseUploadLog](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[SystemCode] [nvarchar](50) NOT NULL,
	[UserCompanyId] [bigint] NOT NULL,
	[UserSubCompanyId] [bigint] NOT NULL,
	[FileName] [nvarchar](100) NULL,
	[FileExtension] [nvarchar](100) NULL,
	[FilePath] [nvarchar](200) NULL,
	[FileSize] [int] NULL,
	[Remark] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseUploadLog] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseUser]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseUser](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[UserFrom] [nvarchar](100) NULL,
	[UserName] [nvarchar](50) NOT NULL,
	[RealName] [nvarchar](50) NULL,
	[NickName] [nvarchar](50) NULL,
	[AvatarUrl] [nvarchar](512) NULL,
	[Code] [nvarchar](50) NULL,
	[EmployeeNumber] [nvarchar](50) NULL,
	[IdCard] [nvarchar](50) NULL,
	[QuickQuery] [nvarchar](100) NULL,
	[SimpleSpelling] [nvarchar](50) NULL,
	[CompanyId] [bigint] NOT NULL,
	[CompanyCode] [nvarchar](50) NULL,
	[CompanyName] [nvarchar](50) NULL,
	[SubCompanyId] [bigint] NOT NULL,
	[SubCompanyName] [nvarchar](50) NULL,
	[DepartmentId] [bigint] NOT NULL,
	[DepartmentName] [nvarchar](50) NULL,
	[SubDepartmentId] [bigint] NOT NULL,
	[SubDepartmentName] [nvarchar](50) NULL,
	[WorkgroupId] [bigint] NOT NULL,
	[WorkgroupName] [nvarchar](50) NULL,
	[WorkCategory] [nvarchar](50) NULL,
	[SecurityLevel] [int] NOT NULL,
	[Title] [nvarchar](50) NULL,
	[Duty] [nvarchar](50) NULL,
	[Lang] [nvarchar](50) NULL,
	[Gender] [nvarchar](50) NULL,
	[Birthday] [date] NULL,
	[Score] [int] NULL,
	[Fans] [int] NULL,
	[HomeAddress] [nvarchar](200) NULL,
	[Signature] [nvarchar](200) NULL,
	[Theme] [nvarchar](50) NULL,
	[IsStaff] [tinyint] NOT NULL,
	[IsVisible] [tinyint] NOT NULL,
	[Country] [nvarchar](50) NULL,
	[State] [nvarchar](50) NULL,
	[Province] [nvarchar](50) NULL,
	[City] [nvarchar](50) NULL,
	[District] [nvarchar](50) NULL,
	[AuditStatus] [nvarchar](50) NULL,
	[ManagerUserId] [bigint] NOT NULL,
	[IsAdministrator] [tinyint] NOT NULL,
	[IsCheckBalance] [tinyint] NOT NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseUser] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseUserContact]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseUserContact](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[UserId] [bigint] NOT NULL,
	[ShowEmail] [tinyint] NOT NULL,
	[Email] [nvarchar](100) NULL,
	[EmailValidated] [tinyint] NOT NULL,
	[ShowMobile] [tinyint] NULL,
	[Mobile] [nvarchar](50) NULL,
	[MobileValidated] [tinyint] NOT NULL,
	[MobileValidatedTime] [datetime] NULL,
	[ShortNumber] [nvarchar](50) NULL,
	[Telephone] [nvarchar](50) NULL,
	[Extension] [nvarchar](50) NULL,
	[QQ] [nvarchar](50) NULL,
	[WW] [nvarchar](50) NULL,
	[IM] [nvarchar](50) NULL,
	[WeChat] [nvarchar](50) NULL,
	[WeChatValidated] [tinyint] NOT NULL,
	[WeChatOpenId] [nvarchar](50) NULL,
	[CompanyId] [bigint] NOT NULL,
	[CompanyEmail] [nvarchar](50) NULL,
	[EmergencyContact] [nvarchar](50) NULL,
	[EmergencyMobile] [nvarchar](50) NULL,
	[EmergencyTelephone] [nvarchar](50) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseUserContact] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseUserLogon]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseUserLogon](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[UserId] [bigint] NOT NULL,
	[UserPassword] [nvarchar](100) NULL,
	[OpenId] [nvarchar](50) NOT NULL,
	[AllowStartTime] [datetime] NULL,
	[AllowEndTime] [datetime] NULL,
	[LockStartTime] [datetime] NULL,
	[LockEndTime] [datetime] NULL,
	[FirstVisitTime] [datetime] NULL,
	[PreviousVisitTime] [datetime] NULL,
	[LastVisitTime] [datetime] NULL,
	[ChangePasswordTime] [datetime] NULL,
	[LogonCount] [int] NOT NULL,
	[ConcurrentUser] [tinyint] NOT NULL,
	[ShowCount] [tinyint] NOT NULL,
	[PasswordErrorCount] [int] NOT NULL,
	[UserOnline] [tinyint] NOT NULL,
	[CheckIpAddress] [tinyint] NOT NULL,
	[VerificationCode] [nvarchar](50) NULL,
	[IpAddress] [nvarchar](50) NULL,
	[MacAddress] [nvarchar](50) NULL,
	[Question] [nvarchar](50) NULL,
	[AnswerQuestion] [nvarchar](200) NULL,
	[Salt] [nvarchar](50) NULL,
	[OpenIdTimeoutTime] [datetime] NULL,
	[SystemCode] [nvarchar](50) NULL,
	[IpAddressName] [nvarchar](50) NULL,
	[PasswordStrength] [tinyint] NULL,
	[ComputerName] [nvarchar](50) NULL,
	[NeedModifyPassword] [tinyint] NOT NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseUserLogon] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseUserOAuth]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseUserOAuth](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[SystemCode] [nvarchar](50) NULL,
	[UserId] [bigint] NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
	[AccessToken] [nvarchar](max) NOT NULL,
	[RefreshToken] [nvarchar](max) NULL,
	[OpenId] [nvarchar](200) NOT NULL,
	[UnionId] [nvarchar](200) NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseUserOAuth] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseUserOrganization]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseUserOrganization](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[UserId] [bigint] NOT NULL,
	[CompanyId] [bigint] NOT NULL,
	[SubCompanyId] [bigint] NOT NULL,
	[DepartmentId] [bigint] NOT NULL,
	[SubDepartmentId] [bigint] NOT NULL,
	[WorkgroupId] [bigint] NOT NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseUserOrganization] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaseUserRole]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaseUserRole](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[SystemCode] [nvarchar](50) NOT NULL,
	[UserId] [bigint] NOT NULL,
	[RoleId] [bigint] NOT NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BaseUserRole] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BusinessModule]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BusinessModule](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[SystemCode] [nvarchar](50) NOT NULL,
	[ParentId] [bigint] NOT NULL,
	[Code] [nvarchar](100) NULL,
	[Name] [nvarchar](100) NULL,
	[CategoryCode] [nvarchar](50) NULL,
	[ImageUrl] [nvarchar](200) NULL,
	[ImageIndex] [nvarchar](50) NULL,
	[SelectedImageIndex] [nvarchar](50) NULL,
	[NavigateUrl] [nvarchar](200) NULL,
	[Target] [nvarchar](100) NULL,
	[FormName] [nvarchar](100) NULL,
	[AssemblyName] [nvarchar](100) NULL,
	[PermissionScopeTables] [nvarchar](500) NULL,
	[IsMenu] [tinyint] NULL,
	[IsPublic] [tinyint] NOT NULL,
	[IsExpand] [tinyint] NOT NULL,
	[IsScope] [tinyint] NOT NULL,
	[IsVisible] [tinyint] NOT NULL,
	[AllowEdit] [tinyint] NOT NULL,
	[AllowDelete] [tinyint] NOT NULL,
	[LastCall] [datetime] NULL,
	[WebBrowser] [nvarchar](50) NULL,
	[AuthorizedDays] [int] NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BusinessModule] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BusinessOrganizationScope]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BusinessOrganizationScope](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[SystemCode] [nvarchar](50) NOT NULL,
	[ResourceCategory] [nvarchar](50) NULL,
	[ResourceId] [nvarchar](50) NULL,
	[PermissionId] [bigint] NULL,
	[AllData] [tinyint] NULL,
	[Province] [tinyint] NULL,
	[City] [tinyint] NULL,
	[District] [tinyint] NULL,
	[Street] [tinyint] NULL,
	[UserCompany] [tinyint] NULL,
	[UserSubCompany] [tinyint] NULL,
	[UserDepartment] [tinyint] NULL,
	[UserSubDepartment] [tinyint] NULL,
	[UserWorkgroup] [tinyint] NULL,
	[OnlyOwnData] [tinyint] NOT NULL,
	[NotAllowed] [tinyint] NULL,
	[ByDetails] [tinyint] NULL,
	[ContainChild] [tinyint] NOT NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BusinessOrganizationScope] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BusinessPermission]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BusinessPermission](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[SystemCode] [nvarchar](50) NOT NULL,
	[ResourceCategory] [nvarchar](50) NULL,
	[ResourceId] [nvarchar](50) NULL,
	[PermissionId] [nvarchar](50) NULL,
	[CompanyId] [bigint] NOT NULL,
	[CompanyName] [nvarchar](50) NULL,
	[PermissionConstraint] [nvarchar](200) NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BusinessResourcePermission] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BusinessPermissionScope]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BusinessPermissionScope](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[SystemCode] [nvarchar](50) NOT NULL,
	[ResourceCategory] [nvarchar](50) NULL,
	[ResourceId] [bigint] NOT NULL,
	[TargetCategory] [nvarchar](50) NULL,
	[TargetId] [bigint] NOT NULL,
	[PermissionId] [bigint] NOT NULL,
	[ContainChild] [tinyint] NOT NULL,
	[PermissionConstraint] [nvarchar](200) NULL,
	[StartTime] [datetime] NULL,
	[EndTime] [datetime] NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BusinessResourcePermissionScope] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BusinessRole]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BusinessRole](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[SystemCode] [nvarchar](50) NOT NULL,
	[OrganizationId] [bigint] NOT NULL,
	[Code] [nvarchar](100) NULL,
	[Name] [nvarchar](200) NULL,
	[CategoryCode] [nvarchar](50) NULL,
	[AllowEdit] [tinyint] NOT NULL,
	[AllowDelete] [tinyint] NOT NULL,
	[IsVisible] [tinyint] NOT NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BusinessRole] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BusinessUserRole]    Script Date: 2026-12-29 13:12:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BusinessUserRole](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[SystemCode] [nvarchar](50) NOT NULL,
	[UserId] [bigint] NOT NULL,
	[RoleId] [bigint] NOT NULL,
	[Description] [nvarchar](max) NULL,
	[SortCode] [bigint] NOT NULL,
	[Deleted] [tinyint] NOT NULL,
	[Enabled] [tinyint] NOT NULL,
	[CreateTime] [datetime] NOT NULL,
	[CreateUserId] [bigint] NOT NULL,
	[CreateUserName] [nvarchar](50) NULL,
	[CreateBy] [nvarchar](50) NULL,
	[CreateIp] [nvarchar](50) NULL,
	[UpdateTime] [datetime] NOT NULL,
	[UpdateUserId] [bigint] NOT NULL,
	[UpdateUserName] [nvarchar](50) NULL,
	[UpdateBy] [nvarchar](50) NULL,
	[UpdateIp] [nvarchar](50) NULL,
 CONSTRAINT [PK_BusinessUserRole] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[BaseDictionary] ON 

INSERT [dbo].[BaseDictionary] ([Id], [TenantId], [Code], [Name], [IsTree], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (1, 0, N'BaseOrganizationCategory', N'组织机构分类', 0, 0, 0, N'用于BaseOrganization表的相关字段', 10000000, 0, 1, CAST(N'2022-01-17T14:55:11.007' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-17T15:21:22.577' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionary] ([Id], [TenantId], [Code], [Name], [IsTree], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (2, 0, N'BaseModuleCategory', N'菜单菜单分类', 0, 0, 0, N'用于BaseModule表相关', 10000001, 0, 1, CAST(N'2022-01-17T15:05:16.273' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-17T15:21:18.580' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionary] ([Id], [TenantId], [Code], [Name], [IsTree], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (3, 0, N'BaseRoleCategory', N'角色分类', 0, 0, 0, N'用于BaseRole表相关', 10000002, 0, 1, CAST(N'2022-01-17T15:08:11.260' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-17T15:21:26.690' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionary] ([Id], [TenantId], [Code], [Name], [IsTree], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (4, 0, N'BaseActionCategory', N'操作分类', 0, 0, 0, N'用于BaseModule中的动作Action', 10000003, 0, 1, CAST(N'2022-01-17T15:12:31.060' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-17T15:21:30.343' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionary] ([Id], [TenantId], [Code], [Name], [IsTree], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (5, 0, N'BaseSystemCode', N'子系統', 0, 0, 0, N'内置的子系统清单，用于SystemCode相关', 10000004, 0, 1, CAST(N'2022-01-17T15:20:53.263' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-17T15:21:33.653' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
SET IDENTITY_INSERT [dbo].[BaseDictionary] OFF
GO
SET IDENTITY_INSERT [dbo].[BaseDictionaryItem] ON 

INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (1, 1, 0, N'Company', N'公司', N'Company', N'global', 0, 0, N'', 10, 0, 1, CAST(N'2022-01-17T14:58:20.377' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-17T14:58:20.377' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (2, 1, 0, N'SubCompany', N'子公司', N'SubCompany', N'global', 0, 0, N'', 20, 0, 1, CAST(N'2022-01-17T14:58:46.560' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-17T14:59:04.213' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (3, 1, 0, N'Department', N'部门', N'Department', N'global', 0, 0, N'', 30, 0, 1, CAST(N'2022-01-17T14:58:46.560' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-17T14:59:04.213' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (4, 1, 0, N'SubDepartment', N'子部门', N'SubDepartment', N'global', 0, 0, N'', 40, 0, 1, CAST(N'2022-01-17T14:58:46.560' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-17T14:59:04.213' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (5, 1, 0, N'Workgroup', N'工作组', N'Workgroup', N'global', 0, 0, N'', 50, 0, 1, CAST(N'2022-01-17T14:58:46.560' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-17T14:59:04.213' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (6, 2, 0, N'System', N'系统', N'System', N'global', 0, 0, N'', 10, 0, 1, CAST(N'2022-01-17T15:05:47.423' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-17T15:05:47.423' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (7, 2, 0, N'Application', N'应用', N'Application', N'global', 0, 0, N'', 20, 0, 1, CAST(N'2022-01-17T15:05:59.613' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-17T15:05:59.613' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (8, 3, 0, N'System', N'系统', N'System', N'global', 0, 0, N'', 10, 0, 1, CAST(N'2022-01-17T15:08:57.860' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-17T15:08:57.860' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (9, 3, 0, N'Application', N'应用', N'Application', N'global', 0, 0, N'', 20, 0, 1, CAST(N'2022-01-17T15:09:12.347' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-17T15:09:12.347' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (10, 5, 0, N'Base', N'基础平台', N'Base', N'global', 0, 0, N'', 10, 0, 1, CAST(N'2022-01-17T15:22:33.080' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-17T15:22:33.080' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (11, 5, 0, N'Business', N'业务', N'Business', N'global', 0, 0, N'', 20, 0, 1, CAST(N'2022-01-17T15:22:53.877' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-17T15:22:53.877' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (14, 4, 0, N'Add', N'添加', N'Add', N'global', 0, 0, NULL, 10, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (15, 4, 0, N'Edit', N'编辑', N'Edit', N'global', 0, 0, NULL, 20, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (16, 4, 0, N'Admin', N'管理', N'Admin', N'global', 0, 0, NULL, 30, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (17, 4, 0, N'List', N'列表', N'List', N'global', 0, 0, NULL, 31, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (18, 4, 0, N'Show', N'显示', N'Show', N'global', 0, 0, NULL, 40, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (19, 4, 0, N'Audit', N'审核', N'Audit', N'global', 0, 0, NULL, 380, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (20, 4, 0, N'UndoAudit', N'撤销审核', N'UndoAudit', N'global', 0, 0, NULL, 381, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (21, 4, 0, N'Delete', N'删除', N'Delete', N'global', 0, 0, NULL, 50, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (22, 4, 0, N'UndoDelete', N'撤销删除', N'UndoDelete', N'global', 0, 0, NULL, 51, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (23, 4, 0, N'Cancel', N'取消', N'Cancel', N'global', 0, 0, NULL, 60, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (24, 4, 0, N'UndoCancel', N'撤销取消', N'UndoCancel', N'global', 0, 0, NULL, 61, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (25, 4, 0, N'Lock', N'锁定', N'Lock', N'global', 0, 0, NULL, 220, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (26, 4, 0, N'Unlock', N'解锁', N'Unlock', N'global', 0, 0, NULL, 230, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (27, 4, 0, N'Search', N'查询', N'Search', N'global', 0, 0, NULL, 32, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (28, 4, 0, N'Upload', N'上传', N'Upload', N'global', 0, 0, NULL, 70, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (29, 4, 0, N'Download', N'下载', N'Download', N'global', 0, 0, NULL, 71, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (30, 4, 0, N'Export', N'导出', N'Export', N'global', 0, 0, NULL, 72, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (31, 4, 0, N'Import', N'导入', N'Import', N'global', 0, 0, NULL, 73, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (32, 4, 0, N'Print', N'打印', N'Print', N'global', 0, 0, NULL, 80, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (33, 4, 0, N'Approve', N'批准', N'Approve', N'global', 0, 0, NULL, 300, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (34, 4, 0, N'Reject', N'拒绝', N'Reject', N'global', 0, 0, NULL, 310, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (35, 4, 0, N'Send', N'发送', N'Send', N'global', 0, 0, NULL, 320, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (36, 4, 0, N'Recall', N'撤回', N'Recall', N'global', 0, 0, NULL, 330, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (37, 4, 0, N'Release', N'释放', N'Release', N'global', 0, 0, NULL, 340, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (38, 4, 0, N'Confirm', N'确认', N'Confirm', N'global', 0, 0, NULL, 350, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (39, 4, 0, N'Complete', N'完成', N'Complete', N'global', 0, 0, NULL, 360, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (40, 4, 0, N'Close', N'关闭', N'Close', N'global', 0, 0, NULL, 370, 0, 1, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:31:21.040' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (41, 4, 0, N'New', N'新建', N'New', N'global', 0, 0, NULL, 11, 0, 1, CAST(N'2022-01-17T15:32:36.130' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:32:36.130' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (43, 4, 0, N'Create', N'创建', N'Create', N'global', 0, 0, NULL, 12, 0, 1, CAST(N'2022-01-17T15:33:05.893' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:33:05.893' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (45, 4, 0, N'Display', N'展示', N'Display', N'global', 0, 0, NULL, 41, 0, 1, CAST(N'2022-01-17T15:35:44.987' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2022-01-17T15:35:44.987' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (46, 4, 0, N'Enable', N'启用', N'Enable', N'global', 0, 0, N'', 200, 0, 1, CAST(N'2022-01-17T15:37:43.543' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-17T15:37:43.543' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (47, 4, 0, N'Disable', N'禁用', N'Disable', N'global', 0, 0, N'', 210, 0, 1, CAST(N'2022-01-17T15:38:03.800' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-17T15:38:03.800' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (48, 4, 0, N'Adjust', N'调整', N'Adjust', N'global', 0, 0, N'', 400, 0, 1, CAST(N'2022-01-20T14:09:22.240' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-20T14:09:29.940' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (49, 4, 0, N'Transfer', N'转移', N'Transfer', N'global', 0, 0, N'', 410, 0, 1, CAST(N'2022-01-20T14:09:55.377' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-20T14:09:55.377' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (50, 4, 0, N'Assign', N'分配', N'Assign', N'global', 0, 0, N'', 420, 0, 1, CAST(N'2022-01-20T14:10:15.360' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-20T14:10:15.360' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (51, 4, 0, N'Read', N'读取', N'Read', N'global', 0, 0, N'', 40, 0, 1, CAST(N'2022-01-20T14:11:48.423' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-20T14:11:48.423' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (52, 4, 0, N'Write', N'写入', N'Write', N'global', 0, 0, N'', 10, 0, 1, CAST(N'2022-01-20T14:12:14.083' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-20T14:12:14.083' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (53, 4, 0, N'Share', N'分享', N'Share', N'global', 0, 0, N'', 430, 0, 1, CAST(N'2022-01-20T14:12:45.373' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-20T14:12:45.373' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (54, 4, 0, N'Forward', N'转发', N'Forward', N'global', 0, 0, N'', 440, 0, 1, CAST(N'2022-01-20T14:13:05.100' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-20T14:13:05.100' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (55, 4, 0, N'Send', N'发送', N'Send', N'global', 0, 0, N'', 450, 0, 1, CAST(N'2022-01-20T14:13:27.340' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-20T14:13:27.340' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (56, 4, 0, N'Activate', N'激活', N'Activate', N'global', 0, 0, N'', 460, 0, 1, CAST(N'2022-01-20T14:13:44.320' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-20T14:13:44.320' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (57, 4, 0, N'Install', N'安装', N'Install', N'global', 0, 0, N'', 470, 0, 1, CAST(N'2022-01-20T14:14:00.727' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-20T14:14:00.727' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (58, 4, 0, N'Uninstall', N'卸载', N'Uninstall', N'global', 0, 0, N'', 480, 0, 1, CAST(N'2022-01-20T14:14:19.490' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-20T14:14:19.490' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseDictionaryItem] ([Id], [DictionaryId], [ParentId], [ItemKey], [ItemName], [ItemValue], [Language], [AllowEdit], [AllowDelete], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (59, 4, 0, N'Copy', N'复制', N'Copy', N'global', 0, 0, N'', 490, 0, 1, CAST(N'2022-01-20T14:14:33.497' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-20T14:14:33.497' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
SET IDENTITY_INSERT [dbo].[BaseDictionaryItem] OFF
GO
SET IDENTITY_INSERT [dbo].[BaseModule] ON 

INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (1, N'Base', 0, N'DotNet.Base', N'综合业务管理系统', N'System', NULL, NULL, NULL, N'', N'', N'', N'', NULL, 1, 1, 1, 1, 1, 1, 0, NULL, NULL, 0, N'', 10006422, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (2, N'Base', 1, N'BaseDefault', N'权限管理', N'System', N'/skin/default/nav/permission.png', N'', N'', N'Modules/Base/Default.aspx', N'fraContent', N'', N'', NULL, 1, 0, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990000, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2018-07-17T11:14:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (3, N'Base', 2, N'BaseUser', N'用户管理', N'System', N'', N'', N'', N'', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990010, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-19T15:18:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (4, N'Base', 3, N'BaseUserAdmin', N'用户管理', N'System', N'', N'', N'', N'Modules/Base/BaseUser/BaseUserAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990011, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-19T15:18:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (5, N'Base', 3, N'BaseLogonLogAdmin', N'登录日志', N'System', N'', N'', N'', N'Modules/Base/BaseLogonLog/BaseLogonLogAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990012, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-22T11:04:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (6, N'Base', 3, N'BaseUserContactAdmin', N'用户联系信息', N'System', N'', N'', N'', N'Modules/Base/BaseUserContact/BaseUserContactAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990013, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (7, N'Base', 3, N'BaseUserLogonAdmin', N'用户登录信息', N'System', N'', NULL, NULL, N'Modules/Base/BaseUserLogon/BaseUserLogonAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 10006733, 0, 1, CAST(N'2017-02-08T15:51:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2017-02-08T15:51:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (8, N'Base', 2, N'BaseRole', N'角色管理', N'System', N'', N'', N'', N'', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990020, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-19T15:19:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (9, N'Base', 8, N'BaseRoleAdmin', N'角色管理', N'System', N'', N'', N'', N'Modules/Base/BaseRole/BaseRoleAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990021, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-19T15:19:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (10, N'Base', 2, N'BaseModule', N'菜单模块管理', N'System', N'', N'', N'', N'', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990030, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-19T15:20:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (11, N'Base', 10, N'BaseModuleAdmin', N'菜单模块管理', N'System', N'', N'', N'', N'Modules/Base/BaseModule/BaseModuleAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990031, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-19T15:19:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (12, N'Base', 2, N'BaseOrganization', N'组织机构管理', N'System', N'', N'', N'', N'', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990040, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-20T17:05:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (13, N'Base', 12, N'BaseOrganizationAdmin', N'组织机构管理', N'System', N'', N'', N'', N'Modules/Base/BaseOrganization/BaseOrganizationAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990041, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-20T17:05:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (14, N'Base', 2, N'BaseLog', N'日志管理', N'System', N'', N'', N'', N'', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990050, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-23T11:25:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (15, N'Base', 14, N'BaseExceptionAdmin', N'异常日志', N'System', N'', N'', N'', N'Modules/Base/BaseException/BaseExceptionAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990051, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-12-21T19:54:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (16, N'Base', 14, N'BaseDatabaseTableSpaceAdmin', N'数据库表空间', N'System', N'', N'', N'', N'Modules/Base/BaseDatabase/TableSpaceAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990052, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2020-06-04T17:37:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (17, N'Base', 14, N'BaseUploadLogAdmin', N'上传日志', N'System', N'', N'', N'', N'Modules/Base/BaseUploadLog/BaseUploadLogAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990053, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-23T11:40:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (18, N'Base', 14, N'BaseChangeLogAdmin', N'变更日志', N'System', N'', N'', N'', N'Modules/Base/BaseChangeLog/BaseChangeLogAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990054, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-23T11:40:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (19, N'Base', 14, N'BaseMessageFailedAdmin', N'失败消息', N'System', N'', NULL, NULL, N'Modules/Base/BaseMessageFailed/BaseMessageFailedAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 10006729, 0, 1, CAST(N'2016-12-20T10:30:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-12-20T10:30:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (20, N'Base', 14, N'BaseMessageQueueAdmin', N'消息队列', N'System', N'', NULL, NULL, N'Modules/Base/BaseMessageQueue/BaseMessageQueueAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 10006730, 0, 1, CAST(N'2016-12-20T10:30:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-12-20T10:30:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (21, N'Base', 14, N'BaseMessageSucceedAdmin', N'成功消息', N'System', N'', NULL, NULL, N'Modules/Base/BaseMessageSucceed/BaseMessageSucceedAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 10006731, 0, 1, CAST(N'2016-12-20T10:31:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-12-20T10:31:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (22, N'Base', 2, N'BaseParamater', N'参数管理', N'System', N'', N'', N'', N'', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990060, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-23T11:25:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (23, N'Base', 22, N'BaseCacheAdmin', N'缓存管理', N'System', N'', N'', N'', N'Modules/Base/BaseCache/Default.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990061, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-23T11:40:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (24, N'Base', 22, N'BaseDictionaryAdmin', N'字典选项', N'System', N'', N'', N'', N'Modules/Base/BaseDictionary/BaseDictionaryAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990062, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-23T11:40:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (75, N'Base', 14, N'BaseLog.Add', N'系统日志.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.570' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.570' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (76, N'Base', 14, N'BaseLog.Update', N'系统日志.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.573' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.573' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (77, N'Base', 14, N'BaseLog.Delete', N'系统日志.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.573' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.573' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (78, N'Base', 14, N'BaseLog.UndoDelete', N'系统日志.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.573' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.573' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (79, N'Base', 14, N'BaseLog.Enable', N'系统日志.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.573' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.573' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (80, N'Base', 14, N'BaseLog.Disable', N'系统日志.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.573' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.573' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (81, N'Base', 14, N'BaseLog.List', N'系统日志.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.573' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.573' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (82, N'Base', 14, N'BaseLog.View', N'系统日志.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.573' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.573' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (83, N'Base', 14, N'BaseLog.Import', N'系统日志.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.573' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.573' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (84, N'Base', 14, N'BaseLog.Export', N'系统日志.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.573' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.573' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (125, N'Base', 10, N'BaseModule.Add', N'模块菜单操作.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.587' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.587' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (126, N'Base', 10, N'BaseModule.Update', N'模块菜单操作.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.587' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.587' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (127, N'Base', 10, N'BaseModule.Delete', N'模块菜单操作.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.587' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.587' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (128, N'Base', 10, N'BaseModule.UndoDelete', N'模块菜单操作.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.587' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.587' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (129, N'Base', 10, N'BaseModule.Enable', N'模块菜单操作.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.587' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.587' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (130, N'Base', 10, N'BaseModule.Disable', N'模块菜单操作.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.587' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.587' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (131, N'Base', 10, N'BaseModule.List', N'模块菜单操作.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.587' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.587' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (132, N'Base', 10, N'BaseModule.View', N'模块菜单操作.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.587' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.587' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (133, N'Base', 10, N'BaseModule.Import', N'模块菜单操作.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.587' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.587' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (134, N'Base', 10, N'BaseModule.Export', N'模块菜单操作.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.587' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.587' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (145, N'Base', 12, N'BaseOrganization.Add', N'组织机构.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.590' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.590' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (146, N'Base', 12, N'BaseOrganization.Update', N'组织机构.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.590' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.590' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (147, N'Base', 12, N'BaseOrganization.Delete', N'组织机构.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.590' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.590' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (148, N'Base', 12, N'BaseOrganization.UndoDelete', N'组织机构.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.590' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.590' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (149, N'Base', 12, N'BaseOrganization.Enable', N'组织机构.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.590' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.590' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (150, N'Base', 12, N'BaseOrganization.Disable', N'组织机构.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.590' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.590' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (151, N'Base', 12, N'BaseOrganization.List', N'组织机构.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.590' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.590' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (152, N'Base', 12, N'BaseOrganization.View', N'组织机构.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.590' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.590' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (153, N'Base', 12, N'BaseOrganization.Import', N'组织机构.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.590' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.590' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (154, N'Base', 12, N'BaseOrganization.Export', N'组织机构.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.590' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.590' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (195, N'Base', 8, N'BaseRole.Add', N'角色.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.603' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.603' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (196, N'Base', 8, N'BaseRole.Update', N'角色.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.603' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.603' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (197, N'Base', 8, N'BaseRole.Delete', N'角色.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.603' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.603' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (198, N'Base', 8, N'BaseRole.UndoDelete', N'角色.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.603' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.603' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (199, N'Base', 8, N'BaseRole.Enable', N'角色.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.603' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.603' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (200, N'Base', 8, N'BaseRole.Disable', N'角色.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.607' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.607' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (201, N'Base', 8, N'BaseRole.List', N'角色.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.607' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.607' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (202, N'Base', 8, N'BaseRole.View', N'角色.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.607' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.607' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (203, N'Base', 8, N'BaseRole.Import', N'角色.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.607' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.607' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (204, N'Base', 8, N'BaseRole.Export', N'角色.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.607' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.607' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (245, N'Base', 3, N'BaseUser.Add', N'用户账号.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.623' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.623' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (246, N'Base', 3, N'BaseUser.Update', N'用户账号.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.627' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.627' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (247, N'Base', 3, N'BaseUser.Delete', N'用户账号.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.627' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.627' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (248, N'Base', 3, N'BaseUser.UndoDelete', N'用户账号.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.627' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.627' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (249, N'Base', 3, N'BaseUser.Enable', N'用户账号.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.627' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.627' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (250, N'Base', 3, N'BaseUser.Disable', N'用户账号.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.627' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.627' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (251, N'Base', 3, N'BaseUser.List', N'用户账号.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.627' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.627' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (252, N'Base', 3, N'BaseUser.View', N'用户账号.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.627' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.627' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (253, N'Base', 3, N'BaseUser.Import', N'用户账号.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.627' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.627' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (254, N'Base', 3, N'BaseUser.Export', N'用户账号.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:51:24.627' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:51:24.627' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (365, N'Base', 0, N'BaseCalendar.Add', N'日历.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.630' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.630' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (366, N'Base', 0, N'BaseCalendar.Update', N'日历.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.630' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.630' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (367, N'Base', 0, N'BaseCalendar.Delete', N'日历.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.630' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.630' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (368, N'Base', 0, N'BaseCalendar.UndoDelete', N'日历.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.633' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.633' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (369, N'Base', 0, N'BaseCalendar.Enable', N'日历.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.633' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.633' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (370, N'Base', 0, N'BaseCalendar.Disable', N'日历.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.633' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.633' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (371, N'Base', 0, N'BaseCalendar.List', N'日历.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.633' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.633' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (372, N'Base', 0, N'BaseCalendar.View', N'日历.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.633' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.633' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (373, N'Base', 0, N'BaseCalendar.Import', N'日历.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.633' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.633' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (374, N'Base', 0, N'BaseCalendar.Export', N'日历.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.633' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.633' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (375, N'Base', 0, N'BaseChangeLog.Add', N'变更日志.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.633' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.633' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (376, N'Base', 0, N'BaseChangeLog.Update', N'变更日志.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.633' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.633' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (377, N'Base', 0, N'BaseChangeLog.Delete', N'变更日志.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.633' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.633' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (378, N'Base', 0, N'BaseChangeLog.UndoDelete', N'变更日志.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.633' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.633' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (379, N'Base', 0, N'BaseChangeLog.Enable', N'变更日志.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (380, N'Base', 0, N'BaseChangeLog.Disable', N'变更日志.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (381, N'Base', 0, N'BaseChangeLog.List', N'变更日志.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (382, N'Base', 0, N'BaseChangeLog.View', N'变更日志.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (383, N'Base', 0, N'BaseChangeLog.Import', N'变更日志.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (384, N'Base', 0, N'BaseChangeLog.Export', N'变更日志.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (385, N'Base', 0, N'BaseDictionary.Add', N'字典.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (386, N'Base', 0, N'BaseDictionary.Update', N'字典.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (387, N'Base', 0, N'BaseDictionary.Delete', N'字典.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (388, N'Base', 0, N'BaseDictionary.UndoDelete', N'字典.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (389, N'Base', 0, N'BaseDictionary.Enable', N'字典.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL)
GO
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (390, N'Base', 0, N'BaseDictionary.Disable', N'字典.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (391, N'Base', 0, N'BaseDictionary.List', N'字典.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (392, N'Base', 0, N'BaseDictionary.View', N'字典.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.637' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (393, N'Base', 0, N'BaseDictionary.Import', N'字典.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (394, N'Base', 0, N'BaseDictionary.Export', N'字典.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (395, N'Base', 0, N'BaseDictionaryItem.Add', N'字典项.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (396, N'Base', 0, N'BaseDictionaryItem.Update', N'字典项.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (397, N'Base', 0, N'BaseDictionaryItem.Delete', N'字典项.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (398, N'Base', 0, N'BaseDictionaryItem.UndoDelete', N'字典项.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (399, N'Base', 0, N'BaseDictionaryItem.Enable', N'字典项.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (400, N'Base', 0, N'BaseDictionaryItem.Disable', N'字典项.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (401, N'Base', 0, N'BaseDictionaryItem.List', N'字典项.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (402, N'Base', 0, N'BaseDictionaryItem.View', N'字典项.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (403, N'Base', 0, N'BaseDictionaryItem.Import', N'字典项.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (404, N'Base', 0, N'BaseDictionaryItem.Export', N'字典项.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (405, N'Base', 0, N'BaseException.Add', N'系统异常.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (406, N'Base', 0, N'BaseException.Update', N'系统异常.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (407, N'Base', 0, N'BaseException.Delete', N'系统异常.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.640' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (408, N'Base', 0, N'BaseException.UndoDelete', N'系统异常.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.643' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.643' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (409, N'Base', 0, N'BaseException.Enable', N'系统异常.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.643' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.643' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (410, N'Base', 0, N'BaseException.Disable', N'系统异常.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.643' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.643' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (411, N'Base', 0, N'BaseException.List', N'系统异常.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.643' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.643' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (412, N'Base', 0, N'BaseException.View', N'系统异常.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.643' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.643' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (413, N'Base', 0, N'BaseException.Import', N'系统异常.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.643' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.643' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (414, N'Base', 0, N'BaseException.Export', N'系统异常.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.643' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.643' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (415, N'Base', 0, N'BaseLogonLog.Add', N'登录日志.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.643' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.643' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (416, N'Base', 0, N'BaseLogonLog.Update', N'登录日志.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.643' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.643' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (417, N'Base', 0, N'BaseLogonLog.Delete', N'登录日志.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.643' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.643' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (418, N'Base', 0, N'BaseLogonLog.UndoDelete', N'登录日志.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.643' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.643' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (419, N'Base', 0, N'BaseLogonLog.Enable', N'登录日志.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.647' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.647' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (420, N'Base', 0, N'BaseLogonLog.Disable', N'登录日志.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.647' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.647' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (421, N'Base', 0, N'BaseLogonLog.List', N'登录日志.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.647' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.647' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (422, N'Base', 0, N'BaseLogonLog.View', N'登录日志.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.647' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.647' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (423, N'Base', 0, N'BaseLogonLog.Import', N'登录日志.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.647' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.647' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (424, N'Base', 0, N'BaseLogonLog.Export', N'登录日志.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.647' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.647' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (425, N'Base', 0, N'BaseMessageFailed.Add', N'失败消息.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.647' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.647' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (426, N'Base', 0, N'BaseMessageFailed.Update', N'失败消息.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.647' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.647' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (427, N'Base', 0, N'BaseMessageFailed.Delete', N'失败消息.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.647' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.647' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (428, N'Base', 0, N'BaseMessageFailed.UndoDelete', N'失败消息.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.647' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.647' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (429, N'Base', 0, N'BaseMessageFailed.Enable', N'失败消息.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.647' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.647' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (430, N'Base', 0, N'BaseMessageFailed.Disable', N'失败消息.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (431, N'Base', 0, N'BaseMessageFailed.List', N'失败消息.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (432, N'Base', 0, N'BaseMessageFailed.View', N'失败消息.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (433, N'Base', 0, N'BaseMessageFailed.Import', N'失败消息.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (434, N'Base', 0, N'BaseMessageFailed.Export', N'失败消息.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (435, N'Base', 0, N'BaseMessageQueue.Add', N'消息队列.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (436, N'Base', 0, N'BaseMessageQueue.Update', N'消息队列.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (437, N'Base', 0, N'BaseMessageQueue.Delete', N'消息队列.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (438, N'Base', 0, N'BaseMessageQueue.UndoDelete', N'消息队列.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (439, N'Base', 0, N'BaseMessageQueue.Enable', N'消息队列.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (440, N'Base', 0, N'BaseMessageQueue.Disable', N'消息队列.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (441, N'Base', 0, N'BaseMessageQueue.List', N'消息队列.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (442, N'Base', 0, N'BaseMessageQueue.View', N'消息队列.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (443, N'Base', 0, N'BaseMessageQueue.Import', N'消息队列.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (444, N'Base', 0, N'BaseMessageQueue.Export', N'消息队列.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.650' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (445, N'Base', 0, N'BaseMessageSucceed.Add', N'成功消息.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.653' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.653' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (446, N'Base', 0, N'BaseMessageSucceed.Update', N'成功消息.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.653' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.653' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (447, N'Base', 0, N'BaseMessageSucceed.Delete', N'成功消息.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.653' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.653' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (448, N'Base', 0, N'BaseMessageSucceed.UndoDelete', N'成功消息.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.653' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.653' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (449, N'Base', 0, N'BaseMessageSucceed.Enable', N'成功消息.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.653' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.653' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (450, N'Base', 0, N'BaseMessageSucceed.Disable', N'成功消息.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.653' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.653' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (451, N'Base', 0, N'BaseMessageSucceed.List', N'成功消息.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.653' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.653' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (452, N'Base', 0, N'BaseMessageSucceed.View', N'成功消息.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.653' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.653' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (453, N'Base', 0, N'BaseMessageSucceed.Import', N'成功消息.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.653' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.653' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (454, N'Base', 0, N'BaseMessageSucceed.Export', N'成功消息.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.653' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.653' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (455, N'Base', 0, N'BaseOperationLog.Add', N'操作日志.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.653' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.653' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (456, N'Base', 0, N'BaseOperationLog.Update', N'操作日志.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.657' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.657' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (457, N'Base', 0, N'BaseOperationLog.Delete', N'操作日志.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.657' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.657' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (458, N'Base', 0, N'BaseOperationLog.UndoDelete', N'操作日志.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.657' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.657' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (459, N'Base', 0, N'BaseOperationLog.Enable', N'操作日志.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.657' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.657' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (460, N'Base', 0, N'BaseOperationLog.Disable', N'操作日志.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.657' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.657' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (461, N'Base', 0, N'BaseOperationLog.List', N'操作日志.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.657' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.657' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (462, N'Base', 0, N'BaseOperationLog.View', N'操作日志.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.657' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.657' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (463, N'Base', 0, N'BaseOperationLog.Import', N'操作日志.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.657' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.657' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (464, N'Base', 0, N'BaseOperationLog.Export', N'操作日志.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.657' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.657' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (465, N'Base', 0, N'BaseOrganizationScope.Add', N'组织机构权限范围.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.657' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.657' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (466, N'Base', 0, N'BaseOrganizationScope.Update', N'组织机构权限范围.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (467, N'Base', 0, N'BaseOrganizationScope.Delete', N'组织机构权限范围.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (468, N'Base', 0, N'BaseOrganizationScope.UndoDelete', N'组织机构权限范围.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (469, N'Base', 0, N'BaseOrganizationScope.Enable', N'组织机构权限范围.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (470, N'Base', 0, N'BaseOrganizationScope.Disable', N'组织机构权限范围.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (471, N'Base', 0, N'BaseOrganizationScope.List', N'组织机构权限范围.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (472, N'Base', 0, N'BaseOrganizationScope.View', N'组织机构权限范围.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (473, N'Base', 0, N'BaseOrganizationScope.Import', N'组织机构权限范围.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (474, N'Base', 0, N'BaseOrganizationScope.Export', N'组织机构权限范围.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (475, N'Base', 0, N'BaseParameter.Add', N'参数.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (476, N'Base', 0, N'BaseParameter.Update', N'参数.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (477, N'Base', 0, N'BaseParameter.Delete', N'参数.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.660' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (478, N'Base', 0, N'BaseParameter.UndoDelete', N'参数.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.663' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.663' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (479, N'Base', 0, N'BaseParameter.Enable', N'参数.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.663' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.663' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (480, N'Base', 0, N'BaseParameter.Disable', N'参数.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.663' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.663' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (481, N'Base', 0, N'BaseParameter.List', N'参数.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.663' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.663' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (482, N'Base', 0, N'BaseParameter.View', N'参数.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.663' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.663' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (483, N'Base', 0, N'BaseParameter.Import', N'参数.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.663' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.663' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (484, N'Base', 0, N'BaseParameter.Export', N'参数.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.663' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.663' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (485, N'Base', 0, N'BasePermission.Add', N'权限.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.663' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.663' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (486, N'Base', 0, N'BasePermission.Update', N'权限.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.667' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.667' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (487, N'Base', 0, N'BasePermission.Delete', N'权限.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.667' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.667' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (488, N'Base', 0, N'BasePermission.UndoDelete', N'权限.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.667' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.667' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (489, N'Base', 0, N'BasePermission.Enable', N'权限.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.667' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.667' AS DateTime), 0, NULL, NULL, NULL)
GO
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (490, N'Base', 0, N'BasePermission.Disable', N'权限.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.667' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.667' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (491, N'Base', 0, N'BasePermission.List', N'权限.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.667' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.667' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (492, N'Base', 0, N'BasePermission.View', N'权限.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.667' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.667' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (493, N'Base', 0, N'BasePermission.Import', N'权限.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.667' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.667' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (494, N'Base', 0, N'BasePermission.Export', N'权限.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.670' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.670' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (495, N'Base', 0, N'BasePermissionScope.Add', N'数据权限.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.670' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.670' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (496, N'Base', 0, N'BasePermissionScope.Update', N'数据权限.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.670' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.670' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (497, N'Base', 0, N'BasePermissionScope.Delete', N'数据权限.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.670' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.670' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (498, N'Base', 0, N'BasePermissionScope.UndoDelete', N'数据权限.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.670' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.670' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (499, N'Base', 0, N'BasePermissionScope.Enable', N'数据权限.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.670' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.670' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (500, N'Base', 0, N'BasePermissionScope.Disable', N'数据权限.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.670' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.670' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (501, N'Base', 0, N'BasePermissionScope.List', N'数据权限.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.670' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.670' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (502, N'Base', 0, N'BasePermissionScope.View', N'数据权限.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.670' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.670' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (503, N'Base', 0, N'BasePermissionScope.Import', N'数据权限.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.670' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.670' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (504, N'Base', 0, N'BasePermissionScope.Export', N'数据权限.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.670' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.670' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (505, N'Base', 0, N'BaseRoleOrganization.Add', N'角色组织机构.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.673' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.673' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (506, N'Base', 0, N'BaseRoleOrganization.Update', N'角色组织机构.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.673' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.673' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (507, N'Base', 0, N'BaseRoleOrganization.Delete', N'角色组织机构.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.673' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.673' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (508, N'Base', 0, N'BaseRoleOrganization.UndoDelete', N'角色组织机构.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.673' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.673' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (509, N'Base', 0, N'BaseRoleOrganization.Enable', N'角色组织机构.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.673' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.673' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (510, N'Base', 0, N'BaseRoleOrganization.Disable', N'角色组织机构.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.673' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.673' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (511, N'Base', 0, N'BaseRoleOrganization.List', N'角色组织机构.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.673' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.673' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (512, N'Base', 0, N'BaseRoleOrganization.View', N'角色组织机构.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.677' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.677' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (513, N'Base', 0, N'BaseRoleOrganization.Import', N'角色组织机构.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.677' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.677' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (514, N'Base', 0, N'BaseRoleOrganization.Export', N'角色组织机构.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.677' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.677' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (515, N'Base', 0, N'BaseSequence.Add', N'序列.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.677' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.677' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (516, N'Base', 0, N'BaseSequence.Update', N'序列.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.677' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.677' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (517, N'Base', 0, N'BaseSequence.Delete', N'序列.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.677' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.677' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (518, N'Base', 0, N'BaseSequence.UndoDelete', N'序列.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.677' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.677' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (519, N'Base', 0, N'BaseSequence.Enable', N'序列.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.677' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.677' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (520, N'Base', 0, N'BaseSequence.Disable', N'序列.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.677' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.677' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (521, N'Base', 0, N'BaseSequence.List', N'序列.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (522, N'Base', 0, N'BaseSequence.View', N'序列.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (523, N'Base', 0, N'BaseSequence.Import', N'序列.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (524, N'Base', 0, N'BaseSequence.Export', N'序列.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (525, N'Base', 0, N'BaseStaff.Add', N'员工.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (526, N'Base', 0, N'BaseStaff.Update', N'员工.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (527, N'Base', 0, N'BaseStaff.Delete', N'员工.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (528, N'Base', 0, N'BaseStaff.UndoDelete', N'员工.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (529, N'Base', 0, N'BaseStaff.Enable', N'员工.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (530, N'Base', 0, N'BaseStaff.Disable', N'员工.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (531, N'Base', 0, N'BaseStaff.List', N'员工.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (532, N'Base', 0, N'BaseStaff.View', N'员工.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.680' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (533, N'Base', 0, N'BaseStaff.Import', N'员工.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.683' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.683' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (534, N'Base', 0, N'BaseStaff.Export', N'员工.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.683' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.683' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (535, N'Base', 0, N'BaseUploadLog.Add', N'文件上传日志.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.683' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.683' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (536, N'Base', 0, N'BaseUploadLog.Update', N'文件上传日志.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.683' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.683' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (537, N'Base', 0, N'BaseUploadLog.Delete', N'文件上传日志.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.683' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.683' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (538, N'Base', 0, N'BaseUploadLog.UndoDelete', N'文件上传日志.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.683' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.683' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (539, N'Base', 0, N'BaseUploadLog.Enable', N'文件上传日志.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.683' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.683' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (540, N'Base', 0, N'BaseUploadLog.Disable', N'文件上传日志.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.683' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.683' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (541, N'Base', 0, N'BaseUploadLog.List', N'文件上传日志.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.687' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.687' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (542, N'Base', 0, N'BaseUploadLog.View', N'文件上传日志.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.687' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.687' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (543, N'Base', 0, N'BaseUploadLog.Import', N'文件上传日志.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.687' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.687' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (544, N'Base', 0, N'BaseUploadLog.Export', N'文件上传日志.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.687' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.687' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (545, N'Base', 0, N'BaseUserContact.Add', N'用户联系方式.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.687' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.687' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (546, N'Base', 0, N'BaseUserContact.Update', N'用户联系方式.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.687' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.687' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (547, N'Base', 0, N'BaseUserContact.Delete', N'用户联系方式.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.687' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.687' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (548, N'Base', 0, N'BaseUserContact.UndoDelete', N'用户联系方式.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.690' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.690' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (549, N'Base', 0, N'BaseUserContact.Enable', N'用户联系方式.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.690' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.690' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (550, N'Base', 0, N'BaseUserContact.Disable', N'用户联系方式.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.690' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.690' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (551, N'Base', 0, N'BaseUserContact.List', N'用户联系方式.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.690' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.690' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (552, N'Base', 0, N'BaseUserContact.View', N'用户联系方式.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.690' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.690' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (553, N'Base', 0, N'BaseUserContact.Import', N'用户联系方式.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.690' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.690' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (554, N'Base', 0, N'BaseUserContact.Export', N'用户联系方式.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.690' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.690' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (555, N'Base', 0, N'BaseUserLogon.Add', N'用户登录信息.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.690' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.690' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (556, N'Base', 0, N'BaseUserLogon.Update', N'用户登录信息.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.690' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.690' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (557, N'Base', 0, N'BaseUserLogon.Delete', N'用户登录信息.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.690' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.690' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (558, N'Base', 0, N'BaseUserLogon.UndoDelete', N'用户登录信息.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.690' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.690' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (559, N'Base', 0, N'BaseUserLogon.Enable', N'用户登录信息.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.693' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.693' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (560, N'Base', 0, N'BaseUserLogon.Disable', N'用户登录信息.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.693' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.693' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (561, N'Base', 0, N'BaseUserLogon.List', N'用户登录信息.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.693' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.693' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (562, N'Base', 0, N'BaseUserLogon.View', N'用户登录信息.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.693' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.693' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (563, N'Base', 0, N'BaseUserLogon.Import', N'用户登录信息.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.693' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.693' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (564, N'Base', 0, N'BaseUserLogon.Export', N'用户登录信息.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.693' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.693' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (565, N'Base', 0, N'BaseUserOAuth.Add', N'用户OAuth.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.693' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.693' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (566, N'Base', 0, N'BaseUserOAuth.Update', N'用户OAuth.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.697' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.697' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (567, N'Base', 0, N'BaseUserOAuth.Delete', N'用户OAuth.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.697' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.697' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (568, N'Base', 0, N'BaseUserOAuth.UndoDelete', N'用户OAuth.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.697' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.697' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (569, N'Base', 0, N'BaseUserOAuth.Enable', N'用户OAuth.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.697' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.697' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (570, N'Base', 0, N'BaseUserOAuth.Disable', N'用户OAuth.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.697' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.697' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (571, N'Base', 0, N'BaseUserOAuth.List', N'用户OAuth.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.697' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.697' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (572, N'Base', 0, N'BaseUserOAuth.View', N'用户OAuth.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.697' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.697' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (573, N'Base', 0, N'BaseUserOAuth.Import', N'用户OAuth.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.697' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.697' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (574, N'Base', 0, N'BaseUserOAuth.Export', N'用户OAuth.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.697' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.697' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (575, N'Base', 0, N'BaseUserOrganization.Add', N'用户兼任.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.700' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.700' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (576, N'Base', 0, N'BaseUserOrganization.Update', N'用户兼任.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.700' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.700' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (577, N'Base', 0, N'BaseUserOrganization.Delete', N'用户兼任.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.700' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.700' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (578, N'Base', 0, N'BaseUserOrganization.UndoDelete', N'用户兼任.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.700' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.700' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (579, N'Base', 0, N'BaseUserOrganization.Enable', N'用户兼任.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.700' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.700' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (580, N'Base', 0, N'BaseUserOrganization.Disable', N'用户兼任.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.700' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.700' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (581, N'Base', 0, N'BaseUserOrganization.List', N'用户兼任.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.700' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.700' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (582, N'Base', 0, N'BaseUserOrganization.View', N'用户兼任.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.700' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.700' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (583, N'Base', 0, N'BaseUserOrganization.Import', N'用户兼任.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.700' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.700' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (584, N'Base', 0, N'BaseUserOrganization.Export', N'用户兼任.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.700' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.700' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (585, N'Base', 0, N'BaseUserRole.Add', N'用户角色.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.703' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.703' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (586, N'Base', 0, N'BaseUserRole.Update', N'用户角色.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.703' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.703' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (587, N'Base', 0, N'BaseUserRole.Delete', N'用户角色.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.703' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.703' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (588, N'Base', 0, N'BaseUserRole.UndoDelete', N'用户角色.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.703' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.703' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (589, N'Base', 0, N'BaseUserRole.Enable', N'用户角色.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.703' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.703' AS DateTime), 0, NULL, NULL, NULL)
GO
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (590, N'Base', 0, N'BaseUserRole.Disable', N'用户角色.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.703' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.703' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (591, N'Base', 0, N'BaseUserRole.List', N'用户角色.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.703' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.703' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (592, N'Base', 0, N'BaseUserRole.View', N'用户角色.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.703' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.703' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (593, N'Base', 0, N'BaseUserRole.Import', N'用户角色.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.703' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.703' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (594, N'Base', 0, N'BaseUserRole.Export', N'用户角色.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.707' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.707' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (595, N'Base', 0, N'BusinessModule.Add', N'模块菜单.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.707' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.707' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (596, N'Base', 0, N'BusinessModule.Update', N'模块菜单.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.707' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.707' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (597, N'Base', 0, N'BusinessModule.Delete', N'模块菜单.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.707' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.707' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (598, N'Base', 0, N'BusinessModule.UndoDelete', N'模块菜单.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.707' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.707' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (599, N'Base', 0, N'BusinessModule.Enable', N'模块菜单.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.707' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.707' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (600, N'Base', 0, N'BusinessModule.Disable', N'模块菜单.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.707' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.707' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (601, N'Base', 0, N'BusinessModule.List', N'模块菜单.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (602, N'Base', 0, N'BusinessModule.View', N'模块菜单.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (603, N'Base', 0, N'BusinessModule.Import', N'模块菜单.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (604, N'Base', 0, N'BusinessModule.Export', N'模块菜单.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (605, N'Base', 0, N'BusinessOrganizationScope.Add', N'基于组织机构的权限范围.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (606, N'Base', 0, N'BusinessOrganizationScope.Update', N'基于组织机构的权限范围.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (607, N'Base', 0, N'BusinessOrganizationScope.Delete', N'基于组织机构的权限范围.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (608, N'Base', 0, N'BusinessOrganizationScope.UndoDelete', N'基于组织机构的权限范围.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (609, N'Base', 0, N'BusinessOrganizationScope.Enable', N'基于组织机构的权限范围.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (610, N'Base', 0, N'BusinessOrganizationScope.Disable', N'基于组织机构的权限范围.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (611, N'Base', 0, N'BusinessOrganizationScope.List', N'基于组织机构的权限范围.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (612, N'Base', 0, N'BusinessOrganizationScope.View', N'基于组织机构的权限范围.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.710' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (613, N'Base', 0, N'BusinessOrganizationScope.Import', N'基于组织机构的权限范围.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.713' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.713' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (614, N'Base', 0, N'BusinessOrganizationScope.Export', N'基于组织机构的权限范围.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.713' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.713' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (615, N'Base', 0, N'BusinessPermission.Add', N'权限.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.713' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.713' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (616, N'Base', 0, N'BusinessPermission.Update', N'权限.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.713' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.713' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (617, N'Base', 0, N'BusinessPermission.Delete', N'权限.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.713' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.713' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (618, N'Base', 0, N'BusinessPermission.UndoDelete', N'权限.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.713' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.713' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (619, N'Base', 0, N'BusinessPermission.Enable', N'权限.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.713' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.713' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (620, N'Base', 0, N'BusinessPermission.Disable', N'权限.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.717' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.717' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (621, N'Base', 0, N'BusinessPermission.List', N'权限.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.717' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.717' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (622, N'Base', 0, N'BusinessPermission.View', N'权限.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.717' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.717' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (623, N'Base', 0, N'BusinessPermission.Import', N'权限.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.717' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.717' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (624, N'Base', 0, N'BusinessPermission.Export', N'权限.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.717' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.717' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (625, N'Base', 0, N'BusinessPermissionScope.Add', N'数据权限表.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.717' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.717' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (626, N'Base', 0, N'BusinessPermissionScope.Update', N'数据权限表.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.717' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.717' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (627, N'Base', 0, N'BusinessPermissionScope.Delete', N'数据权限表.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.717' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.717' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (628, N'Base', 0, N'BusinessPermissionScope.UndoDelete', N'数据权限表.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.720' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.720' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (629, N'Base', 0, N'BusinessPermissionScope.Enable', N'数据权限表.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.720' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.720' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (630, N'Base', 0, N'BusinessPermissionScope.Disable', N'数据权限表.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.720' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.720' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (631, N'Base', 0, N'BusinessPermissionScope.List', N'数据权限表.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.720' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.720' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (632, N'Base', 0, N'BusinessPermissionScope.View', N'数据权限表.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.720' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.720' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (633, N'Base', 0, N'BusinessPermissionScope.Import', N'数据权限表.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.720' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.720' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (634, N'Base', 0, N'BusinessPermissionScope.Export', N'数据权限表.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.720' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.720' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (635, N'Base', 0, N'BusinessRole.Add', N'角色.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.720' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.720' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (636, N'Base', 0, N'BusinessRole.Update', N'角色.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.720' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.720' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (637, N'Base', 0, N'BusinessRole.Delete', N'角色.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.720' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.720' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (638, N'Base', 0, N'BusinessRole.UndoDelete', N'角色.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.723' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.723' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (639, N'Base', 0, N'BusinessRole.Enable', N'角色.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.723' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.723' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (640, N'Base', 0, N'BusinessRole.Disable', N'角色.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.723' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.723' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (641, N'Base', 0, N'BusinessRole.List', N'角色.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.723' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.723' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (642, N'Base', 0, N'BusinessRole.View', N'角色.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.723' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.723' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (643, N'Base', 0, N'BusinessRole.Import', N'角色.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.723' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.723' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (644, N'Base', 0, N'BusinessRole.Export', N'角色.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.723' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.723' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (645, N'Base', 0, N'BusinessUserRole.Add', N'用户角色.新增', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.727' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.727' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (646, N'Base', 0, N'BusinessUserRole.Update', N'用户角色.编辑/修改', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.727' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.727' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (647, N'Base', 0, N'BusinessUserRole.Delete', N'用户角色.删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.727' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.727' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (648, N'Base', 0, N'BusinessUserRole.UndoDelete', N'用户角色.撤销删除', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.727' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.727' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (649, N'Base', 0, N'BusinessUserRole.Enable', N'用户角色.启用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.727' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.727' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (650, N'Base', 0, N'BusinessUserRole.Disable', N'用户角色.禁用', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.730' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.730' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (651, N'Base', 0, N'BusinessUserRole.List', N'用户角色.列表', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.730' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.730' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (652, N'Base', 0, N'BusinessUserRole.View', N'用户角色.查看', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.730' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.730' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (653, N'Base', 0, N'BusinessUserRole.Import', N'用户角色.导入', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.730' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.730' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (654, N'Base', 0, N'BusinessUserRole.Export', N'用户角色.导出', N'Application', NULL, NULL, NULL, NULL, N'fraContent', NULL, NULL, NULL, 0, 1, 1, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-04-10T17:52:41.730' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-04-10T17:52:41.730' AS DateTime), 0, NULL, NULL, NULL)
SET IDENTITY_INSERT [dbo].[BaseModule] OFF
GO
SET IDENTITY_INSERT [dbo].[BaseOrganization] ON 

INSERT [dbo].[BaseOrganization] ([Id], [ParentId], [ParentName], [Code], [Name], [ShortName], [StandardName], [StandardCode], [QuickQuery], [SimpleSpelling], [CategoryCode], [OuterPhone], [InnerPhone], [Fax], [PostalCode], [Province], [City], [District], [CompanyId], [CompanyCode], [CompanyName], [Area], [CostCenter], [FinancialCenter], [Address], [Web], [Bank], [BankAccount], [Layer], [Longitude], [Latitude], [ContainChildNodes], [IsInnerOrganization], [ProvinceId], [CityId], [DistrictId], [StreetId], [Street], [CostCenterId], [FinancialCenterId], [Leader], [LeaderMobile], [Manager], [ManagerMobile], [EmergencyCall], [BusinessPhone], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (1, 0, N'', N'001', N'旺财软件', N'', N'', N'', N'', N'', N'Company', N'', N'', N'', N'', N'', N'', N'', 0, N'', N'', N'', N'', N'', N'', N'', N'', N'', NULL, N'', N'', 0, 1, NULL, NULL, NULL, NULL, N'', N'', N'', N'', N'', N'', N'', N'', N'', N'', 10000000, 0, 1, CAST(N'2021-12-08T14:04:34.480' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2021-12-08T14:04:34.480' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseOrganization] ([Id], [ParentId], [ParentName], [Code], [Name], [ShortName], [StandardName], [StandardCode], [QuickQuery], [SimpleSpelling], [CategoryCode], [OuterPhone], [InnerPhone], [Fax], [PostalCode], [Province], [City], [District], [CompanyId], [CompanyCode], [CompanyName], [Area], [CostCenter], [FinancialCenter], [Address], [Web], [Bank], [BankAccount], [Layer], [Longitude], [Latitude], [ContainChildNodes], [IsInnerOrganization], [ProvinceId], [CityId], [DistrictId], [StreetId], [Street], [CostCenterId], [FinancialCenterId], [Leader], [LeaderMobile], [Manager], [ManagerMobile], [EmergencyCall], [BusinessPhone], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (2, 1, N'', N'001.01', N'总部', N'', N'', N'', N'', N'', N'SubCompany', N'', N'', N'', N'', N'', N'', N'', 0, N'', N'', N'', N'', N'', N'', N'', N'', N'', NULL, N'', N'', 0, 1, NULL, NULL, NULL, NULL, N'', N'', N'', N'', N'', N'', N'', N'', N'', N'', 10000001, 0, 1, CAST(N'2021-12-08T14:05:01.893' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2021-12-08T14:05:01.893' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseOrganization] ([Id], [ParentId], [ParentName], [Code], [Name], [ShortName], [StandardName], [StandardCode], [QuickQuery], [SimpleSpelling], [CategoryCode], [OuterPhone], [InnerPhone], [Fax], [PostalCode], [Province], [City], [District], [CompanyId], [CompanyCode], [CompanyName], [Area], [CostCenter], [FinancialCenter], [Address], [Web], [Bank], [BankAccount], [Layer], [Longitude], [Latitude], [ContainChildNodes], [IsInnerOrganization], [ProvinceId], [CityId], [DistrictId], [StreetId], [Street], [CostCenterId], [FinancialCenterId], [Leader], [LeaderMobile], [Manager], [ManagerMobile], [EmergencyCall], [BusinessPhone], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (3, 2, N'', N'001.01.01', N'研发部', N'', N'', N'', N'', N'', N'Department', N'', N'', N'', N'', N'', N'', N'', 0, N'', N'', N'', N'', N'', N'', N'', N'', N'', NULL, N'', N'', 0, 1, NULL, NULL, NULL, NULL, N'', N'', N'', N'', N'', N'', N'', N'', N'', N'', 10000002, 0, 1, CAST(N'2021-12-08T14:05:21.630' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2021-12-08T14:05:21.630' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseOrganization] ([Id], [ParentId], [ParentName], [Code], [Name], [ShortName], [StandardName], [StandardCode], [QuickQuery], [SimpleSpelling], [CategoryCode], [OuterPhone], [InnerPhone], [Fax], [PostalCode], [Province], [City], [District], [CompanyId], [CompanyCode], [CompanyName], [Area], [CostCenter], [FinancialCenter], [Address], [Web], [Bank], [BankAccount], [Layer], [Longitude], [Latitude], [ContainChildNodes], [IsInnerOrganization], [ProvinceId], [CityId], [DistrictId], [StreetId], [Street], [CostCenterId], [FinancialCenterId], [Leader], [LeaderMobile], [Manager], [ManagerMobile], [EmergencyCall], [BusinessPhone], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (4, 2, N'', N'001.01.02', N'销售部', N'', N'', N'', N'', N'', N'Department', N'', N'', N'', N'', N'', N'', N'', 0, N'', N'', N'', N'', N'', N'', N'', N'', N'', NULL, N'', N'', 0, 1, NULL, NULL, NULL, NULL, N'', N'', N'', N'', N'', N'', N'', N'', N'', N'', 10000003, 0, 1, CAST(N'2022-12-18T18:28:25.437' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-12-18T18:28:25.437' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
SET IDENTITY_INSERT [dbo].[BaseOrganization] OFF
GO
SET IDENTITY_INSERT [dbo].[BaseSequence] ON 

INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (1, N'Order:20110228', N'', N'', 10000000, 9999999, 1, 0, N'', 0, 0, 1, CAST(N'2011-02-28T16:28:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2013-05-12T21:53:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (2, N'MeterSubmission', N'', N'', 10000000, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2012-04-07T23:36:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (3, N'ItemsAllowEdit', N'', N'', 10000002, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2011-05-20T13:31:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (4, N'ItemsLeaveCategory', N'', N'', 10000010, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2012-04-08T00:22:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (5, N'ItemsIndustry', N'', N'', 10000140, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2013-07-27T17:54:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2013-07-27T17:54:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (6, N'ItemsWorkStatus', N'', N'', 10000002, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2012-05-21T19:40:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-05-21T19:40:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (7, N'BaseSequence', N'', N'', 10000000, 9999999, 1, 0, N'序列发生器基础', 0, 0, 1, CAST(N'2021-05-18T23:36:12.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2021-05-18T23:36:12.273' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (8, N'BasePermission', NULL, NULL, 10000038, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2021-05-18T23:36:12.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (9, N'BaseException', NULL, NULL, 10000212, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2021-05-18T23:36:12.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T17:14:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (10, N'BaseLog', NULL, NULL, 10000000, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2021-05-18T23:36:12.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:00:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (11, N'BasePermissionScope', NULL, NULL, 10000000, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2021-05-18T23:36:12.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (12, N'BaseModule', NULL, NULL, 10006741, 10006377, 1, 0, NULL, 0, 0, 1, CAST(N'2021-05-18T23:36:12.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (13, N'BaseParameter', NULL, NULL, 10000013, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2021-05-18T23:36:12.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (14, N'BaseFile', N'', N'', 10000959, 10000332, 1, 0, N'', 0, 0, 1, CAST(N'2021-05-18T23:36:12.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:00:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (15, N'BaseStaff', NULL, NULL, 10002166, -4, 1, 0, NULL, 0, 0, 1, CAST(N'2021-05-18T23:36:12.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (16, N'BaseUserRole', NULL, NULL, 10000018, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2021-05-18T23:36:12.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (17, N'BaseFolder', NULL, NULL, 10000434, 10000382, 1, 0, NULL, 0, 0, 1, CAST(N'2021-05-18T23:36:12.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T17:14:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (18, N'BaseBusinessCard', NULL, NULL, 10000000, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2021-05-18T23:36:12.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:23:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (19, N'BaseNews', NULL, NULL, 10000536, 10000188, 1, 0, NULL, 0, 0, 1, CAST(N'2021-05-18T23:36:12.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (20, N'BaseContact', N'', N'', 10000158, 10000153, 1, 0, N'', 0, 0, 1, CAST(N'2021-05-18T23:36:12.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:23:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (21, N'BaseContactDetails', N'', N'', 10001272, 10001260, 1, 0, N'', 0, 0, 1, CAST(N'2021-05-18T23:36:12.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (22, N'BaseUserAddress', NULL, NULL, 10000038, 10000036, 1, 0, NULL, 0, 0, 1, CAST(N'2021-05-18T23:36:12.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (23, N'BaseTableColumns', N'', N'', 57, -1, 1, 0, NULL, 0, 0, 1, CAST(N'2021-05-18T23:36:12.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (24, N'ItemsOilEventType', N'', N'', 10013671, 10013630, 1, 0, NULL, 0, 0, 1, CAST(N'2011-11-19T19:07:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (25, N'ItemsOilEventGroup', N'', N'', 10000006, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2011-12-21T22:32:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (26, N'ItemsWorkFlowActivityCategories', N'', N'', 10000006, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2012-11-05T20:44:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-11-05T20:44:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (27, N'ItemsWorkingProperty', N'', N'', 10001072, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2011-03-29T19:40:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (28, N'ItemsDegree', N'', N'', 10000001, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2014-03-05T17:13:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2014-03-05T17:13:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (29, N'ItemsCangKu', N'', N'', 10000000, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2012-04-22T21:53:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (30, N'BaseWorkFlowProcess', N'', N'', 10000000, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2021-05-18T23:36:12.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (31, N'ItemsBugCategory', N'', N'', 10000012, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2012-02-13T15:21:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (32, N'ItemsOrganizeCategory', N'', N'', 10000009, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2011-10-05T22:42:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (33, N'Order:201102', N'', N'', 10000000, 9999999, 1, 0, N'', 0, 0, 1, CAST(N'2011-02-28T16:28:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2013-05-12T21:53:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (34, N'ItemsRoleCategory', N'', N'', 10013977, 10000002, 1, 0, NULL, 0, 0, 1, CAST(N'2012-03-15T23:25:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (35, N'ItemsFaPiaoShuXing', N'', N'', 10000002, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2012-06-18T18:30:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-06-18T18:30:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (36, N'ItemsWorkFlowActivityName', N'', N'', 10000011, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2012-12-22T21:58:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-12-22T21:58:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (37, N'ItemsCondition', N'', N'', 10000369, 10000362, 1, 0, NULL, 0, 0, 1, CAST(N'2011-05-16T15:20:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (38, N'BusinessCard', N'', N'', 10000085, 9999994, 1, 0, NULL, 0, 0, 1, CAST(N'2012-05-13T13:47:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-05-13T19:26:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (39, N'ItemsAuditStatus', N'', N'', 10000001, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2013-07-31T17:25:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2013-07-31T17:25:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (40, N'WorkFlowPermissionItem', N'', N'', 10000216, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2012-06-05T13:15:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-06-05T13:15:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (41, N'ItemsSystem', N'', N'', 10000012, 9999993, 1, 0, NULL, 0, 0, 1, CAST(N'2012-03-05T15:45:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (42, N'ItemsShouFeiLeiXing', N'', N'', 10000007, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2012-07-16T20:14:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-07-16T20:14:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (43, N'BaseWorkFlowActivity', N'', N'', 10000000, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2021-05-18T23:36:12.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (44, N'HeadhuntingPermissionItem', N'', N'', 10000004, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2013-01-28T21:17:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2013-01-28T21:17:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (45, N'ItemsNationality', N'', N'', 10013971, 9999987, 1, 0, NULL, 0, 0, 1, CAST(N'2011-04-26T18:25:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (46, N'Items', N'', N'', 10000000, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2012-05-10T10:29:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-05-13T19:26:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (47, N'GISPermissionItem', N'', N'', 10000002, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2012-11-28T17:02:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-11-28T17:02:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (48, N'OptionItemsTest2', N'', N'', 10000022, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2012-10-22T15:19:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-10-22T15:19:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (49, N'ItemsTablePermissionScope', N'', N'', 10000000, 9999999, 1, 0, N'', 0, 0, 1, CAST(N'2011-05-17T12:07:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (50, N'BusinessRole', N'', N'', 10000001, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2020-12-03T15:01:36.977' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2020-12-03T15:01:36.977' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (51, N'ProcurementEquipment', N'', N'', 10000000, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2012-04-07T23:40:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (52, N'BaseWorkFlowHistory', N'', N'', 10000000, 9999999, 1, 0, N'', 0, 0, 1, CAST(N'2021-05-18T23:36:12.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (53, N'Maintain', N'', N'', 10000000, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2012-04-10T23:42:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (54, N'ItemsWorkFlowCategories', N'', N'', 10000002, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2012-10-29T09:04:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-10-29T09:04:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (55, N'BaseMessage', N'', N'', 10000600, 10000314, 1, 0, NULL, 0, 0, 1, CAST(N'2012-04-01T20:49:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (56, N'BaseMessageFailed', N'', N'', 10000024, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2020-05-14T20:07:03.117' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2020-05-14T20:07:03.117' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (57, N'ItemsBugLevel', N'', N'', 10000006, 9999999, 1, 0, N'', 0, 0, 1, CAST(N'2012-02-13T15:20:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (58, N'ItemsComputerCategory', N'', N'', 10000019, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2012-04-16T14:07:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (59, N'BaseWorkFlow', N'', N'', 10000000, 9999999, 1, 0, N'', 0, 0, 1, CAST(N'2021-05-18T23:36:12.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (60, N'Leave', N'', N'', 10000000, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2012-04-08T00:29:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (61, N'Leave2012', N'', N'', 10000000, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2012-04-07T18:52:00.000' AS DateTime), 10000000, NULL, N'超级管理员', NULL, CAST(N'2012-04-07T18:52:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (62, N'HeadhuntingModule', N'', N'', 10000012, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2012-12-23T16:06:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-12-23T16:06:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (63, N'ItemsDeletionStateCode', N'', N'', 10000002, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2011-05-20T13:31:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (64, N'ItemsAllowDelete', N'', N'', 10000002, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2011-05-20T13:30:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (65, N'ItemsOilAlarmFiltering', N'', N'', 10000002, 10000000, 1, 0, NULL, 0, 0, 1, CAST(N'2011-12-31T21:49:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (66, N'WorkFlowModule', N'', N'', 10006630, 9999947, 1, 1, NULL, 0, 0, 1, CAST(N'2012-05-14T11:21:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-05-14T11:21:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (67, N'WorkFlowRole', N'', N'', 10000079, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2012-05-09T17:17:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-05-13T19:26:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (68, N'OptionItemsTest', N'', N'', 10000024, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2012-10-25T08:55:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-10-25T08:55:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (69, N'BaseMessageQueue', N'', N'', 10000027, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2020-05-14T20:06:57.093' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2020-05-14T20:06:57.093' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (70, N'ItemsYesNo', N'', N'', 10000002, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2011-05-20T15:21:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (71, N'ItemsOilDataSource', N'', N'', 10000006, 10000001, 1, 0, NULL, 0, 0, 1, CAST(N'2011-12-25T15:06:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (72, N'ItemDetails', N'', N'', 10000029, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2012-11-28T17:06:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-11-28T17:06:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (73, N'ItemsFuKuanShuXing', N'', N'', 10000002, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2012-06-18T18:29:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-06-18T18:29:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (74, N'Itemsyy', N'', N'', 10000007, 9999998, 1, 1, NULL, 0, 0, 1, CAST(N'2013-05-19T22:21:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2013-05-19T22:21:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (75, N'BaseItems', N'', N'', 10014090, 9999992, 1, 0, NULL, 0, 0, 1, CAST(N'2012-04-08T00:21:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T17:25:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (76, N'ItemsTrueFalse', N'', N'', 10000002, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2011-05-20T12:19:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (77, N'ModifyInformation', N'', N'', 10000000, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2012-04-08T00:58:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T17:26:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (78, N'BaseWorkFlowCurrent', N'', N'', 10000000, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2021-05-18T23:36:12.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (79, N'WorkFlowItems', N'', N'', 10013969, 9999994, 1, 0, NULL, 0, 0, 1, CAST(N'2012-05-10T10:28:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-05-13T19:26:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (80, N'ItemsAuditIdea', N'', N'', 10000004, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2012-12-22T21:56:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-12-22T21:56:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (81, N'BaseRole', N'', N'', 10000280, 9999997, 1, 0, NULL, 0, 0, 1, CAST(N'2012-03-31T16:08:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (82, N'BusinessModule', N'', N'', 10000018, 9999990, 1, 1, NULL, 0, 0, 1, CAST(N'2018-08-20T14:49:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2018-08-20T14:49:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (83, N'BaseOrganize', N'', N'', 10001192, 10000164, 1, 0, NULL, 0, 0, 1, CAST(N'2012-03-31T16:07:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (84, N'ItemsGender', N'', N'', 10000033, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2012-10-07T10:46:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-10-07T10:46:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (85, N'OptionItemsgg', N'', N'', 10000002, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2012-12-27T18:13:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-12-27T18:13:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (86, N'BaseComment', N'', N'', 10000051, 10000003, 1, 0, NULL, 0, 0, 1, CAST(N'2011-10-07T09:26:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:23:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (87, N'FriendModule', N'', N'', 10000004, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2013-08-25T16:14:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2013-08-25T16:14:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (88, N'ItemsOilInstallations', N'', N'', 10000004, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2011-11-05T19:14:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (89, N'BasePermissionItem', N'', N'', 10000787, 10000002, 1, 0, NULL, 0, 0, 1, CAST(N'2012-03-30T22:55:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (90, N'GISModule', N'', N'', 10000003, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2012-11-28T17:04:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-11-28T17:04:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (91, N'ItemsEnabled', N'', N'', 10000002, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2011-05-20T13:41:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (92, N'ModifyEquipmentAccounting', N'', N'', 10000000, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2012-04-07T22:01:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (93, N'Order:StockOut', N'', N'', 10000000, 9999999, 1, 1, N'', 0, 0, 1, CAST(N'2011-02-28T16:28:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2011-02-28T16:28:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (94, N'ItemsEditFields', N'', N'', 10000003, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2012-12-27T18:00:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-12-27T18:00:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (95, N'GISRole', N'', N'', 10000003, 9999999, 1, 1, NULL, 0, 0, 1, CAST(N'2012-11-28T17:03:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-11-28T17:03:00.000' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (96, N'ItemsSecurityLevel', N'', N'', 10000005, 9999999, 1, 0, NULL, 0, 0, 1, CAST(N'2011-07-12T20:47:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (97, N'BaseUser', N'', N'', 10002844, 9999985, 1, 0, NULL, 0, 0, 1, CAST(N'2012-04-02T21:41:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2012-04-23T21:24:00.000' AS DateTime), 10000000, N'超级管理员', NULL, NULL)
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (98, N'BaseLoginLog', N'', N'', 10001022, 9999999, 1, 1, N'', 1, 0, 1, CAST(N'2021-09-28T07:32:25.160' AS DateTime), 0, N'', N'', N'::1', CAST(N'2021-09-28T07:32:25.160' AS DateTime), 0, NULL, NULL, N'::1')
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (99, N'BaseModifyRecord', N'', N'', 10000003, 9999999, 1, 1, N'', 1, 0, 1, CAST(N'2021-09-29T17:57:37.940' AS DateTime), 0, N'', N'', N'::1', CAST(N'2021-09-29T17:57:37.940' AS DateTime), 0, NULL, NULL, N'::1')
GO
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (100, N'BaseUserContact', N'', N'', 10000002, 9999999, 1, 1, N'', 1, 0, 1, CAST(N'2021-09-30T09:35:28.590' AS DateTime), 0, N'', N'', N'127.0.0.1', CAST(N'2021-09-30T09:35:28.590' AS DateTime), 0, NULL, NULL, N'127.0.0.1')
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (101, N'BaseLogonLog', N'', N'', 10000409, 9999999, 1, 1, N'', 1, 0, 1, CAST(N'2021-10-06T07:44:53.967' AS DateTime), 0, N'', N'', N'127.0.0.1', CAST(N'2021-10-06T07:44:53.967' AS DateTime), 0, NULL, NULL, N'127.0.0.1')
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (102, N'BaseChangeHistory', N'', N'', 10000004, 9999999, 1, 1, N'', 1, 0, 1, CAST(N'2021-10-06T11:09:15.803' AS DateTime), 0, N'', N'', N'::1', CAST(N'2021-10-06T11:09:15.803' AS DateTime), 0, NULL, NULL, N'::1')
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (103, N'BaseOrganization', N'', N'', 10000004, 9999999, 1, 1, N'', 1, 0, 1, CAST(N'2021-12-08T14:04:34.473' AS DateTime), 0, N'', N'', N'::1', CAST(N'2021-12-08T14:04:34.473' AS DateTime), 0, NULL, NULL, N'::1')
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (104, N'BusinessPermission', N'', N'', 10000004, 9999999, 1, 1, N'', 1, 0, 1, CAST(N'2022-01-12T21:34:02.307' AS DateTime), 0, N'', N'', N'::1', CAST(N'2022-01-12T21:34:02.307' AS DateTime), 0, NULL, NULL, N'::1')
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (105, N'BusinessUserRole', N'', N'', 10000001, 9999999, 1, 1, N'', 1, 0, 1, CAST(N'2022-01-12T22:19:38.457' AS DateTime), 0, N'', N'', N'::1', CAST(N'2022-01-12T22:19:38.457' AS DateTime), 0, NULL, NULL, N'::1')
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (106, N'BaseUserOrganization', N'', N'', 10000002, 9999999, 1, 1, N'', 1, 0, 1, CAST(N'2022-01-17T10:22:43.450' AS DateTime), 0, N'', N'', N'::1', CAST(N'2022-01-17T10:22:43.450' AS DateTime), 0, NULL, NULL, N'::1')
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (107, N'BaseDictionary', N'', N'', 10000005, 9999999, 1, 1, N'', 1, 0, 1, CAST(N'2022-01-17T14:55:10.997' AS DateTime), 0, N'', N'', N'::1', CAST(N'2022-01-17T14:55:10.997' AS DateTime), 0, NULL, NULL, N'::1')
INSERT [dbo].[BaseSequence] ([Id], [Name], [Prefix], [Delimiter], [Sequence], [Reduction], [Step], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (108, N'BaseDictionaryItem', N'', N'', 10000001, 9999999, 1, 1, N'', 1, 0, 1, CAST(N'2022-01-17T14:58:46.550' AS DateTime), 0, N'', N'', N'::1', CAST(N'2022-01-17T14:58:46.550' AS DateTime), 0, NULL, NULL, N'::1')
SET IDENTITY_INSERT [dbo].[BaseSequence] OFF
GO
SET IDENTITY_INSERT [dbo].[BaseUser] ON 

INSERT [dbo].[BaseUser] ([Id], [UserFrom], [UserName], [RealName], [NickName], [AvatarUrl], [Code], [EmployeeNumber], [IdCard], [QuickQuery], [SimpleSpelling], [CompanyId], [CompanyCode], [CompanyName], [SubCompanyId], [SubCompanyName], [DepartmentId], [DepartmentName], [SubDepartmentId], [SubDepartmentName], [WorkgroupId], [WorkgroupName], [WorkCategory], [SecurityLevel], [Title], [Duty], [Lang], [Gender], [Birthday], [Score], [Fans], [HomeAddress], [Signature], [Theme], [IsStaff], [IsVisible], [Country], [State], [Province], [City], [District], [AuditStatus], [ManagerUserId], [IsAdministrator], [IsCheckBalance], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (121, NULL, N'Administrator', N'超级管理员', N'超级管理员', NULL, N'Administrator', NULL, NULL, N'chaojiguanliyuan', N'2', 1, NULL, N'旺财软件', 2, N'总部', 3, N'研发部', 0, NULL, 0, NULL, NULL, 0, N'6', NULL, NULL, N'男', NULL, 0, 0, N'', NULL, NULL, 1, 0, NULL, NULL, NULL, NULL, NULL, N'AuditPass', 0, 1, 0, N'10', 9999987, 0, 1, CAST(N'2013-02-01T13:37:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2021-12-08T14:05:38.300' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseUser] ([Id], [UserFrom], [UserName], [RealName], [NickName], [AvatarUrl], [Code], [EmployeeNumber], [IdCard], [QuickQuery], [SimpleSpelling], [CompanyId], [CompanyCode], [CompanyName], [SubCompanyId], [SubCompanyName], [DepartmentId], [DepartmentName], [SubDepartmentId], [SubDepartmentName], [WorkgroupId], [WorkgroupName], [WorkCategory], [SecurityLevel], [Title], [Duty], [Lang], [Gender], [Birthday], [Score], [Fans], [HomeAddress], [Signature], [Theme], [IsStaff], [IsVisible], [Country], [State], [Province], [City], [District], [AuditStatus], [ManagerUserId], [IsAdministrator], [IsCheckBalance], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (189, N'', N'Guest', N'Guest', N'Guest', NULL, N'', NULL, N'', N'guest', N'fk', 1, NULL, N'旺财软件', 2, N'总部', 0, N'', 0, N'', 0, N'', N'', 0, NULL, NULL, NULL, N'男', NULL, 0, 0, N'', NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, N'', 10002839, 0, 1, CAST(N'2017-05-02T06:38:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2020-12-03T15:08:46.673' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BaseUser] ([Id], [UserFrom], [UserName], [RealName], [NickName], [AvatarUrl], [Code], [EmployeeNumber], [IdCard], [QuickQuery], [SimpleSpelling], [CompanyId], [CompanyCode], [CompanyName], [SubCompanyId], [SubCompanyName], [DepartmentId], [DepartmentName], [SubDepartmentId], [SubDepartmentName], [WorkgroupId], [WorkgroupName], [WorkCategory], [SecurityLevel], [Title], [Duty], [Lang], [Gender], [Birthday], [Score], [Fans], [HomeAddress], [Signature], [Theme], [IsStaff], [IsVisible], [Country], [State], [Province], [City], [District], [AuditStatus], [ManagerUserId], [IsAdministrator], [IsCheckBalance], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (190, N'', N'Picker', N'发料员', N'发料员', NULL, N'P001', NULL, N'', N'caigouyuan', N'cgy', 1, NULL, N'旺财软件', 2, N'总部', 0, N'', 0, N'', 0, N'', N'', 0, NULL, NULL, NULL, N'男', NULL, 0, 0, N'', NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, N'', 10002840, 0, 1, CAST(N'2017-05-02T07:11:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2020-12-03T15:08:46.673' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BaseUser] ([Id], [UserFrom], [UserName], [RealName], [NickName], [AvatarUrl], [Code], [EmployeeNumber], [IdCard], [QuickQuery], [SimpleSpelling], [CompanyId], [CompanyCode], [CompanyName], [SubCompanyId], [SubCompanyName], [DepartmentId], [DepartmentName], [SubDepartmentId], [SubDepartmentName], [WorkgroupId], [WorkgroupName], [WorkCategory], [SecurityLevel], [Title], [Duty], [Lang], [Gender], [Birthday], [Score], [Fans], [HomeAddress], [Signature], [Theme], [IsStaff], [IsVisible], [Country], [State], [Province], [City], [District], [AuditStatus], [ManagerUserId], [IsAdministrator], [IsCheckBalance], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (191, N'', N'Customer', N'客户', N'客户', NULL, N'CUS000001', NULL, N'', N'gongyingshang', N'gys', 1, NULL, N'旺财软件', 2, N'总部', 0, N'', 0, N'', 0, N'', N'', 0, NULL, NULL, NULL, N'男', NULL, 0, 0, N'', NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, N'', 10002841, 0, 1, CAST(N'2018-08-04T15:53:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2020-12-03T15:08:46.673' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BaseUser] ([Id], [UserFrom], [UserName], [RealName], [NickName], [AvatarUrl], [Code], [EmployeeNumber], [IdCard], [QuickQuery], [SimpleSpelling], [CompanyId], [CompanyCode], [CompanyName], [SubCompanyId], [SubCompanyName], [DepartmentId], [DepartmentName], [SubDepartmentId], [SubDepartmentName], [WorkgroupId], [WorkgroupName], [WorkCategory], [SecurityLevel], [Title], [Duty], [Lang], [Gender], [Birthday], [Score], [Fans], [HomeAddress], [Signature], [Theme], [IsStaff], [IsVisible], [Country], [State], [Province], [City], [District], [AuditStatus], [ManagerUserId], [IsAdministrator], [IsCheckBalance], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (192, N'', N'Admin', N'管理员', N'管理员', NULL, N'IT001', NULL, N'', N'guanliyuan', N'gly', 1, NULL, N'旺财软件', 2, N'总部', 0, N'', 0, N'', 0, N'', N'', 0, NULL, NULL, NULL, N'男', NULL, 0, 0, N'', NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, N'', 10002842, 0, 1, CAST(N'2018-08-14T22:44:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2018-08-14T22:44:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BaseUser] ([Id], [UserFrom], [UserName], [RealName], [NickName], [AvatarUrl], [Code], [EmployeeNumber], [IdCard], [QuickQuery], [SimpleSpelling], [CompanyId], [CompanyCode], [CompanyName], [SubCompanyId], [SubCompanyName], [DepartmentId], [DepartmentName], [SubDepartmentId], [SubDepartmentName], [WorkgroupId], [WorkgroupName], [WorkCategory], [SecurityLevel], [Title], [Duty], [Lang], [Gender], [Birthday], [Score], [Fans], [HomeAddress], [Signature], [Theme], [IsStaff], [IsVisible], [Country], [State], [Province], [City], [District], [AuditStatus], [ManagerUserId], [IsAdministrator], [IsCheckBalance], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (193, N'', N'Reader', N'Reader', N'Reader', NULL, N'READER001', NULL, N'', N'reader', N'', 1, NULL, N'旺财软件', 2, N'总部', 0, N'', 0, N'', 0, N'', N'', 0, NULL, NULL, NULL, N'男', NULL, 0, 0, N'', NULL, NULL, 0, 1, NULL, NULL, N'', N'', N'', NULL, 0, 0, 0, N'', 10002843, 0, 1, CAST(N'2020-11-25T09:23:08.070' AS DateTime), 0, NULL, N'haiga', NULL, CAST(N'2020-11-25T09:23:08.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
SET IDENTITY_INSERT [dbo].[BaseUser] OFF
GO
SET IDENTITY_INSERT [dbo].[BaseUserContact] ON 

INSERT [dbo].[BaseUserContact] ([Id], [UserId], [ShowEmail], [Email], [EmailValidated], [ShowMobile], [Mobile], [MobileValidated], [MobileValidatedTime], [ShortNumber], [Telephone], [Extension], [QQ], [WW], [IM], [WeChat], [WeChatValidated], [WeChatOpenId], [CompanyId], [CompanyEmail], [EmergencyContact], [EmergencyMobile], [EmergencyTelephone], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (1, 121, 1, N'', 0, 1, N'', 0, NULL, N'', N'', N'', N'', N'', N'', N'', 0, N'', 0, N'', N'', N'', N'', 10000001, 0, 1, CAST(N'2021-12-08T14:05:38.313' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2021-12-08T14:05:38.313' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
SET IDENTITY_INSERT [dbo].[BaseUserContact] OFF
GO
SET IDENTITY_INSERT [dbo].[BaseUserLogon] ON 

INSERT [dbo].[BaseUserLogon] ([Id], [UserId], [UserPassword], [OpenId], [AllowStartTime], [AllowEndTime], [LockStartTime], [LockEndTime], [FirstVisitTime], [PreviousVisitTime], [LastVisitTime], [ChangePasswordTime], [LogonCount], [ConcurrentUser], [ShowCount], [PasswordErrorCount], [UserOnline], [CheckIpAddress], [VerificationCode], [IpAddress], [MacAddress], [Question], [AnswerQuestion], [Salt], [OpenIdTimeoutTime], [SystemCode], [IpAddressName], [PasswordStrength], [ComputerName], [NeedModifyPassword], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (121, 121, N'pbkdf2$100000$ZYQepbzwWE2egsQBFAxQWg==$pQIiXA/0IngyzXpJ3Vo36KEBh1UY5WEXxbeEWgHIr1E=', N'14407a56680257f4ad7298743e458379', NULL, NULL, NULL, NULL, NULL, NULL, NULL, CAST(N'2021-10-03T13:19:49.450' AS DateTime), 0, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, N'', NULL, N'Business', NULL, 3, NULL, 0, 0, 0, 1, CAST(N'2013-02-01T13:37:00.000' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2023-07-28T21:41:37.290' AS DateTime), 0, N'', N'', N'::1')
INSERT [dbo].[BaseUserLogon] ([Id], [UserId], [UserPassword], [OpenId], [AllowStartTime], [AllowEndTime], [LockStartTime], [LockEndTime], [FirstVisitTime], [PreviousVisitTime], [LastVisitTime], [ChangePasswordTime], [LogonCount], [ConcurrentUser], [ShowCount], [PasswordErrorCount], [UserOnline], [CheckIpAddress], [VerificationCode], [IpAddress], [MacAddress], [Question], [AnswerQuestion], [Salt], [OpenIdTimeoutTime], [SystemCode], [IpAddressName], [PasswordStrength], [ComputerName], [NeedModifyPassword], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (189, 189, N'pbkdf2$100000$EvOfMOhRU26XGBGvuxJVVg==$+lbhICH5xHnsEf3l0djVaEOUbFzxQBkma//BwB7NIeM=', N'4d8ecb81ae6f519b950cbf9895c34096', NULL, NULL, NULL, NULL, NULL, NULL, NULL, CAST(N'2018-07-16T15:09:00.000' AS DateTime), 0, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, N'', NULL, N'Business', NULL, 0, NULL, 0, 0, 0, 1, CAST(N'2017-05-02T06:38:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2018-07-16T15:09:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BaseUserLogon] ([Id], [UserId], [UserPassword], [OpenId], [AllowStartTime], [AllowEndTime], [LockStartTime], [LockEndTime], [FirstVisitTime], [PreviousVisitTime], [LastVisitTime], [ChangePasswordTime], [LogonCount], [ConcurrentUser], [ShowCount], [PasswordErrorCount], [UserOnline], [CheckIpAddress], [VerificationCode], [IpAddress], [MacAddress], [Question], [AnswerQuestion], [Salt], [OpenIdTimeoutTime], [SystemCode], [IpAddressName], [PasswordStrength], [ComputerName], [NeedModifyPassword], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (190, 190, N'pbkdf2$100000$3Wa5fHzNUK6AIcgI+Hrkjg==$Glv0dBpBNPfZlLQ2/mZ+phZTB5Fi+8CWdYuW0kceR38=', N'7d51b2432bd75326960fde9c8c282595', NULL, NULL, NULL, NULL, NULL, NULL, NULL, CAST(N'2021-10-08T07:33:50.977' AS DateTime), 0, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, N'', NULL, N'Business', NULL, 0, NULL, 0, 0, 0, 1, CAST(N'2017-05-02T07:11:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2021-10-08T07:33:50.977' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BaseUserLogon] ([Id], [UserId], [UserPassword], [OpenId], [AllowStartTime], [AllowEndTime], [LockStartTime], [LockEndTime], [FirstVisitTime], [PreviousVisitTime], [LastVisitTime], [ChangePasswordTime], [LogonCount], [ConcurrentUser], [ShowCount], [PasswordErrorCount], [UserOnline], [CheckIpAddress], [VerificationCode], [IpAddress], [MacAddress], [Question], [AnswerQuestion], [Salt], [OpenIdTimeoutTime], [SystemCode], [IpAddressName], [PasswordStrength], [ComputerName], [NeedModifyPassword], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (191, 191, N'pbkdf2$100000$GXpBgH1LV7SP9sJMbzbE8Q==$o5SvAtTzVIHQCz7ijceYtZadSwSLza0RaPfeqmvUjVQ=', N'fc3fd344314f5ae89b5c69757d1dd028', NULL, NULL, NULL, NULL, NULL, NULL, NULL, CAST(N'2018-08-14T22:02:00.000' AS DateTime), 0, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, N'', NULL, N'Business', NULL, 0, NULL, 0, 0, 0, 1, CAST(N'2018-08-04T15:53:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2018-08-14T22:02:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BaseUserLogon] ([Id], [UserId], [UserPassword], [OpenId], [AllowStartTime], [AllowEndTime], [LockStartTime], [LockEndTime], [FirstVisitTime], [PreviousVisitTime], [LastVisitTime], [ChangePasswordTime], [LogonCount], [ConcurrentUser], [ShowCount], [PasswordErrorCount], [UserOnline], [CheckIpAddress], [VerificationCode], [IpAddress], [MacAddress], [Question], [AnswerQuestion], [Salt], [OpenIdTimeoutTime], [SystemCode], [IpAddressName], [PasswordStrength], [ComputerName], [NeedModifyPassword], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (192, 192, N'pbkdf2$100000$/7zSkrQTXAWwbdoASdRrYw==$wdUoJCTIzeHGU7hQ0PfqbRB4n42dndtgItYHArtGgAU=', N'706f254b32e05e1789b4f922df7bd90e', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, N'', NULL, N'Business', NULL, 0, NULL, 0, 0, 0, 1, CAST(N'2018-08-14T22:44:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2018-08-14T22:44:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BaseUserLogon] ([Id], [UserId], [UserPassword], [OpenId], [AllowStartTime], [AllowEndTime], [LockStartTime], [LockEndTime], [FirstVisitTime], [PreviousVisitTime], [LastVisitTime], [ChangePasswordTime], [LogonCount], [ConcurrentUser], [ShowCount], [PasswordErrorCount], [UserOnline], [CheckIpAddress], [VerificationCode], [IpAddress], [MacAddress], [Question], [AnswerQuestion], [Salt], [OpenIdTimeoutTime], [SystemCode], [IpAddressName], [PasswordStrength], [ComputerName], [NeedModifyPassword], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (193, 193, N'pbkdf2$100000$YOrnXNggUKKw9brm8IhGtw==$if3icuF2KDMzMs3kuTk1WlaMbaHMuDAHTmG5+lNcb7c=', N'741c61716cb15586a687bf12eeb91c93', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, N'', NULL, N'Business', NULL, 0, NULL, 0, 0, 0, 1, CAST(N'2020-11-25T09:23:08.157' AS DateTime), 0, NULL, N'haiga', NULL, CAST(N'2020-12-03T15:10:05.817' AS DateTime), 121, NULL, N'超级管理员', NULL)
SET IDENTITY_INSERT [dbo].[BaseUserLogon] OFF
GO
SET IDENTITY_INSERT [dbo].[BaseUserOrganization] ON 

INSERT [dbo].[BaseUserOrganization] ([Id], [UserId], [CompanyId], [SubCompanyId], [DepartmentId], [SubDepartmentId], [WorkgroupId], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (1, 193, 1, 2, 3, 0, 0, N'', 10000000, 1, 0, CAST(N'2022-01-17T10:22:43.460' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-17T10:45:31.847' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BaseUserOrganization] ([Id], [UserId], [CompanyId], [SubCompanyId], [DepartmentId], [SubDepartmentId], [WorkgroupId], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (2, 193, 1, 2, 3, 0, 0, N'', 10000001, 0, 1, CAST(N'2022-01-17T10:46:00.920' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-17T10:46:00.920' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
SET IDENTITY_INSERT [dbo].[BaseUserOrganization] OFF
GO
SET IDENTITY_INSERT [dbo].[BaseUserRole] ON 

INSERT [dbo].[BaseUserRole] ([Id], [SystemCode], [UserId], [RoleId], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateBy], [UpdateUserName], [UpdateIp]) VALUES (1, N'Base', 0, 10, N'', 10000017, 0, 1, CAST(N'2022-10-24T13:50:41.687' AS DateTime), 0, N'', N'', N'127.0.0.1', CAST(N'2022-10-24T13:50:53.293' AS DateTime), 0, N'', N'', N'127.0.0.1')
SET IDENTITY_INSERT [dbo].[BaseUserRole] OFF
GO
SET IDENTITY_INSERT [dbo].[BusinessModule] ON 

INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (1, N'Business', 0, N'DotNet.Base', N'综合业务管理系统', N'System', NULL, NULL, NULL, N'', N'', N'', N'', NULL, 1, 1, 1, 1, 1, 1, 0, NULL, NULL, 0, N'', 10006422, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (2, N'Business', 1, N'BaseDefault', N'权限管理', N'System', N'/skin/default/nav/permission.png', N'', N'', N'Modules/Base/Default.aspx', N'fraContent', N'', N'', NULL, 1, 0, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990000, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2018-07-17T11:14:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (3, N'Business', 2, N'BaseUser', N'用户管理', N'System', N'', N'', N'', N'', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990010, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-19T15:18:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (4, N'Business', 3, N'BaseUserAdmin', N'用户管理', N'System', N'', N'', N'', N'Modules/Base/BaseUser/BaseUserAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990011, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-19T15:18:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (5, N'Business', 3, N'BaseLogonLogAdmin', N'登录日志', N'System', N'', N'', N'', N'Modules/Base/BaseLogonLog/BaseLogonLogAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990012, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-22T11:04:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (6, N'Business', 3, N'BaseUserContactAdmin', N'用户联系信息', N'System', N'', N'', N'', N'Modules/Base/BaseUserContact/BaseUserContactAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990013, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (7, N'Business', 3, N'BaseUserLogonAdmin', N'用户登录信息', N'System', N'', NULL, NULL, N'Modules/Base/BaseUserLogon/BaseUserLogonAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 10006733, 0, 1, CAST(N'2017-02-08T15:51:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2017-02-08T15:51:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (8, N'Business', 2, N'BaseRole', N'角色管理', N'System', N'', N'', N'', N'', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990020, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-19T15:19:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (9, N'Business', 8, N'BaseRoleAdmin', N'角色管理', N'System', N'', N'', N'', N'Modules/Base/BaseRole/BaseRoleAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990021, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-19T15:19:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (10, N'Business', 2, N'BaseModule', N'菜单模块管理', N'System', N'', N'', N'', N'', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990030, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-19T15:20:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (11, N'Business', 10, N'BaseModuleAdmin', N'菜单模块管理', N'System', N'', N'', N'', N'Modules/Base/BaseModule/BaseModuleAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990031, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-19T15:19:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (12, N'Business', 2, N'BaseOrganization', N'组织机构管理', N'System', N'', N'', N'', N'', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990040, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-20T17:05:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (13, N'Business', 12, N'BaseOrganizationAdmin', N'组织机构管理', N'System', N'', N'', N'', N'Modules/Base/BaseOrganization/BaseOrganizationAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990041, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-20T17:05:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (14, N'Business', 2, N'BaseLog', N'日志管理', N'System', N'', N'', N'', N'', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990050, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-23T11:25:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (15, N'Business', 14, N'BaseExceptionAdmin', N'异常日志', N'System', N'', N'', N'', N'Modules/Base/BaseException/BaseExceptionAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990051, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-12-21T19:54:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (16, N'Business', 14, N'BaseDatabaseTableSpaceAdmin', N'数据库表空间', N'System', N'', N'', N'', N'Modules/Base/BaseDatabase/TableSpaceAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990052, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2020-06-04T17:37:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (17, N'Business', 14, N'BaseUploadLogAdmin', N'上传日志', N'System', N'', N'', N'', N'Modules/Base/BaseUploadLog/BaseUploadLogAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990053, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-23T11:40:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (18, N'Business', 14, N'BaseChangeLogAdmin', N'变更日志', N'System', N'', N'', N'', N'Modules/Base/BaseChangeLog/BaseChangeLogAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990054, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-23T11:40:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (19, N'Business', 14, N'BaseMessageFailedAdmin', N'失败消息', N'System', N'', NULL, NULL, N'Modules/Base/BaseMessageFailed/BaseMessageFailedAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 10006729, 0, 1, CAST(N'2016-12-20T10:30:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-12-20T10:30:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (20, N'Business', 14, N'BaseMessageQueueAdmin', N'消息队列', N'System', N'', NULL, NULL, N'Modules/Base/BaseMessageQueue/BaseMessageQueueAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 10006730, 0, 1, CAST(N'2016-12-20T10:30:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-12-20T10:30:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (21, N'Business', 14, N'BaseMessageSucceedAdmin', N'成功消息', N'System', N'', NULL, NULL, N'Modules/Base/BaseMessageSucceed/BaseMessageSucceedAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 10006731, 0, 1, CAST(N'2016-12-20T10:31:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-12-20T10:31:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (22, N'Business', 2, N'BaseParamater', N'参数管理', N'System', N'', N'', N'', N'', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990060, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-23T11:25:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (23, N'Business', 22, N'BaseCacheAdmin', N'缓存管理', N'System', N'', N'', N'', N'Modules/Base/BaseCache/Default.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990061, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-23T11:40:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (24, N'Business', 22, N'BaseDictionaryAdmin', N'字典选项', N'System', N'', N'', N'', N'Modules/Base/BaseDictionary/BaseDictionaryAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990062, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-23T11:40:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (25, N'Business', 1, N'MetadataManagement', N'元数据', N'Application', N'', NULL, NULL, N'Guide.aspx', N'fraContent', N'', N'', NULL, 1, 0, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 10000000, 0, 1, CAST(N'2015-09-20T16:26:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2020-12-20T18:52:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (26, N'Business', 25, N'MetadataAdmin', N'元数据管理', N'Application', N'', NULL, NULL, N'', N'fraContent', N'', N'', NULL, 1, 1, 0, 0, 1, 1, 0, NULL, NULL, 0, N'', 10000012, 0, 1, CAST(N'2016-08-23T11:19:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2020-12-23T17:03:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (27, N'Business', 26, N'MetadataProjectAdmin', N'所有项目', N'Application', N'', NULL, NULL, N'Modules/WangCaiMa/MetadataProject/MetadataProjectAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 0, 0, 1, 1, 1, NULL, NULL, 0, N'', 10000011, 0, 1, CAST(N'2016-08-23T11:19:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2020-11-17T13:39:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (28, N'Business', 22, N'BaseDictionaryAdmin', N'字典管理', N'System', N'', N'', N'', N'Modules/Base/BaseDictionary/BaseDictionaryAdmin.aspx', N'fraContent', N'', N'', NULL, 1, 1, 1, 0, 1, 1, 0, NULL, NULL, 0, N'', 9990062, 0, 1, CAST(N'2013-09-28T16:33:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL, CAST(N'2016-09-23T11:40:00.000' AS DateTime), 121, N'Administrator', N'超级管理员', NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (29, N'Business', 0, N'ApplicationAsset.Add', N'旺财IT资产管理系统应用资产.新增', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.237' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.237' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (30, N'Business', 0, N'ApplicationAsset.Edit', N'旺财IT资产管理系统应用资产.编辑', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (31, N'Business', 0, N'ApplicationAsset.Update', N'旺财IT资产管理系统应用资产.编辑/修改', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (32, N'Business', 0, N'ApplicationAsset.Delete', N'旺财IT资产管理系统应用资产.删除', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (33, N'Business', 0, N'ApplicationAsset.UndoDelete', N'旺财IT资产管理系统应用资产.撤销删除', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (34, N'Business', 0, N'ApplicationAsset.Enable', N'旺财IT资产管理系统应用资产.启用', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (35, N'Business', 0, N'ApplicationAsset.Disable', N'旺财IT资产管理系统应用资产.禁用', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (36, N'Business', 0, N'ApplicationAsset.List', N'旺财IT资产管理系统应用资产.列表', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (37, N'Business', 0, N'ApplicationAsset.View', N'旺财IT资产管理系统应用资产.查看', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (38, N'Business', 0, N'ApplicationAsset.Import', N'旺财IT资产管理系统应用资产.导入', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (39, N'Business', 0, N'ApplicationAsset.Export', N'旺财IT资产管理系统应用资产.导出', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (40, N'Business', 0, N'DatabaseAsset.Add', N'旺财IT资产管理系统数据库资产.新增', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (41, N'Business', 0, N'DatabaseAsset.Edit', N'旺财IT资产管理系统数据库资产.编辑', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (42, N'Business', 0, N'DatabaseAsset.Update', N'旺财IT资产管理系统数据库资产.编辑/修改', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (43, N'Business', 0, N'DatabaseAsset.Delete', N'旺财IT资产管理系统数据库资产.删除', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.240' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (44, N'Business', 0, N'DatabaseAsset.UndoDelete', N'旺财IT资产管理系统数据库资产.撤销删除', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.243' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.243' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (45, N'Business', 0, N'DatabaseAsset.Enable', N'旺财IT资产管理系统数据库资产.启用', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.243' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.243' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (46, N'Business', 0, N'DatabaseAsset.Disable', N'旺财IT资产管理系统数据库资产.禁用', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.243' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.243' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (47, N'Business', 0, N'DatabaseAsset.List', N'旺财IT资产管理系统数据库资产.列表', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.243' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.243' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (48, N'Business', 0, N'DatabaseAsset.View', N'旺财IT资产管理系统数据库资产.查看', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.243' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.243' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (49, N'Business', 0, N'DatabaseAsset.Import', N'旺财IT资产管理系统数据库资产.导入', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.243' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.243' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (50, N'Business', 0, N'DatabaseAsset.Export', N'旺财IT资产管理系统数据库资产.导出', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.243' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.243' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (51, N'Business', 0, N'DomainAsset.Add', N'旺财IT资产管理系统域名资产.新增', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.243' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.243' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (52, N'Business', 0, N'DomainAsset.Edit', N'旺财IT资产管理系统域名资产.编辑', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.243' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.243' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (53, N'Business', 0, N'DomainAsset.Update', N'旺财IT资产管理系统域名资产.编辑/修改', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.243' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.243' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (54, N'Business', 0, N'DomainAsset.Delete', N'旺财IT资产管理系统域名资产.删除', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.243' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.243' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (55, N'Business', 0, N'DomainAsset.UndoDelete', N'旺财IT资产管理系统域名资产.撤销删除', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (56, N'Business', 0, N'DomainAsset.Enable', N'旺财IT资产管理系统域名资产.启用', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (57, N'Business', 0, N'DomainAsset.Disable', N'旺财IT资产管理系统域名资产.禁用', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (58, N'Business', 0, N'DomainAsset.List', N'旺财IT资产管理系统域名资产.列表', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (59, N'Business', 0, N'DomainAsset.View', N'旺财IT资产管理系统域名资产.查看', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (60, N'Business', 0, N'DomainAsset.Import', N'旺财IT资产管理系统域名资产.导入', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (61, N'Business', 0, N'DomainAsset.Export', N'旺财IT资产管理系统域名资产.导出', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (62, N'Business', 0, N'HardwareAsset.Add', N'旺财IT资产管理系统硬件资产.新增', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (63, N'Business', 0, N'HardwareAsset.Edit', N'旺财IT资产管理系统硬件资产.编辑', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (64, N'Business', 0, N'HardwareAsset.Update', N'旺财IT资产管理系统硬件资产.编辑/修改', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (65, N'Business', 0, N'HardwareAsset.Delete', N'旺财IT资产管理系统硬件资产.删除', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (66, N'Business', 0, N'HardwareAsset.UndoDelete', N'旺财IT资产管理系统硬件资产.撤销删除', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (67, N'Business', 0, N'HardwareAsset.Enable', N'旺财IT资产管理系统硬件资产.启用', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.247' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (68, N'Business', 0, N'HardwareAsset.Disable', N'旺财IT资产管理系统硬件资产.禁用', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (69, N'Business', 0, N'HardwareAsset.List', N'旺财IT资产管理系统硬件资产.列表', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (70, N'Business', 0, N'HardwareAsset.View', N'旺财IT资产管理系统硬件资产.查看', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (71, N'Business', 0, N'HardwareAsset.Import', N'旺财IT资产管理系统硬件资产.导入', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (72, N'Business', 0, N'HardwareAsset.Export', N'旺财IT资产管理系统硬件资产.导出', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (73, N'Business', 0, N'HardwareAssetChangeLog.Add', N'旺财IT资产管理系统硬件资产更改日志.新增', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (74, N'Business', 0, N'HardwareAssetChangeLog.Edit', N'旺财IT资产管理系统硬件资产更改日志.编辑', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (75, N'Business', 0, N'HardwareAssetChangeLog.Update', N'旺财IT资产管理系统硬件资产更改日志.编辑/修改', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (76, N'Business', 0, N'HardwareAssetChangeLog.Delete', N'旺财IT资产管理系统硬件资产更改日志.删除', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (77, N'Business', 0, N'HardwareAssetChangeLog.UndoDelete', N'旺财IT资产管理系统硬件资产更改日志.撤销删除', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (78, N'Business', 0, N'HardwareAssetChangeLog.Enable', N'旺财IT资产管理系统硬件资产更改日志.启用', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (79, N'Business', 0, N'HardwareAssetChangeLog.Disable', N'旺财IT资产管理系统硬件资产更改日志.禁用', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (80, N'Business', 0, N'HardwareAssetChangeLog.List', N'旺财IT资产管理系统硬件资产更改日志.列表', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (81, N'Business', 0, N'HardwareAssetChangeLog.View', N'旺财IT资产管理系统硬件资产更改日志.查看', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (82, N'Business', 0, N'HardwareAssetChangeLog.Import', N'旺财IT资产管理系统硬件资产更改日志.导入', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.250' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (83, N'Business', 0, N'HardwareAssetChangeLog.Export', N'旺财IT资产管理系统硬件资产更改日志.导出', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.253' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.253' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (84, N'Business', 0, N'HardwareAssetMaintenance.Add', N'旺财IT资产管理系统硬件资产维护日志.新增', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.253' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.253' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (85, N'Business', 0, N'HardwareAssetMaintenance.Edit', N'旺财IT资产管理系统硬件资产维护日志.编辑', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.253' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.253' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (86, N'Business', 0, N'HardwareAssetMaintenance.Update', N'旺财IT资产管理系统硬件资产维护日志.编辑/修改', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.253' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.253' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (87, N'Business', 0, N'HardwareAssetMaintenance.Delete', N'旺财IT资产管理系统硬件资产维护日志.删除', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.253' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.253' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (88, N'Business', 0, N'HardwareAssetMaintenance.UndoDelete', N'旺财IT资产管理系统硬件资产维护日志.撤销删除', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.253' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.253' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (89, N'Business', 0, N'HardwareAssetMaintenance.Enable', N'旺财IT资产管理系统硬件资产维护日志.启用', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.253' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.253' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (90, N'Business', 0, N'HardwareAssetMaintenance.Disable', N'旺财IT资产管理系统硬件资产维护日志.禁用', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.253' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.253' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (91, N'Business', 0, N'HardwareAssetMaintenance.List', N'旺财IT资产管理系统硬件资产维护日志.列表', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.253' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.253' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (92, N'Business', 0, N'HardwareAssetMaintenance.View', N'旺财IT资产管理系统硬件资产维护日志.查看', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.253' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.253' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (93, N'Business', 0, N'HardwareAssetMaintenance.Import', N'旺财IT资产管理系统硬件资产维护日志.导入', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.257' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.257' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (94, N'Business', 0, N'HardwareAssetMaintenance.Export', N'旺财IT资产管理系统硬件资产维护日志.导出', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.257' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.257' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (95, N'Business', 0, N'HardwareAssetType.Add', N'旺财IT资产管理系统硬件资产类别.新增', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.257' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.257' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (96, N'Business', 0, N'HardwareAssetType.Edit', N'旺财IT资产管理系统硬件资产类别.编辑', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.257' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.257' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (97, N'Business', 0, N'HardwareAssetType.Update', N'旺财IT资产管理系统硬件资产类别.编辑/修改', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.257' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.257' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (98, N'Business', 0, N'HardwareAssetType.Delete', N'旺财IT资产管理系统硬件资产类别.删除', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.257' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.257' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (99, N'Business', 0, N'HardwareAssetType.UndoDelete', N'旺财IT资产管理系统硬件资产类别.撤销删除', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.257' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.257' AS DateTime), 0, NULL, NULL, NULL)
GO
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (100, N'Business', 0, N'HardwareAssetType.Enable', N'旺财IT资产管理系统硬件资产类别.启用', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.257' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.257' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (101, N'Business', 0, N'HardwareAssetType.Disable', N'旺财IT资产管理系统硬件资产类别.禁用', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.257' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.257' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (102, N'Business', 0, N'HardwareAssetType.List', N'旺财IT资产管理系统硬件资产类别.列表', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.257' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.257' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (103, N'Business', 0, N'HardwareAssetType.View', N'旺财IT资产管理系统硬件资产类别.查看', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (104, N'Business', 0, N'HardwareAssetType.Import', N'旺财IT资产管理系统硬件资产类别.导入', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (105, N'Business', 0, N'HardwareAssetType.Export', N'旺财IT资产管理系统硬件资产类别.导出', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (106, N'Business', 0, N'Issue.Add', N'旺财IT资产管理系统IT故障.新增', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (107, N'Business', 0, N'Issue.Edit', N'旺财IT资产管理系统IT故障.编辑', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (108, N'Business', 0, N'Issue.Update', N'旺财IT资产管理系统IT故障.编辑/修改', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (109, N'Business', 0, N'Issue.Delete', N'旺财IT资产管理系统IT故障.删除', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (110, N'Business', 0, N'Issue.UndoDelete', N'旺财IT资产管理系统IT故障.撤销删除', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (111, N'Business', 0, N'Issue.Enable', N'旺财IT资产管理系统IT故障.启用', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (112, N'Business', 0, N'Issue.Disable', N'旺财IT资产管理系统IT故障.禁用', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (113, N'Business', 0, N'Issue.List', N'旺财IT资产管理系统IT故障.列表', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (114, N'Business', 0, N'Issue.View', N'旺财IT资产管理系统IT故障.查看', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.260' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (115, N'Business', 0, N'Issue.Import', N'旺财IT资产管理系统IT故障.导入', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.263' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.263' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (116, N'Business', 0, N'Issue.Export', N'旺财IT资产管理系统IT故障.导出', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.263' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.263' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (117, N'Business', 0, N'IssueCategory.Add', N'旺财IT资产管理系统IT故障类型.新增', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.263' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.263' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (118, N'Business', 0, N'IssueCategory.Edit', N'旺财IT资产管理系统IT故障类型.编辑', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.263' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.263' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (119, N'Business', 0, N'IssueCategory.Update', N'旺财IT资产管理系统IT故障类型.编辑/修改', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.263' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.263' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (120, N'Business', 0, N'IssueCategory.Delete', N'旺财IT资产管理系统IT故障类型.删除', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.263' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.263' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (121, N'Business', 0, N'IssueCategory.UndoDelete', N'旺财IT资产管理系统IT故障类型.撤销删除', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.263' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.263' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (122, N'Business', 0, N'IssueCategory.Enable', N'旺财IT资产管理系统IT故障类型.启用', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.263' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.263' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (123, N'Business', 0, N'IssueCategory.Disable', N'旺财IT资产管理系统IT故障类型.禁用', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.263' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.263' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (124, N'Business', 0, N'IssueCategory.List', N'旺财IT资产管理系统IT故障类型.列表', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.263' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.263' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (125, N'Business', 0, N'IssueCategory.View', N'旺财IT资产管理系统IT故障类型.查看', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.267' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.267' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (126, N'Business', 0, N'IssueCategory.Import', N'旺财IT资产管理系统IT故障类型.导入', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.267' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.267' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (127, N'Business', 0, N'IssueCategory.Export', N'旺财IT资产管理系统IT故障类型.导出', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.267' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.267' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (128, N'Business', 0, N'ServerAsset.Add', N'旺财IT资产管理系统服务器资产.新增', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.267' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.267' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (129, N'Business', 0, N'ServerAsset.Edit', N'旺财IT资产管理系统服务器资产.编辑', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.267' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.267' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (130, N'Business', 0, N'ServerAsset.Update', N'旺财IT资产管理系统服务器资产.编辑/修改', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.267' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.267' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (131, N'Business', 0, N'ServerAsset.Delete', N'旺财IT资产管理系统服务器资产.删除', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.267' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.267' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (132, N'Business', 0, N'ServerAsset.UndoDelete', N'旺财IT资产管理系统服务器资产.撤销删除', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.267' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.267' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (133, N'Business', 0, N'ServerAsset.Enable', N'旺财IT资产管理系统服务器资产.启用', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.270' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (134, N'Business', 0, N'ServerAsset.Disable', N'旺财IT资产管理系统服务器资产.禁用', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.270' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (135, N'Business', 0, N'ServerAsset.List', N'旺财IT资产管理系统服务器资产.列表', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.270' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (136, N'Business', 0, N'ServerAsset.View', N'旺财IT资产管理系统服务器资产.查看', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.270' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (137, N'Business', 0, N'ServerAsset.Import', N'旺财IT资产管理系统服务器资产.导入', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.270' AS DateTime), 0, NULL, NULL, NULL)
INSERT [dbo].[BusinessModule] ([Id], [SystemCode], [ParentId], [Code], [Name], [CategoryCode], [ImageUrl], [ImageIndex], [SelectedImageIndex], [NavigateUrl], [Target], [FormName], [AssemblyName], [PermissionScopeTables], [IsMenu], [IsPublic], [IsExpand], [IsScope], [IsVisible], [AllowEdit], [AllowDelete], [LastCall], [WebBrowser], [AuthorizedDays], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (138, N'Business', 0, N'ServerAsset.Export', N'旺财IT资产管理系统服务器资产.导出', N'Application', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, 1, NULL, NULL, 0, NULL, 0, 0, 1, CAST(N'2022-06-17T21:32:26.270' AS DateTime), 0, NULL, NULL, NULL, CAST(N'2022-06-17T21:32:26.270' AS DateTime), 0, NULL, NULL, NULL)
SET IDENTITY_INSERT [dbo].[BusinessModule] OFF
GO
SET IDENTITY_INSERT [dbo].[BusinessPermission] ON 

INSERT [dbo].[BusinessPermission] ([Id], [SystemCode], [ResourceCategory], [ResourceId], [PermissionId], [CompanyId], [CompanyName], [PermissionConstraint], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (1, N'Business', N'BusinessRole', N'1', N'10003000', 0, N'', NULL, NULL, 0, 0, 1, CAST(N'2018-08-14T22:01:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2018-08-14T22:01:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BusinessPermission] ([Id], [SystemCode], [ResourceCategory], [ResourceId], [PermissionId], [CompanyId], [CompanyName], [PermissionConstraint], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (2, N'Business', N'BusinessRole', N'2', N'10004000', 0, N'', NULL, NULL, 0, 0, 1, CAST(N'2018-08-14T22:08:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2018-08-14T22:08:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BusinessPermission] ([Id], [SystemCode], [ResourceCategory], [ResourceId], [PermissionId], [CompanyId], [CompanyName], [PermissionConstraint], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (3, N'Business', N'BusinessRole', N'4', N'10005000', 0, N'', NULL, NULL, 0, 0, 1, CAST(N'2018-08-14T22:45:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2018-08-14T22:45:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BusinessPermission] ([Id], [SystemCode], [ResourceCategory], [ResourceId], [PermissionId], [CompanyId], [CompanyName], [PermissionConstraint], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (4, N'Business', N'BusinessRole', N'5', N'10005024', 0, N'', NULL, NULL, 0, 0, 1, CAST(N'2020-12-03T15:12:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2020-12-03T15:12:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BusinessPermission] ([Id], [SystemCode], [ResourceCategory], [ResourceId], [PermissionId], [CompanyId], [CompanyName], [PermissionConstraint], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (5, N'Business', N'BusinessRole', N'5', N'10005023', 0, N'', NULL, NULL, 0, 0, 1, CAST(N'2020-12-03T15:12:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2020-12-03T15:12:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BusinessPermission] ([Id], [SystemCode], [ResourceCategory], [ResourceId], [PermissionId], [CompanyId], [CompanyName], [PermissionConstraint], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (6, N'Business', N'BusinessRole', N'5', N'10005006', 0, N'', NULL, NULL, 0, 0, 1, CAST(N'2020-12-03T15:12:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2020-12-03T15:12:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BusinessPermission] ([Id], [SystemCode], [ResourceCategory], [ResourceId], [PermissionId], [CompanyId], [CompanyName], [PermissionConstraint], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (7, N'Business', N'BusinessRole', N'5', N'10003001', 0, N'', NULL, NULL, 0, 0, 1, CAST(N'2020-12-03T15:12:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2020-12-03T15:12:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BusinessPermission] ([Id], [SystemCode], [ResourceCategory], [ResourceId], [PermissionId], [CompanyId], [CompanyName], [PermissionConstraint], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (8, N'Business', N'BusinessRole', N'5', N'10003000', 0, N'', NULL, NULL, 0, 0, 1, CAST(N'2020-12-03T15:12:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2020-12-03T15:12:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BusinessPermission] ([Id], [SystemCode], [ResourceCategory], [ResourceId], [PermissionId], [CompanyId], [CompanyName], [PermissionConstraint], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (9, N'Business', N'BusinessRole', N'5', N'10005025', 0, N'', NULL, NULL, 0, 0, 1, CAST(N'2020-12-23T17:07:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2020-12-23T17:07:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BusinessPermission] ([Id], [SystemCode], [ResourceCategory], [ResourceId], [PermissionId], [CompanyId], [CompanyName], [PermissionConstraint], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (10, N'Business', N'BaseUser', N'193', N'26', 0, N'', N'', N'', 10000000, 0, 1, CAST(N'2022-01-12T21:34:02.313' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-12T21:34:02.313' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
INSERT [dbo].[BusinessPermission] ([Id], [SystemCode], [ResourceCategory], [ResourceId], [PermissionId], [CompanyId], [CompanyName], [PermissionConstraint], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (13, N'Business', N'BusinessRole', N'5', N'26', 0, N'', N'', N'', 10000003, 0, 1, CAST(N'2022-01-12T21:41:36.953' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-12T22:32:17.387' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
SET IDENTITY_INSERT [dbo].[BusinessPermission] OFF
GO
SET IDENTITY_INSERT [dbo].[BusinessRole] ON 

INSERT [dbo].[BusinessRole] ([Id], [SystemCode], [OrganizationId], [Code], [Name], [CategoryCode], [AllowEdit], [AllowDelete], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (1, N'Business', 0, N'KSKSeqSupplier', N'供应商', N'ApplicationRole', 1, 1, 1, N'供应商', 10000276, 0, 1, CAST(N'2018-08-14T21:05:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2020-12-03T15:02:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BusinessRole] ([Id], [SystemCode], [OrganizationId], [Code], [Name], [CategoryCode], [AllowEdit], [AllowDelete], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (2, N'Business', 0, N'KSKSeqBuyer', N'采购方', N'ApplicationRole', 1, 1, 1, N'采购员', 10000277, 0, 1, CAST(N'2018-08-14T21:06:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2020-12-03T15:02:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BusinessRole] ([Id], [SystemCode], [OrganizationId], [Code], [Name], [CategoryCode], [AllowEdit], [AllowDelete], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (3, N'Business', 0, N'KSKSeqGuest', N'访客', N'ApplicationRole', 1, 1, 1, N'访客', 10000278, 0, 1, CAST(N'2018-08-14T21:06:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2020-12-03T15:09:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BusinessRole] ([Id], [SystemCode], [OrganizationId], [Code], [Name], [CategoryCode], [AllowEdit], [AllowDelete], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (4, N'Business', 0, N'KSKSeqAdmin', N'管理员', N'ApplicationRole', 1, 1, 1, N'管理员', 10000279, 0, 1, CAST(N'2018-08-14T21:07:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2020-12-03T15:09:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BusinessRole] ([Id], [SystemCode], [OrganizationId], [Code], [Name], [CategoryCode], [AllowEdit], [AllowDelete], [IsVisible], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (5, N'Business', 0, N'KSKSeqPicker', N'发料员', N'ApplicationRole', 1, 1, 1, N'发料员', 10000000, 0, 1, CAST(N'2020-12-03T15:02:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2020-12-03T15:02:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
SET IDENTITY_INSERT [dbo].[BusinessRole] OFF
GO
SET IDENTITY_INSERT [dbo].[BusinessUserRole] ON 

INSERT [dbo].[BusinessUserRole] ([Id], [SystemCode], [UserId], [RoleId], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (1, N'Business', 191, 1, NULL, 0, 0, 1, CAST(N'2018-08-14T22:00:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2018-08-14T22:00:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BusinessUserRole] ([Id], [SystemCode], [UserId], [RoleId], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (2, N'Business', 190, 2, NULL, 0, 0, 1, CAST(N'2018-08-14T22:07:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2018-08-14T22:07:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BusinessUserRole] ([Id], [SystemCode], [UserId], [RoleId], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (3, N'Business', 192, 4, NULL, 0, 0, 1, CAST(N'2018-08-14T22:44:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2018-08-14T22:44:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BusinessUserRole] ([Id], [SystemCode], [UserId], [RoleId], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (5, N'Business', 193, 5, NULL, 0, 0, 1, CAST(N'2020-12-03T15:11:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL, CAST(N'2020-12-03T15:11:00.000' AS DateTime), 121, NULL, N'超级管理员', NULL)
INSERT [dbo].[BusinessUserRole] ([Id], [SystemCode], [UserId], [RoleId], [Description], [SortCode], [Deleted], [Enabled], [CreateTime], [CreateUserId], [CreateUserName], [CreateBy], [CreateIp], [UpdateTime], [UpdateUserId], [UpdateUserName], [UpdateBy], [UpdateIp]) VALUES (6, N'Business', 192, 5, N'', 10000000, 0, 1, CAST(N'2022-01-12T22:19:38.463' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1', CAST(N'2022-01-12T22:19:38.463' AS DateTime), 121, N'Administrator', N'超级管理员', N'::1')
SET IDENTITY_INSERT [dbo].[BusinessUserRole] OFF
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseCalendar]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseCalendar]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseCalendar]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseCalendar]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseCalendar]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseCalendar]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseCalendar]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [DictionaryId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [DictionaryId] ON [dbo].[BaseDictionaryItem]
(
	[DictionaryId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [Language]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Language] ON [dbo].[BaseDictionaryItem]
(
	[Language] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [ParentId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [ParentId] ON [dbo].[BaseDictionaryItem]
(
	[ParentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseException]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseException]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseException]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseException]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseException]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseException]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseException]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseLog]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseLog]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseLog]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseLog]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseLog]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseLog]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseLog]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseLogonLog]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseLogonLog]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseLogonLog]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseLogonLog]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseLogonLog]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseLogonLog]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseLogonLog]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseMessageFailed]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseMessageFailed]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseMessageFailed]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseMessageFailed]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseMessageFailed]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseMessageFailed]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseMessageFailed]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseMessageQueue]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseMessageQueue]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseMessageQueue]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseMessageQueue]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseMessageQueue]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseMessageQueue]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseMessageQueue]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseMessageSucceed]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseMessageSucceed]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseMessageSucceed]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseMessageSucceed]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseMessageSucceed]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseMessageSucceed]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseMessageSucceed]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseModule]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseModule]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseModule]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseModule]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseModule]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseModule]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseModule]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseOrganization]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseOrganization]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseOrganization]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseOrganization]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseOrganization]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseOrganization]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseOrganization]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseOrganizationScope]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseOrganizationScope]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseOrganizationScope]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseOrganizationScope]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseOrganizationScope]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseOrganizationScope]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseOrganizationScope]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseParameter]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseParameter]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseParameter]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseParameter]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseParameter]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseParameter]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseParameter]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BasePermission]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BasePermission]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BasePermission]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BasePermission]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BasePermission]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BasePermission]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BasePermission]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BasePermissionScope]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BasePermissionScope]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BasePermissionScope]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BasePermissionScope]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BasePermissionScope]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BasePermissionScope]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BasePermissionScope]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseRole]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseRole]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseRole]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseRole]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseRole]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseRole]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseRole]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseRoleOrganization]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseRoleOrganization]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseRoleOrganization]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseRoleOrganization]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseRoleOrganization]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseRoleOrganization]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseRoleOrganization]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseSequence]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseSequence]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseSequence]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseSequence]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseSequence]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseSequence]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseSequence]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseStaff]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseStaff]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseStaff]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseStaff]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseStaff]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseStaff]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseStaff]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseUploadLog]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseUploadLog]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseUploadLog]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseUploadLog]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseUploadLog]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseUploadLog]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseUploadLog]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseUser]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseUser]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseUser]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseUser]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseUser]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseUser]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseUser]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseUserContact]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseUserContact]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseUserContact]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseUserContact]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseUserContact]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseUserContact]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseUserContact]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseUserLogon]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseUserLogon]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseUserLogon]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseUserLogon]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseUserLogon]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseUserLogon]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseUserLogon]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseUserOAuth]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseUserOAuth]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseUserOAuth]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseUserOAuth]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseUserOAuth]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseUserOAuth]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseUserOAuth]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseUserOrganization]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseUserOrganization]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseUserOrganization]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseUserOrganization]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseUserOrganization]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseUserOrganization]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseUserOrganization]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BaseUserRole]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BaseUserRole]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BaseUserRole]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BaseUserRole]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BaseUserRole]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BaseUserRole]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BaseUserRole]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BusinessModule]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BusinessModule]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BusinessModule]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BusinessModule]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BusinessModule]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BusinessModule]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BusinessModule]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BusinessPermission]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BusinessPermission]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BusinessPermission]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BusinessPermission]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BusinessPermission]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BusinessPermission]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BusinessPermission]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BusinessRole]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BusinessRole]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BusinessRole]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BusinessRole]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BusinessRole]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BusinessRole]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BusinessRole]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateTime] ON [dbo].[BusinessUserRole]
(
	[CreateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CreateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [CreateUserId] ON [dbo].[BusinessUserRole]
(
	[CreateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Deleted]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Deleted] ON [dbo].[BusinessUserRole]
(
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [Enabled]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [Enabled] ON [dbo].[BusinessUserRole]
(
	[Enabled] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SortCode]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [SortCode] ON [dbo].[BusinessUserRole]
(
	[SortCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateTime]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateTime] ON [dbo].[BusinessUserRole]
(
	[UpdateTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [UpdateUserId]    Script Date: 2026-12-29 13:12:52 ******/
CREATE NONCLUSTERED INDEX [UpdateUserId] ON [dbo].[BusinessUserRole]
(
	[UpdateUserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
ALTER TABLE [dbo].[BaseCalendar] ADD  CONSTRAINT [DF_BaseCalendar_UserCompanyId]  DEFAULT ((0)) FOR [UserCompanyId]
GO
ALTER TABLE [dbo].[BaseCalendar] ADD  CONSTRAINT [DF_BaseCalendar_UserSubCompanyId]  DEFAULT ((0)) FOR [UserSubCompanyId]
GO
ALTER TABLE [dbo].[BaseCalendar] ADD  CONSTRAINT [DF_BaseCalendar_TransactionDate]  DEFAULT (getdate()) FOR [TransactionDate]
GO
ALTER TABLE [dbo].[BaseCalendar] ADD  CONSTRAINT [DF_BaseCalendar_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseCalendar] ADD  CONSTRAINT [DF_BaseCalendar_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseCalendar] ADD  CONSTRAINT [DF_BaseCalendar_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseCalendar] ADD  CONSTRAINT [DF_BaseCalendar_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseCalendar] ADD  CONSTRAINT [DF_BaseCalendar_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseCalendar] ADD  CONSTRAINT [DF_BaseCalendar_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseCalendar] ADD  CONSTRAINT [DF_BaseCalendar_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseChangeLog] ADD  CONSTRAINT [DF_BaseChangeLog_SystemCode]  DEFAULT (N'Base') FOR [SystemCode]
GO
ALTER TABLE [dbo].[BaseChangeLog] ADD  CONSTRAINT [DF_BaseChangeLog_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseChangeLog] ADD  CONSTRAINT [DF_BaseChangeLog_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseChangeLog] ADD  CONSTRAINT [DF_BaseChangeLog_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseChangeLog] ADD  CONSTRAINT [DF_BaseChangeLog_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseChangeLog] ADD  CONSTRAINT [DF_BaseChangeLog_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseChangeLog] ADD  CONSTRAINT [DF_BaseChangeLog_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseChangeLog] ADD  CONSTRAINT [DF_BaseChangeLog_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseDictionary] ADD  CONSTRAINT [DF_BaseDictionary_TenantId]  DEFAULT ((0)) FOR [TenantId]
GO
ALTER TABLE [dbo].[BaseDictionary] ADD  CONSTRAINT [DF_BaseDictionary_IsTree]  DEFAULT ((0)) FOR [IsTree]
GO
ALTER TABLE [dbo].[BaseDictionary] ADD  CONSTRAINT [DF_BaseDictionary_AllowEdit]  DEFAULT ((1)) FOR [AllowEdit]
GO
ALTER TABLE [dbo].[BaseDictionary] ADD  CONSTRAINT [DF_BaseDictionary_AllowDelete]  DEFAULT ((1)) FOR [AllowDelete]
GO
ALTER TABLE [dbo].[BaseDictionary] ADD  CONSTRAINT [DF_BaseDictionary_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseDictionary] ADD  CONSTRAINT [DF_BaseDictionary_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseDictionary] ADD  CONSTRAINT [DF_BaseDictionary_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseDictionary] ADD  CONSTRAINT [DF_BaseDictionary_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseDictionary] ADD  CONSTRAINT [DF_BaseDictionary_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseDictionary] ADD  CONSTRAINT [DF_BaseDictionary_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseDictionary] ADD  CONSTRAINT [DF_BaseDictionary_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseDictionaryItem] ADD  CONSTRAINT [DF_BaseDictionaryItem_ParentId]  DEFAULT ((0)) FOR [ParentId]
GO
ALTER TABLE [dbo].[BaseDictionaryItem] ADD  CONSTRAINT [DF_BaseDictionaryItem_Language]  DEFAULT (N'global') FOR [Language]
GO
ALTER TABLE [dbo].[BaseDictionaryItem] ADD  CONSTRAINT [DF_BaseDictionaryItem_AllowEdit]  DEFAULT ((1)) FOR [AllowEdit]
GO
ALTER TABLE [dbo].[BaseDictionaryItem] ADD  CONSTRAINT [DF_BaseDictionaryItem_AllowDelete]  DEFAULT ((1)) FOR [AllowDelete]
GO
ALTER TABLE [dbo].[BaseDictionaryItem] ADD  CONSTRAINT [DF_BaseDictionaryItem_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseDictionaryItem] ADD  CONSTRAINT [DF_BaseDictionaryItem_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseDictionaryItem] ADD  CONSTRAINT [DF_BaseDictionaryItem_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseDictionaryItem] ADD  CONSTRAINT [DF_BaseDictionaryItem_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseDictionaryItem] ADD  CONSTRAINT [DF_BaseDictionaryItem_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseDictionaryItem] ADD  CONSTRAINT [DF_BaseDictionaryItem_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseDictionaryItem] ADD  CONSTRAINT [DF_BaseDictionaryItem_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseException] ADD  CONSTRAINT [DF_BaseException_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseException] ADD  CONSTRAINT [DF_BaseException_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseException] ADD  CONSTRAINT [DF_BaseException_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseException] ADD  CONSTRAINT [DF_BaseException_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseException] ADD  CONSTRAINT [DF_BaseException_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseException] ADD  CONSTRAINT [DF_BaseException_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseException] ADD  CONSTRAINT [DF_BaseException_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseLog] ADD  CONSTRAINT [DF_BaseLog_CompanyId]  DEFAULT ((0)) FOR [CompanyId]
GO
ALTER TABLE [dbo].[BaseLog] ADD  CONSTRAINT [DF_BaseLog_UserId]  DEFAULT ((0)) FOR [UserId]
GO
ALTER TABLE [dbo].[BaseLog] ADD  CONSTRAINT [DF_BaseLog_ElapsedTicks]  DEFAULT ((0)) FOR [ElapsedTicks]
GO
ALTER TABLE [dbo].[BaseLog] ADD  CONSTRAINT [DF_BaseLog_StartTime]  DEFAULT (getdate()) FOR [StartTime]
GO
ALTER TABLE [dbo].[BaseLog] ADD  CONSTRAINT [DF_BaseLog_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseLog] ADD  CONSTRAINT [DF_BaseLog_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseLog] ADD  CONSTRAINT [DF_BaseLog_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseLog] ADD  CONSTRAINT [DF_BaseLog_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseLog] ADD  CONSTRAINT [DF_BaseLog_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseLog] ADD  CONSTRAINT [DF_BaseLog_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseLog] ADD  CONSTRAINT [DF_BaseLog_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseLogonLog] ADD  CONSTRAINT [DF_BaseLogonLog_UserId]  DEFAULT ((0)) FOR [UserId]
GO
ALTER TABLE [dbo].[BaseLogonLog] ADD  CONSTRAINT [DF_BaseLogonLog_CompanyId]  DEFAULT ((0)) FOR [CompanyId]
GO
ALTER TABLE [dbo].[BaseLogonLog] ADD  CONSTRAINT [DF_BaseLogonLog_ElapsedTicks]  DEFAULT ((0)) FOR [ElapsedTicks]
GO
ALTER TABLE [dbo].[BaseLogonLog] ADD  CONSTRAINT [DF_BaseLogonLog_Result]  DEFAULT ((0)) FOR [Result]
GO
ALTER TABLE [dbo].[BaseLogonLog] ADD  CONSTRAINT [DF_BaseLogonLog_OperationType]  DEFAULT ((1)) FOR [OperationType]
GO
ALTER TABLE [dbo].[BaseLogonLog] ADD  CONSTRAINT [DF_BaseLogonLog_LogLevel]  DEFAULT ((0)) FOR [LogLevel]
GO
ALTER TABLE [dbo].[BaseLogonLog] ADD  CONSTRAINT [DF_BaseLogonLog_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseLogonLog] ADD  CONSTRAINT [DF_BaseLogonLog_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseLogonLog] ADD  CONSTRAINT [DF_BaseLogonLog_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseLogonLog] ADD  CONSTRAINT [DF_BaseLogonLog_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseLogonLog] ADD  CONSTRAINT [DF_BaseLogonLog_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseLogonLog] ADD  CONSTRAINT [DF_BaseLogonLog_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseLogonLog] ADD  CONSTRAINT [DF_BaseLogonLog_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseMessageFailed] ADD  CONSTRAINT [DF_BaseMessageFailed_UserCompanyId]  DEFAULT ((0)) FOR [UserCompanyId]
GO
ALTER TABLE [dbo].[BaseMessageFailed] ADD  CONSTRAINT [DF_BaseMessageFailed_UserSubCompanyId]  DEFAULT ((0)) FOR [UserSubCompanyId]
GO
ALTER TABLE [dbo].[BaseMessageFailed] ADD  CONSTRAINT [DF_BaseMessageFailed_MessageType]  DEFAULT (N'Email') FOR [MessageType]
GO
ALTER TABLE [dbo].[BaseMessageFailed] ADD  CONSTRAINT [DF_BaseMessageFailed_FailCount]  DEFAULT ((0)) FOR [FailCount]
GO
ALTER TABLE [dbo].[BaseMessageFailed] ADD  CONSTRAINT [DF_BaseMessageFailed_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseMessageFailed] ADD  CONSTRAINT [DF_BaseMessageFailed_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseMessageFailed] ADD  CONSTRAINT [DF_BaseMessageFailed_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseMessageFailed] ADD  CONSTRAINT [DF_BaseMessageFailed_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseMessageFailed] ADD  CONSTRAINT [DF_BaseMessageFailed_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseMessageFailed] ADD  CONSTRAINT [DF_BaseMessageFailed_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseMessageFailed] ADD  CONSTRAINT [DF_BaseMessageFailed_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseMessageQueue] ADD  CONSTRAINT [DF_BaseMessageQueue_UserCompanyId]  DEFAULT ((0)) FOR [UserCompanyId]
GO
ALTER TABLE [dbo].[BaseMessageQueue] ADD  CONSTRAINT [DF_BaseMessageQueue_UserSubCompanyId]  DEFAULT ((0)) FOR [UserSubCompanyId]
GO
ALTER TABLE [dbo].[BaseMessageQueue] ADD  CONSTRAINT [DF_BaseMessageQueue_MessageType]  DEFAULT (N'Email') FOR [MessageType]
GO
ALTER TABLE [dbo].[BaseMessageQueue] ADD  CONSTRAINT [DF_BaseMessageQueue_FailCount]  DEFAULT ((0)) FOR [FailCount]
GO
ALTER TABLE [dbo].[BaseMessageQueue] ADD  CONSTRAINT [DF_BaseMessageQueue_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseMessageQueue] ADD  CONSTRAINT [DF_BaseMessageQueue_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseMessageQueue] ADD  CONSTRAINT [DF_BaseMessageQueue_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseMessageQueue] ADD  CONSTRAINT [DF_BaseMessageQueue_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseMessageQueue] ADD  CONSTRAINT [DF_BaseMessageQueue_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseMessageQueue] ADD  CONSTRAINT [DF_BaseMessageQueue_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseMessageQueue] ADD  CONSTRAINT [DF_BaseMessageQueue_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseMessageSucceed] ADD  CONSTRAINT [DF_BaseMessageSucceed_UserCompanyId]  DEFAULT ((0)) FOR [UserCompanyId]
GO
ALTER TABLE [dbo].[BaseMessageSucceed] ADD  CONSTRAINT [DF_BaseMessageSucceed_UserSubCompanyId]  DEFAULT ((0)) FOR [UserSubCompanyId]
GO
ALTER TABLE [dbo].[BaseMessageSucceed] ADD  CONSTRAINT [DF_BaseMessageSucceed_MessageType]  DEFAULT (N'Email') FOR [MessageType]
GO
ALTER TABLE [dbo].[BaseMessageSucceed] ADD  CONSTRAINT [DF_BaseMessageSucceed_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseMessageSucceed] ADD  CONSTRAINT [DF_BaseMessageSucceed_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseMessageSucceed] ADD  CONSTRAINT [DF_BaseMessageSucceed_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseMessageSucceed] ADD  CONSTRAINT [DF_BaseMessageSucceed_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseMessageSucceed] ADD  CONSTRAINT [DF_BaseMessageSucceed_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseMessageSucceed] ADD  CONSTRAINT [DF_BaseMessageSucceed_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseMessageSucceed] ADD  CONSTRAINT [DF_BaseMessageSucceed_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseModule] ADD  CONSTRAINT [DF_BaseModule_SystemCode]  DEFAULT (N'Base') FOR [SystemCode]
GO
ALTER TABLE [dbo].[BaseModule] ADD  CONSTRAINT [DF_BaseModule_ParentId]  DEFAULT ((0)) FOR [ParentId]
GO
ALTER TABLE [dbo].[BaseModule] ADD  CONSTRAINT [DF_Base_Module_Category]  DEFAULT (N'Application') FOR [CategoryCode]
GO
ALTER TABLE [dbo].[BaseModule] ADD  CONSTRAINT [DF_BaseModule_Target]  DEFAULT (N'fraContent') FOR [Target]
GO
ALTER TABLE [dbo].[BaseModule] ADD  CONSTRAINT [DF_BaseModule_IsMenu]  DEFAULT ((1)) FOR [IsMenu]
GO
ALTER TABLE [dbo].[BaseModule] ADD  CONSTRAINT [DF_Base_Module_IsPublic]  DEFAULT ((0)) FOR [IsPublic]
GO
ALTER TABLE [dbo].[BaseModule] ADD  CONSTRAINT [DF_Base_Module_Expand]  DEFAULT ((1)) FOR [IsExpand]
GO
ALTER TABLE [dbo].[BaseModule] ADD  CONSTRAINT [DF_BaseModule_IsScope]  DEFAULT ((0)) FOR [IsScope]
GO
ALTER TABLE [dbo].[BaseModule] ADD  CONSTRAINT [DF_BaseModule_IsVisible]  DEFAULT ((1)) FOR [IsVisible]
GO
ALTER TABLE [dbo].[BaseModule] ADD  CONSTRAINT [DF_Base_Module_AllowEdit]  DEFAULT ((1)) FOR [AllowEdit]
GO
ALTER TABLE [dbo].[BaseModule] ADD  CONSTRAINT [DF_Base_Module_AllowDelete]  DEFAULT ((1)) FOR [AllowDelete]
GO
ALTER TABLE [dbo].[BaseModule] ADD  CONSTRAINT [DF_BaseModule_AuthorizedDays]  DEFAULT ((0)) FOR [AuthorizedDays]
GO
ALTER TABLE [dbo].[BaseModule] ADD  CONSTRAINT [DF_BaseModule_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseModule] ADD  CONSTRAINT [DF_BaseModule_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseModule] ADD  CONSTRAINT [DF_BaseModule_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseModule] ADD  CONSTRAINT [DF_BaseModule_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseModule] ADD  CONSTRAINT [DF_BaseModule_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseModule] ADD  CONSTRAINT [DF_BaseModule_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseModule] ADD  CONSTRAINT [DF_BaseModule_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseOperationLog] ADD  CONSTRAINT [DF_BaseOperationLog_SystemCode]  DEFAULT (N'Base') FOR [SystemCode]
GO
ALTER TABLE [dbo].[BaseOperationLog] ADD  CONSTRAINT [DF_BaseOperationLog_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseOperationLog] ADD  CONSTRAINT [DF_BaseOperationLog_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseOperationLog] ADD  CONSTRAINT [DF_BaseOperationLog_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseOperationLog] ADD  CONSTRAINT [DF_BaseOperationLog_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseOperationLog] ADD  CONSTRAINT [DF_BaseOperationLog_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseOperationLog] ADD  CONSTRAINT [DF_BaseOperationLog_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseOperationLog] ADD  CONSTRAINT [DF_BaseOperationLog_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseOrganization] ADD  CONSTRAINT [DF_BaseOrganization_ParentId]  DEFAULT ((0)) FOR [ParentId]
GO
ALTER TABLE [dbo].[BaseOrganization] ADD  CONSTRAINT [DF_BaseOrganization_CompanyId]  DEFAULT ((0)) FOR [CompanyId]
GO
ALTER TABLE [dbo].[BaseOrganization] ADD  CONSTRAINT [DF_BaseOrganization_ContainChildNodes]  DEFAULT ((0)) FOR [ContainChildNodes]
GO
ALTER TABLE [dbo].[BaseOrganization] ADD  CONSTRAINT [DF_Base_Organization_IsInnerOrganization]  DEFAULT ((1)) FOR [IsInnerOrganization]
GO
ALTER TABLE [dbo].[BaseOrganization] ADD  CONSTRAINT [DF_BaseOrganization_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseOrganization] ADD  CONSTRAINT [DF_BaseOrganization_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseOrganization] ADD  CONSTRAINT [DF_BaseOrganization_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseOrganization] ADD  CONSTRAINT [DF_BaseOrganization_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseOrganization] ADD  CONSTRAINT [DF_BaseOrganization_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseOrganization] ADD  CONSTRAINT [DF_BaseOrganization_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseOrganization] ADD  CONSTRAINT [DF_BaseOrganization_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseOrganizationScope] ADD  CONSTRAINT [DF_BaseOrganizationScope_SystemCode]  DEFAULT (N'Base') FOR [SystemCode]
GO
ALTER TABLE [dbo].[BaseOrganizationScope] ADD  CONSTRAINT [DF_BaseOrganizationScope_User]  DEFAULT ((1)) FOR [OnlyOwnData]
GO
ALTER TABLE [dbo].[BaseOrganizationScope] ADD  CONSTRAINT [DF_BaseOrganizationScope_NotAllowed]  DEFAULT ((0)) FOR [NotAllowed]
GO
ALTER TABLE [dbo].[BaseOrganizationScope] ADD  CONSTRAINT [DF_BaseOrganizationScope_ByDetails]  DEFAULT ((0)) FOR [ByDetails]
GO
ALTER TABLE [dbo].[BaseOrganizationScope] ADD  CONSTRAINT [DF_BaseOrganizationScope_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseOrganizationScope] ADD  CONSTRAINT [DF_BaseOrganizationScope_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseOrganizationScope] ADD  CONSTRAINT [DF_BaseOrganizationScope_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseOrganizationScope] ADD  CONSTRAINT [DF_BaseOrganizationScope_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseOrganizationScope] ADD  CONSTRAINT [DF_BaseOrganizationScope_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseOrganizationScope] ADD  CONSTRAINT [DF_BaseOrganizationScope_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseOrganizationScope] ADD  CONSTRAINT [DF_BaseOrganizationScope_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseParameter] ADD  CONSTRAINT [DF_BaseParameter_SystemCode]  DEFAULT (N'Base') FOR [SystemCode]
GO
ALTER TABLE [dbo].[BaseParameter] ADD  CONSTRAINT [DF_BaseParameter_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseParameter] ADD  CONSTRAINT [DF_BaseParameter_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseParameter] ADD  CONSTRAINT [DF_BaseParameter_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseParameter] ADD  CONSTRAINT [DF_BaseParameter_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseParameter] ADD  CONSTRAINT [DF_BaseParameter_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseParameter] ADD  CONSTRAINT [DF_BaseParameter_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseParameter] ADD  CONSTRAINT [DF_BaseParameter_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BasePermission] ADD  CONSTRAINT [DF_BasePermission_SystemCode]  DEFAULT (N'Base') FOR [SystemCode]
GO
ALTER TABLE [dbo].[BasePermission] ADD  CONSTRAINT [DF_BasePermission_CompanyId]  DEFAULT ((0)) FOR [CompanyId]
GO
ALTER TABLE [dbo].[BasePermission] ADD  CONSTRAINT [DF_BasePermission_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BasePermission] ADD  CONSTRAINT [DF_BasePermission_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BasePermission] ADD  CONSTRAINT [DF_BasePermission_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BasePermission] ADD  CONSTRAINT [DF_BasePermission_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BasePermission] ADD  CONSTRAINT [DF_BasePermission_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BasePermission] ADD  CONSTRAINT [DF_BasePermission_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BasePermission] ADD  CONSTRAINT [DF_BasePermission_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BasePermissionScope] ADD  CONSTRAINT [DF_BasePermissionScope_SystemCode]  DEFAULT (N'Base') FOR [SystemCode]
GO
ALTER TABLE [dbo].[BasePermissionScope] ADD  CONSTRAINT [DF_BasePermissionScope_ContainChild]  DEFAULT ((0)) FOR [ContainChild]
GO
ALTER TABLE [dbo].[BasePermissionScope] ADD  CONSTRAINT [DF_BasePermissionScope_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BasePermissionScope] ADD  CONSTRAINT [DF_BasePermissionScope_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BasePermissionScope] ADD  CONSTRAINT [DF_BasePermissionScope_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BasePermissionScope] ADD  CONSTRAINT [DF_BasePermissionScope_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BasePermissionScope] ADD  CONSTRAINT [DF_BasePermissionScope_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BasePermissionScope] ADD  CONSTRAINT [DF_BasePermissionScope_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BasePermissionScope] ADD  CONSTRAINT [DF_BasePermissionScope_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseRole] ADD  CONSTRAINT [DF_BaseRole_SystemCode]  DEFAULT (N'Base') FOR [SystemCode]
GO
ALTER TABLE [dbo].[BaseRole] ADD  CONSTRAINT [DF_BaseRole_OrganizationId]  DEFAULT ((0)) FOR [OrganizationId]
GO
ALTER TABLE [dbo].[BaseRole] ADD  CONSTRAINT [DF_Base_Role_AllowEdit]  DEFAULT ((1)) FOR [AllowEdit]
GO
ALTER TABLE [dbo].[BaseRole] ADD  CONSTRAINT [DF_Base_Role_AllowDelete]  DEFAULT ((1)) FOR [AllowDelete]
GO
ALTER TABLE [dbo].[BaseRole] ADD  CONSTRAINT [DF_Base_Role_IsVisible]  DEFAULT ((1)) FOR [IsVisible]
GO
ALTER TABLE [dbo].[BaseRole] ADD  CONSTRAINT [DF_BaseRole_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseRole] ADD  CONSTRAINT [DF_BaseRole_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseRole] ADD  CONSTRAINT [DF_BaseRole_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseRole] ADD  CONSTRAINT [DF_BaseRole_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseRole] ADD  CONSTRAINT [DF_BaseRole_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseRole] ADD  CONSTRAINT [DF_BaseRole_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseRole] ADD  CONSTRAINT [DF_BaseRole_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseRoleOrganization] ADD  CONSTRAINT [DF_BaseRoleOrganization_SystemCode]  DEFAULT (N'Base') FOR [SystemCode]
GO
ALTER TABLE [dbo].[BaseRoleOrganization] ADD  CONSTRAINT [DF_BaseRoleOrganization_RoleId]  DEFAULT ((0)) FOR [RoleId]
GO
ALTER TABLE [dbo].[BaseRoleOrganization] ADD  CONSTRAINT [DF_BaseRoleOrganization_OrganizationId]  DEFAULT ((0)) FOR [OrganizationId]
GO
ALTER TABLE [dbo].[BaseRoleOrganization] ADD  CONSTRAINT [DF_BaseRoleOrganization_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseRoleOrganization] ADD  CONSTRAINT [DF_BaseRoleOrganization_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseRoleOrganization] ADD  CONSTRAINT [DF_BaseRoleOrganization_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseRoleOrganization] ADD  CONSTRAINT [DF_BaseRoleOrganization_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseRoleOrganization] ADD  CONSTRAINT [DF_BaseRoleOrganization_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseRoleOrganization] ADD  CONSTRAINT [DF_BaseRoleOrganization_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseRoleOrganization] ADD  CONSTRAINT [DF_BaseRoleOrganization_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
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
ALTER TABLE [dbo].[BaseStaff] ADD  CONSTRAINT [DF_BaseStaff_UserId]  DEFAULT ((0)) FOR [UserId]
GO
ALTER TABLE [dbo].[BaseStaff] ADD  CONSTRAINT [DF_BaseStaff_CompanyId]  DEFAULT ((0)) FOR [CompanyId]
GO
ALTER TABLE [dbo].[BaseStaff] ADD  CONSTRAINT [DF_BaseStaff_SubCompanyId]  DEFAULT ((0)) FOR [SubCompanyId]
GO
ALTER TABLE [dbo].[BaseStaff] ADD  CONSTRAINT [DF_BaseStaff_DepartmentId]  DEFAULT ((0)) FOR [DepartmentId]
GO
ALTER TABLE [dbo].[BaseStaff] ADD  CONSTRAINT [DF_BaseStaff_WorkgroupId]  DEFAULT ((0)) FOR [WorkgroupId]
GO
ALTER TABLE [dbo].[BaseStaff] ADD  CONSTRAINT [DF_BaseStaff_DutyId]  DEFAULT ((0)) FOR [DutyId]
GO
ALTER TABLE [dbo].[BaseStaff] ADD  CONSTRAINT [DF_BaseStaff_IsDimission]  DEFAULT ((0)) FOR [IsDimission]
GO
ALTER TABLE [dbo].[BaseStaff] ADD  CONSTRAINT [DF_BaseStaff_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseStaff] ADD  CONSTRAINT [DF_BaseStaff_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseStaff] ADD  CONSTRAINT [DF_BaseStaff_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseStaff] ADD  CONSTRAINT [DF_BaseStaff_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseStaff] ADD  CONSTRAINT [DF_BaseStaff_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseStaff] ADD  CONSTRAINT [DF_BaseStaff_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseStaff] ADD  CONSTRAINT [DF_BaseStaff_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseUploadLog] ADD  CONSTRAINT [DF_BaseUploadLog_SystemCode]  DEFAULT (N'Base') FOR [SystemCode]
GO
ALTER TABLE [dbo].[BaseUploadLog] ADD  CONSTRAINT [DF_BaseUploadLog_UserCompanyId]  DEFAULT ((0)) FOR [UserCompanyId]
GO
ALTER TABLE [dbo].[BaseUploadLog] ADD  CONSTRAINT [DF_BaseUploadLog_UserSubCompanyId]  DEFAULT ((0)) FOR [UserSubCompanyId]
GO
ALTER TABLE [dbo].[BaseUploadLog] ADD  CONSTRAINT [DF_BaseUploadLog_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseUploadLog] ADD  CONSTRAINT [DF_BaseUploadLog_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseUploadLog] ADD  CONSTRAINT [DF_BaseUploadLog_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseUploadLog] ADD  CONSTRAINT [DF_BaseUploadLog_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseUploadLog] ADD  CONSTRAINT [DF_BaseUploadLog_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseUploadLog] ADD  CONSTRAINT [DF_BaseUploadLog_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseUploadLog] ADD  CONSTRAINT [DF_BaseUploadLog_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseUser] ADD  CONSTRAINT [DF_BaseUser_CompanyId]  DEFAULT ((0)) FOR [CompanyId]
GO
ALTER TABLE [dbo].[BaseUser] ADD  CONSTRAINT [DF_BaseUser_SubCompanyId]  DEFAULT ((0)) FOR [SubCompanyId]
GO
ALTER TABLE [dbo].[BaseUser] ADD  CONSTRAINT [DF_BaseUser_DepartmentId]  DEFAULT ((0)) FOR [DepartmentId]
GO
ALTER TABLE [dbo].[BaseUser] ADD  CONSTRAINT [DF_BaseUser_SubDepartmentId]  DEFAULT ((0)) FOR [SubDepartmentId]
GO
ALTER TABLE [dbo].[BaseUser] ADD  CONSTRAINT [DF_BaseUser_WorkgroupId]  DEFAULT ((0)) FOR [WorkgroupId]
GO
ALTER TABLE [dbo].[BaseUser] ADD  CONSTRAINT [DF_BaseUser_SecurityLevel]  DEFAULT ((0)) FOR [SecurityLevel]
GO
ALTER TABLE [dbo].[BaseUser] ADD  CONSTRAINT [DF_BaseUser_Lang]  DEFAULT (N'CN') FOR [Lang]
GO
ALTER TABLE [dbo].[BaseUser] ADD  CONSTRAINT [DF_BaseUser_Score]  DEFAULT ((0)) FOR [Score]
GO
ALTER TABLE [dbo].[BaseUser] ADD  CONSTRAINT [DF_BaseUser_Fans]  DEFAULT ((0)) FOR [Fans]
GO
ALTER TABLE [dbo].[BaseUser] ADD  CONSTRAINT [DF_Base_User_IsStaff]  DEFAULT ((0)) FOR [IsStaff]
GO
ALTER TABLE [dbo].[BaseUser] ADD  CONSTRAINT [DF_Base_User_IsVisible]  DEFAULT ((1)) FOR [IsVisible]
GO
ALTER TABLE [dbo].[BaseUser] ADD  CONSTRAINT [DF_BaseUser_ManagerUserId]  DEFAULT ((0)) FOR [ManagerUserId]
GO
ALTER TABLE [dbo].[BaseUser] ADD  CONSTRAINT [DF_BaseUser_IsAdministrator]  DEFAULT ((0)) FOR [IsAdministrator]
GO
ALTER TABLE [dbo].[BaseUser] ADD  CONSTRAINT [DF_BaseUser_IsCheckBalance]  DEFAULT ((0)) FOR [IsCheckBalance]
GO
ALTER TABLE [dbo].[BaseUser] ADD  CONSTRAINT [DF_BaseUser_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseUser] ADD  CONSTRAINT [DF_BaseUser_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseUser] ADD  CONSTRAINT [DF_BaseUser_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseUser] ADD  CONSTRAINT [DF_BaseUser_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseUser] ADD  CONSTRAINT [DF_BaseUser_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseUser] ADD  CONSTRAINT [DF_BaseUser_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseUser] ADD  CONSTRAINT [DF_BaseUser_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseUserContact] ADD  CONSTRAINT [DF_BaseUserContact_UserId]  DEFAULT ((0)) FOR [UserId]
GO
ALTER TABLE [dbo].[BaseUserContact] ADD  CONSTRAINT [DF_BaseUserContact_ShowEmail]  DEFAULT ((1)) FOR [ShowEmail]
GO
ALTER TABLE [dbo].[BaseUserContact] ADD  CONSTRAINT [DF_BaseUserContact_EmailValiated]  DEFAULT ((0)) FOR [EmailValidated]
GO
ALTER TABLE [dbo].[BaseUserContact] ADD  CONSTRAINT [DF_BaseUserContact_showMobile]  DEFAULT ((1)) FOR [ShowMobile]
GO
ALTER TABLE [dbo].[BaseUserContact] ADD  CONSTRAINT [DF_BaseUserContact_MobileValiated]  DEFAULT ((0)) FOR [MobileValidated]
GO
ALTER TABLE [dbo].[BaseUserContact] ADD  CONSTRAINT [DF_BaseUserContact_WeChatValiated]  DEFAULT ((0)) FOR [WeChatValidated]
GO
ALTER TABLE [dbo].[BaseUserContact] ADD  CONSTRAINT [DF_BaseUserContact_CompanyId]  DEFAULT ((0)) FOR [CompanyId]
GO
ALTER TABLE [dbo].[BaseUserContact] ADD  CONSTRAINT [DF_BaseUserContact_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseUserContact] ADD  CONSTRAINT [DF_BaseUserContact_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseUserContact] ADD  CONSTRAINT [DF_BaseUserContact_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseUserContact] ADD  CONSTRAINT [DF_BaseUserContact_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseUserContact] ADD  CONSTRAINT [DF_BaseUserContact_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseUserContact] ADD  CONSTRAINT [DF_BaseUserContact_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseUserContact] ADD  CONSTRAINT [DF_BaseUserContact_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseUserLogon] ADD  CONSTRAINT [DF_BaseUserLogon_UserId]  DEFAULT ((0)) FOR [UserId]
GO
ALTER TABLE [dbo].[BaseUserLogon] ADD  CONSTRAINT [DF_BaseUserLogon_OpenId]  DEFAULT (newid()) FOR [OpenId]
GO
ALTER TABLE [dbo].[BaseUserLogon] ADD  CONSTRAINT [DF_BaseUserLogon_LogonCount]  DEFAULT ((0)) FOR [LogonCount]
GO
ALTER TABLE [dbo].[BaseUserLogon] ADD  CONSTRAINT [DF_BaseUserLogon_ConcurrentUser]  DEFAULT ((0)) FOR [ConcurrentUser]
GO
ALTER TABLE [dbo].[BaseUserLogon] ADD  CONSTRAINT [DF_BaseUserLogon_ShowCount]  DEFAULT ((0)) FOR [ShowCount]
GO
ALTER TABLE [dbo].[BaseUserLogon] ADD  CONSTRAINT [DF_BaseUserLogon_PasswordErrorCount]  DEFAULT ((0)) FOR [PasswordErrorCount]
GO
ALTER TABLE [dbo].[BaseUserLogon] ADD  CONSTRAINT [DF_BaseUserLogon_UserOnline]  DEFAULT ((0)) FOR [UserOnline]
GO
ALTER TABLE [dbo].[BaseUserLogon] ADD  CONSTRAINT [DF_BaseUserLogon_CheckIpAddress]  DEFAULT ((0)) FOR [CheckIpAddress]
GO
ALTER TABLE [dbo].[BaseUserLogon] ADD  CONSTRAINT [DF_BaseUserLogon_NeedModifyPassword]  DEFAULT ((0)) FOR [NeedModifyPassword]
GO
ALTER TABLE [dbo].[BaseUserLogon] ADD  CONSTRAINT [DF_BaseUserLogon_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseUserLogon] ADD  CONSTRAINT [DF_BaseUserLogon_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseUserLogon] ADD  CONSTRAINT [DF_BaseUserLogon_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseUserLogon] ADD  CONSTRAINT [DF_BaseUserLogon_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseUserLogon] ADD  CONSTRAINT [DF_BaseUserLogon_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseUserLogon] ADD  CONSTRAINT [DF_BaseUserLogon_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseUserLogon] ADD  CONSTRAINT [DF_BaseUserLogon_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseUserOAuth] ADD  CONSTRAINT [DF_BaseUserOAuth_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseUserOAuth] ADD  CONSTRAINT [DF_BaseUserOAuth_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseUserOAuth] ADD  CONSTRAINT [DF_BaseUserOAuth_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseUserOAuth] ADD  CONSTRAINT [DF_BaseUserOAuth_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseUserOAuth] ADD  CONSTRAINT [DF_BaseUserOAuth_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseUserOAuth] ADD  CONSTRAINT [DF_BaseUserOAuth_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseUserOAuth] ADD  CONSTRAINT [DF_BaseUserOAuth_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseUserOrganization] ADD  CONSTRAINT [DF_BaseUserOrganization_UserId]  DEFAULT ((0)) FOR [UserId]
GO
ALTER TABLE [dbo].[BaseUserOrganization] ADD  CONSTRAINT [DF_BaseUserOrganization_CompanyId]  DEFAULT ((0)) FOR [CompanyId]
GO
ALTER TABLE [dbo].[BaseUserOrganization] ADD  CONSTRAINT [DF_BaseUserOrganization_SubCompanyId]  DEFAULT ((0)) FOR [SubCompanyId]
GO
ALTER TABLE [dbo].[BaseUserOrganization] ADD  CONSTRAINT [DF_BaseUserOrganization_DepartmentId]  DEFAULT ((0)) FOR [DepartmentId]
GO
ALTER TABLE [dbo].[BaseUserOrganization] ADD  CONSTRAINT [DF_BaseUserOrganization_SubDepartmentId]  DEFAULT ((0)) FOR [SubDepartmentId]
GO
ALTER TABLE [dbo].[BaseUserOrganization] ADD  CONSTRAINT [DF_BaseUserOrganization_WorkgroupId]  DEFAULT ((0)) FOR [WorkgroupId]
GO
ALTER TABLE [dbo].[BaseUserOrganization] ADD  CONSTRAINT [DF_BaseUserOrganization_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseUserOrganization] ADD  CONSTRAINT [DF_BaseUserOrganization_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseUserOrganization] ADD  CONSTRAINT [DF_BaseUserOrganization_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseUserOrganization] ADD  CONSTRAINT [DF_BaseUserOrganization_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseUserOrganization] ADD  CONSTRAINT [DF_BaseUserOrganization_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseUserOrganization] ADD  CONSTRAINT [DF_BaseUserOrganization_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseUserOrganization] ADD  CONSTRAINT [DF_BaseUserOrganization_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BaseUserRole] ADD  CONSTRAINT [DF_BaseUserRole_SystemCode]  DEFAULT (N'Base') FOR [SystemCode]
GO
ALTER TABLE [dbo].[BaseUserRole] ADD  CONSTRAINT [DF_BaseUserRole_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BaseUserRole] ADD  CONSTRAINT [DF_BaseUserRole_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BaseUserRole] ADD  CONSTRAINT [DF_BaseUserRole_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BaseUserRole] ADD  CONSTRAINT [DF_BaseUserRole_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BaseUserRole] ADD  CONSTRAINT [DF_BaseUserRole_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BaseUserRole] ADD  CONSTRAINT [DF_BaseUserRole_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BaseUserRole] ADD  CONSTRAINT [DF_BaseUserRole_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BusinessModule] ADD  CONSTRAINT [DF_BusinessModule_SystemCode]  DEFAULT (N'Base') FOR [SystemCode]
GO
ALTER TABLE [dbo].[BusinessModule] ADD  CONSTRAINT [DF_BusinessModule_ParentId]  DEFAULT ((0)) FOR [ParentId]
GO
ALTER TABLE [dbo].[BusinessModule] ADD  CONSTRAINT [DF_BusinessModule_IsMenu]  DEFAULT ((1)) FOR [IsMenu]
GO
ALTER TABLE [dbo].[BusinessModule] ADD  CONSTRAINT [DF_BusinessModule_IsPublic]  DEFAULT ((0)) FOR [IsPublic]
GO
ALTER TABLE [dbo].[BusinessModule] ADD  CONSTRAINT [DF_BusinessModule_Expand]  DEFAULT ((0)) FOR [IsExpand]
GO
ALTER TABLE [dbo].[BusinessModule] ADD  CONSTRAINT [DF_BusinessModule_IsScope]  DEFAULT ((0)) FOR [IsScope]
GO
ALTER TABLE [dbo].[BusinessModule] ADD  CONSTRAINT [DF_BusinessModule_IsVisible]  DEFAULT ((1)) FOR [IsVisible]
GO
ALTER TABLE [dbo].[BusinessModule] ADD  CONSTRAINT [DF_BusinessModule_AllowEdit]  DEFAULT ((1)) FOR [AllowEdit]
GO
ALTER TABLE [dbo].[BusinessModule] ADD  CONSTRAINT [DF_BusinessModule_AllowDelete]  DEFAULT ((1)) FOR [AllowDelete]
GO
ALTER TABLE [dbo].[BusinessModule] ADD  CONSTRAINT [DF_BusinessModule_AuthorizedDays]  DEFAULT ((0)) FOR [AuthorizedDays]
GO
ALTER TABLE [dbo].[BusinessModule] ADD  CONSTRAINT [DF_BusinessModule_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BusinessModule] ADD  CONSTRAINT [DF_BusinessModule_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BusinessModule] ADD  CONSTRAINT [DF_BusinessModule_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BusinessModule] ADD  CONSTRAINT [DF_BusinessModule_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BusinessModule] ADD  CONSTRAINT [DF_BusinessModule_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BusinessModule] ADD  CONSTRAINT [DF_BusinessModule_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BusinessModule] ADD  CONSTRAINT [DF_BusinessModule_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BusinessOrganizationScope] ADD  CONSTRAINT [DF_BusinessOrganizationScope_SystemCode]  DEFAULT (N'Base') FOR [SystemCode]
GO
ALTER TABLE [dbo].[BusinessOrganizationScope] ADD  CONSTRAINT [DF_BusinessOrganizationScope_User]  DEFAULT ((1)) FOR [OnlyOwnData]
GO
ALTER TABLE [dbo].[BusinessOrganizationScope] ADD  CONSTRAINT [DF_BusinessOrganizationScope_NotAllowed]  DEFAULT ((0)) FOR [NotAllowed]
GO
ALTER TABLE [dbo].[BusinessOrganizationScope] ADD  CONSTRAINT [DF_BusinessOrganizationScope_ByDetails]  DEFAULT ((0)) FOR [ByDetails]
GO
ALTER TABLE [dbo].[BusinessOrganizationScope] ADD  CONSTRAINT [DF_BusinessOrganizationScope_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BusinessOrganizationScope] ADD  CONSTRAINT [DF_BusinessOrganizationScope_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BusinessOrganizationScope] ADD  CONSTRAINT [DF_BusinessOrganizationScope_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BusinessOrganizationScope] ADD  CONSTRAINT [DF_BusinessOrganizationScope_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BusinessOrganizationScope] ADD  CONSTRAINT [DF_BusinessOrganizationScope_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BusinessOrganizationScope] ADD  CONSTRAINT [DF_BusinessOrganizationScope_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BusinessOrganizationScope] ADD  CONSTRAINT [DF_BusinessOrganizationScope_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BusinessPermission] ADD  CONSTRAINT [DF_BusinessPermission_SystemCode]  DEFAULT (N'Base') FOR [SystemCode]
GO
ALTER TABLE [dbo].[BusinessPermission] ADD  CONSTRAINT [DF_BusinessPermission_CompanyId]  DEFAULT ((0)) FOR [CompanyId]
GO
ALTER TABLE [dbo].[BusinessPermission] ADD  CONSTRAINT [DF_BusinessPermission_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BusinessPermission] ADD  CONSTRAINT [DF_BusinessPermission_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BusinessPermission] ADD  CONSTRAINT [DF_BusinessPermission_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BusinessPermission] ADD  CONSTRAINT [DF_BusinessPermission_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BusinessPermission] ADD  CONSTRAINT [DF_BusinessPermission_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BusinessPermission] ADD  CONSTRAINT [DF_BusinessPermission_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BusinessPermission] ADD  CONSTRAINT [DF_BusinessPermission_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BusinessPermissionScope] ADD  CONSTRAINT [DF_BusinessPermissionScope_SystemCode]  DEFAULT (N'Base') FOR [SystemCode]
GO
ALTER TABLE [dbo].[BusinessPermissionScope] ADD  CONSTRAINT [DF_BusinessPermissionScope_ContainChild]  DEFAULT ((0)) FOR [ContainChild]
GO
ALTER TABLE [dbo].[BusinessPermissionScope] ADD  CONSTRAINT [DF_BusinessPermissionScope_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BusinessPermissionScope] ADD  CONSTRAINT [DF_BusinessPermissionScope_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BusinessPermissionScope] ADD  CONSTRAINT [DF_BusinessPermissionScope_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BusinessPermissionScope] ADD  CONSTRAINT [DF_BusinessPermissionScope_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BusinessPermissionScope] ADD  CONSTRAINT [DF_BusinessPermissionScope_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BusinessPermissionScope] ADD  CONSTRAINT [DF_BusinessPermissionScope_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BusinessPermissionScope] ADD  CONSTRAINT [DF_BusinessPermissionScope_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BusinessRole] ADD  CONSTRAINT [DF_BusinessRole_SystemCode]  DEFAULT (N'Base') FOR [SystemCode]
GO
ALTER TABLE [dbo].[BusinessRole] ADD  CONSTRAINT [DF_BusinessRole_OrganizationId]  DEFAULT ((0)) FOR [OrganizationId]
GO
ALTER TABLE [dbo].[BusinessRole] ADD  CONSTRAINT [DF_Business_Role_AllowEdit]  DEFAULT ((1)) FOR [AllowEdit]
GO
ALTER TABLE [dbo].[BusinessRole] ADD  CONSTRAINT [DF_Business_Role_AllowDelete]  DEFAULT ((1)) FOR [AllowDelete]
GO
ALTER TABLE [dbo].[BusinessRole] ADD  CONSTRAINT [DF_Business_Role_IsVisible]  DEFAULT ((1)) FOR [IsVisible]
GO
ALTER TABLE [dbo].[BusinessRole] ADD  CONSTRAINT [DF_BusinessRole_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BusinessRole] ADD  CONSTRAINT [DF_BusinessRole_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BusinessRole] ADD  CONSTRAINT [DF_BusinessRole_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BusinessRole] ADD  CONSTRAINT [DF_BusinessRole_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BusinessRole] ADD  CONSTRAINT [DF_BusinessRole_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BusinessRole] ADD  CONSTRAINT [DF_BusinessRole_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BusinessRole] ADD  CONSTRAINT [DF_BusinessRole_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
ALTER TABLE [dbo].[BusinessUserRole] ADD  CONSTRAINT [DF_BusinessUserRole_SystemCode]  DEFAULT (N'Base') FOR [SystemCode]
GO
ALTER TABLE [dbo].[BusinessUserRole] ADD  CONSTRAINT [DF_BusinessUserRole_SortCode]  DEFAULT ((0)) FOR [SortCode]
GO
ALTER TABLE [dbo].[BusinessUserRole] ADD  CONSTRAINT [DF_BusinessUserRole_Deleted]  DEFAULT ((0)) FOR [Deleted]
GO
ALTER TABLE [dbo].[BusinessUserRole] ADD  CONSTRAINT [DF_BusinessUserRole_Enabled]  DEFAULT ((1)) FOR [Enabled]
GO
ALTER TABLE [dbo].[BusinessUserRole] ADD  CONSTRAINT [DF_BusinessUserRole_CreateTime]  DEFAULT (getdate()) FOR [CreateTime]
GO
ALTER TABLE [dbo].[BusinessUserRole] ADD  CONSTRAINT [DF_BusinessUserRole_CreateUserId]  DEFAULT ((0)) FOR [CreateUserId]
GO
ALTER TABLE [dbo].[BusinessUserRole] ADD  CONSTRAINT [DF_BusinessUserRole_UpdateTime]  DEFAULT (getdate()) FOR [UpdateTime]
GO
ALTER TABLE [dbo].[BusinessUserRole] ADD  CONSTRAINT [DF_BusinessUserRole_UpdateUserId]  DEFAULT ((0)) FOR [UpdateUserId]
GO
/****** Object:  StoredProcedure [dbo].[GetRecordByPage]    Script Date: 2026-12-29 13:12:52 ******/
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
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseCalendar', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'公司编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseCalendar', @level2type=N'COLUMN',@level2name=N'UserCompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子公司编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseCalendar', @level2type=N'COLUMN',@level2name=N'UserSubCompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'年度' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseCalendar', @level2type=N'COLUMN',@level2name=N'FiscalYear'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'月份' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseCalendar', @level2type=N'COLUMN',@level2name=N'FiscalMonth'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'日' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseCalendar', @level2type=N'COLUMN',@level2name=N'FiscalDay'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'操作日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseCalendar', @level2type=N'COLUMN',@level2name=N'TransactionDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseCalendar', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseCalendar', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseCalendar', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseCalendar', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseCalendar', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseCalendar', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseCalendar', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseCalendar', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseCalendar', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseCalendar', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseCalendar', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseCalendar', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseCalendar', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'日历' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseCalendar'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子系统编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'SystemCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'表名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'TableName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'表备注' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'TableDescription'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'列名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'ColumnName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'列备注' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'ColumnDescription'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'记录主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'RecordKey'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'原值主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'OldKey'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'原值' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'OldValue'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'现值主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'NewKey'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'现值' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'NewValue'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'变更日志' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseChangeLog'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionary', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'租户号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionary', @level2type=N'COLUMN',@level2name=N'TenantId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionary', @level2type=N'COLUMN',@level2name=N'Code'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionary', @level2type=N'COLUMN',@level2name=N'Name'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'树型结构' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionary', @level2type=N'COLUMN',@level2name=N'IsTree'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'允许编辑' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionary', @level2type=N'COLUMN',@level2name=N'AllowEdit'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'允许删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionary', @level2type=N'COLUMN',@level2name=N'AllowDelete'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionary', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionary', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionary', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionary', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionary', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionary', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionary', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionary', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionary', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionary', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionary', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionary', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionary', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionary', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'字典' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionary'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'字典编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'DictionaryId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'父节点主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'ParentId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'ItemKey'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'ItemName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'值' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'ItemValue'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'语言(i18n)' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'Language'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'允许编辑' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'AllowEdit'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'允许删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'AllowDelete'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'字典项' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseDictionaryItem'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子系统编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'SystemCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'事件编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'EventId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'类别' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'Category'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'优先级' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'Priority'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'严重级别' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'Severity'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'标题' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'Title'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'时间戳' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'Timestamp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'机器名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'MachineName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'IP地址' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'IpAddress'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'应用域' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'AppDomainName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'进程编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'ProcessId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'进程名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'ProcessName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'线程名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'ThreadName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'线程编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'Win32ThreadId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'消息' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'Message'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'格式化消息' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'FormattedMessage'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'系统异常' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseException'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'公司主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'CompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'UserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'UserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'RealName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'服务' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'Service'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'任务' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'TaskId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'操作记录,添加,编辑,删除参数' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'Parameters'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'IP地址' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'ClientIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'IP地址' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'ServerIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'上一网络地址' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'UrlReferrer'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'网络地址' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'WebUrl'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'耗时' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'ElapsedTicks'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'开始时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'StartTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'系统日志' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLog'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子系统编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'SystemCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'发起请求的终端应用类型' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'SourceType'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'UserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'UserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'昵称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'NickName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'真实姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'RealName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'公司主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'CompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'公司名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'CompanyName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'公司编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'CompanyCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'省份' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'Province'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'城市' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'City'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'服务' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'Service'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'耗时' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'ElapsedTicks'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'登录的目标应用' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'TargetApplication'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'登录的目标服务器端IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'TargetIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'操作结果（Success 1/Fail 0）' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'Result'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'操作类型（Login 1/Logout 0）' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'OperationType'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'登录状态' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'LogonStatus'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'登录级别（0，正常；1、注意；2，危险；3、攻击）' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'LogLevel'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'IP地址' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'IpAddress'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'IP地址位置名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'IpAddressName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'MAC地址' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'MacAddress'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'登录日志' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseLogonLog'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'公司编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'UserCompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子公司编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'UserSubCompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'来源' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'Source'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'消息类型' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'MessageType'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'接收人' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'Recipient'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主题' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'Subject'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'正文内容' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'Body'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'失败次数' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'FailCount'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'错误信息' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'Error'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'失败消息' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageFailed'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'公司编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue', @level2type=N'COLUMN',@level2name=N'UserCompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子公司编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue', @level2type=N'COLUMN',@level2name=N'UserSubCompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'来源' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue', @level2type=N'COLUMN',@level2name=N'Source'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'消息类型' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue', @level2type=N'COLUMN',@level2name=N'MessageType'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'接收人' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue', @level2type=N'COLUMN',@level2name=N'Recipient'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主题' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue', @level2type=N'COLUMN',@level2name=N'Subject'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'正文内容' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue', @level2type=N'COLUMN',@level2name=N'Body'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'失败次数' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue', @level2type=N'COLUMN',@level2name=N'FailCount'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'消息队列' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageQueue'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageSucceed', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'公司编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageSucceed', @level2type=N'COLUMN',@level2name=N'UserCompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子公司编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageSucceed', @level2type=N'COLUMN',@level2name=N'UserSubCompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'来源' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageSucceed', @level2type=N'COLUMN',@level2name=N'Source'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'消息类型' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageSucceed', @level2type=N'COLUMN',@level2name=N'MessageType'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'接收人' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageSucceed', @level2type=N'COLUMN',@level2name=N'Recipient'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主题' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageSucceed', @level2type=N'COLUMN',@level2name=N'Subject'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'正文内容' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageSucceed', @level2type=N'COLUMN',@level2name=N'Body'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageSucceed', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageSucceed', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageSucceed', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageSucceed', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageSucceed', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageSucceed', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageSucceed', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageSucceed', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageSucceed', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageSucceed', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageSucceed', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageSucceed', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageSucceed', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'成功消息' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseMessageSucceed'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子系统编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'SystemCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'父节点主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'ParentId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'Code'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'Name'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'菜单分类' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'CategoryCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'图标位置' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'ImageUrl'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'图标编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'ImageIndex'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'选中状态图标编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'SelectedImageIndex'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Web网址' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'NavigateUrl'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'目标窗体中打开BS' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'Target'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N' 窗体名CS' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'FormName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'动态连接库CS' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'AssemblyName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'需要数据权限过滤的表(,符号分割)' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'PermissionScopeTables'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是菜单项' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'IsMenu'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否公开' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'IsPublic'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否展开' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'IsExpand'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'权限域' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'IsScope'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否可见' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'IsVisible'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'允许编辑' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'AllowEdit'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'允许删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'AllowDelete'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'最后呼叫时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'LastCall'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'浏览器' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'WebBrowser'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'认证天数' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'AuthorizedDays'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'模块菜单操作' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseModule'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOperationLog', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子系统编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOperationLog', @level2type=N'COLUMN',@level2name=N'SystemCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'表名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOperationLog', @level2type=N'COLUMN',@level2name=N'TableName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'表备注' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOperationLog', @level2type=N'COLUMN',@level2name=N'TableDescription'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'操作类型' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOperationLog', @level2type=N'COLUMN',@level2name=N'Operation'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'记录主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOperationLog', @level2type=N'COLUMN',@level2name=N'RecordKey'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOperationLog', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOperationLog', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOperationLog', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOperationLog', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOperationLog', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOperationLog', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOperationLog', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOperationLog', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOperationLog', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOperationLog', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOperationLog', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOperationLog', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOperationLog', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'操作日志' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOperationLog'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'父级主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'ParentId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'父级名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'ParentName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'Code'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'Name'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'简称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'ShortName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'标准名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'StandardName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'标准编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'StandardCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'快速查询' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'QuickQuery'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'简拼' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'SimpleSpelling'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'分类编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'CategoryCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'外线电话' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'OuterPhone'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'内线电话' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'InnerPhone'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'传真' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'Fax'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'邮编' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'PostalCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'省名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'Province'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'市名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'City'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'县名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'District'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'所属公司主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'CompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'所属公司编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'CompanyCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'所属公司名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'CompanyName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'所属区域' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'Area'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'成本中心' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'CostCenter'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'财务中心' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'FinancialCenter'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'地址' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'Address'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'网址' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'Web'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'开户行' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'Bank'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'银行帐号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'BankAccount'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'层' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'Layer'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'百度经度' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'Longitude'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'百度维度' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'Latitude'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有子节点' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'ContainChildNodes'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否内部组织机构' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'IsInnerOrganization'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'省主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'ProvinceId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'市主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'CityId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'县主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'DistrictId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'街道主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'StreetId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'街道名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'Street'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'成本中心主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'CostCenterId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'财务中心主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'FinancialCenterId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'领导' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'Leader'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'领导手机' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'LeaderMobile'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'经理' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'Manager'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'经理手机' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'ManagerMobile'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'紧急联系电话' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'EmergencyCall'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'业务咨询电话' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'BusinessPhone'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'组织机构' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganization'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子系统编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'SystemCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'什么类型的' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'ResourceCategory'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'什么资源主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'ResourceId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'有什么权限（模块菜单）主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'PermissionId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'全部数据' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'AllData'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'所在的省' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'Province'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'所在的市' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'City'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'所在的县/区' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'District'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'街道' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'Street'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户所在公司的数据' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'UserCompany'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户所在分公司的数据' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'UserSubCompany'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户所在部门的数据' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'UserDepartment'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户所在子部门的数据' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'UserSubDepartment'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户所在工作组的数据' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'UserWorkgroup'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'仅仅用户自己的数据' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'OnlyOwnData'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'不允许查看数据' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'NotAllowed'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'按详细设置' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'ByDetails'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'包含子节点的数据' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'ContainChild'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'组织机构权限范围' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseOrganizationScope'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseParameter', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子系统编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseParameter', @level2type=N'COLUMN',@level2name=N'SystemCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'分类编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseParameter', @level2type=N'COLUMN',@level2name=N'CategoryCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'参数主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseParameter', @level2type=N'COLUMN',@level2name=N'ParameterId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'参数编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseParameter', @level2type=N'COLUMN',@level2name=N'ParameterCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'参数内容' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseParameter', @level2type=N'COLUMN',@level2name=N'ParameterContent'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseParameter', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseParameter', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseParameter', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseParameter', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseParameter', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseParameter', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseParameter', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseParameter', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseParameter', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseParameter', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseParameter', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseParameter', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseParameter', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseParameter', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'参数' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseParameter'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子系统编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission', @level2type=N'COLUMN',@level2name=N'SystemCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'资料类别' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission', @level2type=N'COLUMN',@level2name=N'ResourceCategory'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'资源主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission', @level2type=N'COLUMN',@level2name=N'ResourceId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'权限（菜单模块）主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission', @level2type=N'COLUMN',@level2name=N'PermissionId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'公司主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission', @level2type=N'COLUMN',@level2name=N'CompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'公司名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission', @level2type=N'COLUMN',@level2name=N'CompanyName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'权限条件限制' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission', @level2type=N'COLUMN',@level2name=N'PermissionConstraint'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'权限' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermission'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子系统编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'SystemCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'什么类型的' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'ResourceCategory'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'什么资源主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'ResourceId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'对什么类型的' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'TargetCategory'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'对什么资源主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'TargetId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'有什么权限（模块菜单）主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'PermissionId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'包含子节点' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'ContainChild'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'有什么权限约束表达式' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'PermissionConstraint'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'开始生效时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'StartTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'结束生效时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'EndTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'数据权限' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BasePermissionScope'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子系统编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'SystemCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'组织机构主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'OrganizationId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'角色编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'Code'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'角色名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'Name'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'角色分类' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'CategoryCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'允许编辑' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'AllowEdit'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'允许删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'AllowDelete'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否显示' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'IsVisible'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'角色' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRole'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRoleOrganization', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子系统编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRoleOrganization', @level2type=N'COLUMN',@level2name=N'SystemCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'角色主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRoleOrganization', @level2type=N'COLUMN',@level2name=N'RoleId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'组织机构主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRoleOrganization', @level2type=N'COLUMN',@level2name=N'OrganizationId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRoleOrganization', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRoleOrganization', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRoleOrganization', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRoleOrganization', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRoleOrganization', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRoleOrganization', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRoleOrganization', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRoleOrganization', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRoleOrganization', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRoleOrganization', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRoleOrganization', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRoleOrganization', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRoleOrganization', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRoleOrganization', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'角色组织机构' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseRoleOrganization'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'Name'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'前缀' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'Prefix'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'分隔符' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'Delimiter'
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
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'序列' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseSequence'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'UserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'UserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'工号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'EmployeeNumber'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'RealName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'中文名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'ChineseName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'英文名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'EnglishName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'快速查找，记忆符' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'QuickQuery'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'公司主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'CompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'公司名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'CompanyName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'分支机构主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'SubCompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子公司名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'SubCompanyName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'部门主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'DepartmentId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'部门名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'DepartmentName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'工作组主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'WorkgroupId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'工作组名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'WorkgroupName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'职位主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'DutyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'性别' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Gender'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'生日' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Birthday'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'年龄' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Age'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'身高' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Height'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'体重' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Weight'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'唯一身份Id' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'IdentificationCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'身份证号码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'IdCard'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'国籍' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Nation'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'最高学历' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Education'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'毕业院校' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'School'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'毕业日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'GraduationDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'专业' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Major'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'最高学位' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Degree'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'职称主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'TitleId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'职称评定日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'TitleDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'职称等级' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'TitleLevel'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'工作时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'WorkingDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'加入本单位时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'JoinInDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'办公邮编' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'OfficePostCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'办公地址' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'OfficeAddress'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'办公电话' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'OfficePhone'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'办公传真' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'OfficeFax'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'家庭住址邮编' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'HomePostCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'家庭住址' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'HomeAddress'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'住宅电话' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'HomePhone'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'家庭传真' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'HomeFax'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'第一辆车牌号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'PlateNumber1'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'第二辆车牌号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'PlateNumber2'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'第三辆车牌号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'PlateNumber3'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'奖金卡号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'RewardCard'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'医疗卡号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'MedicalCard'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'工会证号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'UnionMember'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Email' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Email'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'手机' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Mobile'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'QQ' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'QQ'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'微信' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'WeChat'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'短号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'ShortNumber'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'电话' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Telephone'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'分机' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Extension'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'紧急联系' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'EmergencyContact'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'紧急联系手机' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'EmergencyMobile'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'紧急联系电话' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'EmergencyTelephone'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'籍贯' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'NativePlace'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'开户行' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'BankName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'银行卡号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'BankAccount'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'开户行姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'BankUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'籍贯省' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Province'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'籍贯市' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'City'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'籍贯区' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'District'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'当前省' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'CurrentProvince'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'当前市' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'CurrentCity'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'当前区' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'CurrentDistrict'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'政治面貌' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Party'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'民族' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Nationality'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'工作性质' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'WorkingProperty'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'职业资格' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Competency'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'婚姻情况' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Marriage'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'结婚日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'WeddingDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'离婚日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'DivorceDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'第一个孩子生日' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Child1Birthday'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'第二个孩子生日' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Child2Birthday'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'第三个孩子生日' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Child3Birthday'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'第四个孩子生日' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Child4Birthday'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'第五个孩子生日' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Child5Birthday'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否离职' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'IsDimission'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'离职日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'DimissionDate'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'离职原因' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'DimissionCause'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'离职去向' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'DimissionWhereabouts'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'扩展信息1' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Ext1'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'扩展信息2' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Ext2'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'扩展信息3' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Ext3'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'扩展信息4' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Ext4'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'扩展信息5' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Ext5'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'员工' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseStaff'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子系统编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog', @level2type=N'COLUMN',@level2name=N'SystemCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'公司编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog', @level2type=N'COLUMN',@level2name=N'UserCompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子公司编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog', @level2type=N'COLUMN',@level2name=N'UserSubCompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'文件名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog', @level2type=N'COLUMN',@level2name=N'FileName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'文件扩展名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog', @level2type=N'COLUMN',@level2name=N'FileExtension'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'文件名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog', @level2type=N'COLUMN',@level2name=N'FilePath'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'文件大小' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog', @level2type=N'COLUMN',@level2name=N'FileSize'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'备注' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog', @level2type=N'COLUMN',@level2name=N'Remark'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'文件上传日志' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUploadLog'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'来源' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'UserFrom'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'UserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'RealName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'呢称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'NickName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'头像' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'AvatarUrl'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'Code'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'工号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'EmployeeNumber'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'身份证号码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'IdCard'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'快速查询' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'QuickQuery'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'简拼' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'SimpleSpelling'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'公司主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'CompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'公司编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'CompanyCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'公司名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'CompanyName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'分支机构主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'SubCompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'分支机构名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'SubCompanyName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'部门主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'DepartmentId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'部门名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'DepartmentName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子部门主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'SubDepartmentId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子部门名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'SubDepartmentName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'工作组主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'WorkgroupId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'工作组名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'WorkgroupName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'工作行业' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'WorkCategory'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'安全级别' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'SecurityLevel'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'职称、职位' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'Title'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'岗位' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'Duty'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'语言' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'Lang'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'性别' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'Gender'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'生日' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'Birthday'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'积分' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'Score'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'粉丝数量' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'Fans'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'家庭住址' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'HomeAddress'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'个性签名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'Signature'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'系统样式选择' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'Theme'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否员工' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'IsStaff'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否显示' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'IsVisible'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'国家' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'Country'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'州' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'State'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'省份' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'Province'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'城市' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'City'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'区域' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'District'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'审核状态' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'AuditStatus'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'经理用户编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'ManagerUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否系统管理员' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'IsAdministrator'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否检查余额' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'IsCheckBalance'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户账号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUser'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'UserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'显示邮箱' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'ShowEmail'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'邮箱' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'Email'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'邮箱是否验证' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'EmailValidated'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'显示手机' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'ShowMobile'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'手机' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'Mobile'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'手机是否验证' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'MobileValidated'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'手机验证时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'MobileValidatedTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'短号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'ShortNumber'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'电话' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'Telephone'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'分机' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'Extension'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'QQ' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'QQ'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'旺旺' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'WW'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'即时通讯' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'IM'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'微信' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'WeChat'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'微信是否验证' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'WeChatValidated'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'微信OpenId' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'WeChatOpenId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'公司主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'CompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'公司邮箱' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'CompanyEmail'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'紧急联系人' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'EmergencyContact'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'紧急联系手机' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'EmergencyMobile'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'紧急联系电话' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'EmergencyTelephone'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户联系方式' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserContact'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'UserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户密码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'UserPassword'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'单点登录标识' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'OpenId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'允许登录时间开始' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'AllowStartTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'允许登录时间结束' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'AllowEndTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'暂停用户开始日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'LockStartTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'暂停用户结束日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'LockEndTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'第一次访问时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'FirstVisitTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'上一次访问时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'PreviousVisitTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'最后访问时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'LastVisitTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'最后修改密码日期' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'ChangePasswordTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'登录次数' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'LogonCount'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否并发用户' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'ConcurrentUser'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'展示次数' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'ShowCount'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'密码连续错误次数' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'PasswordErrorCount'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'在线状态' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'UserOnline'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'IP访问限制' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'CheckIpAddress'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'验证码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'VerificationCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'登录IP地址' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'IpAddress'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'登录MAC地址' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'MacAddress'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'密码提示问题' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'Question'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'密码提示答案' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'AnswerQuestion'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'密码加盐' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'Salt'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'OpenId过期时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'OpenIdTimeoutTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子系统编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'SystemCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'IP地址所在位置名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'IpAddressName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'密码强度' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'PasswordStrength'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'电脑名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'ComputerName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否需要修改密码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'NeedModifyPassword'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户登录信息' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserLogon'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子系统编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth', @level2type=N'COLUMN',@level2name=N'SystemCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth', @level2type=N'COLUMN',@level2name=N'UserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'OAuth Name' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth', @level2type=N'COLUMN',@level2name=N'Name'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'OAuth Access Token' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth', @level2type=N'COLUMN',@level2name=N'AccessToken'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'OAuth Refresh Token' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth', @level2type=N'COLUMN',@level2name=N'RefreshToken'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'OAuth OpenId' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth', @level2type=N'COLUMN',@level2name=N'OpenId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'OAuth UnionId' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth', @level2type=N'COLUMN',@level2name=N'UnionId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户OAuth' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOAuth'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOrganization', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户账户主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOrganization', @level2type=N'COLUMN',@level2name=N'UserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'公司主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOrganization', @level2type=N'COLUMN',@level2name=N'CompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'分支机构主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOrganization', @level2type=N'COLUMN',@level2name=N'SubCompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'部门主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOrganization', @level2type=N'COLUMN',@level2name=N'DepartmentId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子部门主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOrganization', @level2type=N'COLUMN',@level2name=N'SubDepartmentId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'工作组主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOrganization', @level2type=N'COLUMN',@level2name=N'WorkgroupId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOrganization', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOrganization', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOrganization', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOrganization', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOrganization', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOrganization', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOrganization', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOrganization', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOrganization', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOrganization', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOrganization', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOrganization', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOrganization', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOrganization', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户兼任' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserOrganization'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserRole', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子系统编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserRole', @level2type=N'COLUMN',@level2name=N'SystemCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserRole', @level2type=N'COLUMN',@level2name=N'UserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'角色主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserRole', @level2type=N'COLUMN',@level2name=N'RoleId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserRole', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserRole', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserRole', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserRole', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserRole', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserRole', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserRole', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserRole', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserRole', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserRole', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserRole', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserRole', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserRole', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserRole', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户角色' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BaseUserRole'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子系统编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'SystemCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'父节点主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'ParentId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'Code'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'Name'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'菜单分类System,Application' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'CategoryCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'图标位置' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'ImageUrl'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'图标编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'ImageIndex'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'选中状态图标编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'SelectedImageIndex'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Web网址' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'NavigateUrl'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'目标窗体中打开BS' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'Target'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'窗体名CS' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'FormName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'动态连接库CS' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'AssemblyName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'需要数据权限过滤的表(,符号分割)' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'PermissionScopeTables'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是菜单项' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'IsMenu'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否公开' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'IsPublic'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否展开' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'IsExpand'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'权限域' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'IsScope'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否可见' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'IsVisible'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'允许编辑' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'AllowEdit'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'允许删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'AllowDelete'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'最后呼叫时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'LastCall'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'浏览器' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'WebBrowser'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'认证天数' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'AuthorizedDays'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'模块菜单' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessModule'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子系统编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'SystemCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'什么类型的' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'ResourceCategory'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'什么资源主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'ResourceId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'有什么权限（模块菜单）主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'PermissionId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'全部数据' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'AllData'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'所在的省' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'Province'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'所在的市' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'City'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'所在的县/区' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'District'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'街道' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'Street'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户所在公司的数据' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'UserCompany'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户所在分公司的数据' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'UserSubCompany'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户所在部门的数据' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'UserDepartment'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户所在子部门的数据' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'UserSubDepartment'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户所在工作组的数据' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'UserWorkgroup'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'仅仅用户自己的数据' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'OnlyOwnData'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'不允许查看数据' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'NotAllowed'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'按详细设置' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'ByDetails'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'包含子节点的数据' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'ContainChild'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'基于组织机构的权限范围' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessOrganizationScope'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子系统编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission', @level2type=N'COLUMN',@level2name=N'SystemCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'资料类别' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission', @level2type=N'COLUMN',@level2name=N'ResourceCategory'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'资源主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission', @level2type=N'COLUMN',@level2name=N'ResourceId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'权限（菜单模块）主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission', @level2type=N'COLUMN',@level2name=N'PermissionId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'公司主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission', @level2type=N'COLUMN',@level2name=N'CompanyId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'公司名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission', @level2type=N'COLUMN',@level2name=N'CompanyName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'权限条件限制' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission', @level2type=N'COLUMN',@level2name=N'PermissionConstraint'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'权限' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermission'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子系统编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'SystemCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'什么类型的' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'ResourceCategory'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'什么资源主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'ResourceId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'对什么类型的' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'TargetCategory'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'对什么资源主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'TargetId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'有什么权限（模块菜单）主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'PermissionId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'包含子节点' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'ContainChild'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'有什么权限约束表达式' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'PermissionConstraint'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'开始生效时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'StartTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'结束生效时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'EndTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'数据权限表' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessPermissionScope'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子系统编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'SystemCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'组织机构主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'OrganizationId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'角色编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'Code'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'角色名称' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'Name'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'角色分类' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'CategoryCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'允许编辑' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'AllowEdit'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'允许删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'AllowDelete'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否显示' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'IsVisible'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'角色' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessRole'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessUserRole', @level2type=N'COLUMN',@level2name=N'Id'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'子系统编码' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessUserRole', @level2type=N'COLUMN',@level2name=N'SystemCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessUserRole', @level2type=N'COLUMN',@level2name=N'UserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'角色主键' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessUserRole', @level2type=N'COLUMN',@level2name=N'RoleId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'描述' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessUserRole', @level2type=N'COLUMN',@level2name=N'Description'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'排序编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessUserRole', @level2type=N'COLUMN',@level2name=N'SortCode'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否删除' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessUserRole', @level2type=N'COLUMN',@level2name=N'Deleted'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'是否有效' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessUserRole', @level2type=N'COLUMN',@level2name=N'Enabled'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessUserRole', @level2type=N'COLUMN',@level2name=N'CreateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessUserRole', @level2type=N'COLUMN',@level2name=N'CreateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessUserRole', @level2type=N'COLUMN',@level2name=N'CreateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessUserRole', @level2type=N'COLUMN',@level2name=N'CreateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'创建IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessUserRole', @level2type=N'COLUMN',@level2name=N'CreateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改时间' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessUserRole', @level2type=N'COLUMN',@level2name=N'UpdateTime'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人编号' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessUserRole', @level2type=N'COLUMN',@level2name=N'UpdateUserId'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人用户名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessUserRole', @level2type=N'COLUMN',@level2name=N'UpdateUserName'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改人姓名' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessUserRole', @level2type=N'COLUMN',@level2name=N'UpdateBy'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'修改IP' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessUserRole', @level2type=N'COLUMN',@level2name=N'UpdateIp'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'用户角色' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'BusinessUserRole'
GO
USE [master]
GO
ALTER DATABASE [UserCenter5_WangCai] SET  READ_WRITE 
GO
