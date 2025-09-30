CREATE TABLE [dbo].[Empresas]
(
[EmpresaId] [int] NOT NULL IDENTITY(1, 1),
[Nombre] [nvarchar] (150) COLLATE Modern_Spanish_CI_AS NOT NULL,
[Direccion] [nvarchar] (255) COLLATE Modern_Spanish_CI_AS NULL,
[Telefono] [nvarchar] (50) COLLATE Modern_Spanish_CI_AS NULL,
[Email] [nvarchar] (100) COLLATE Modern_Spanish_CI_AS NULL,
[FechaRegistro] [datetime2] NULL CONSTRAINT [DF__Empresas__FechaR__37A5467C] DEFAULT (getdate())
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Empresas] ADD CONSTRAINT [PK__Empresas__7B9F21164CC8064E] PRIMARY KEY CLUSTERED  ([EmpresaId]) ON [PRIMARY]
GO
