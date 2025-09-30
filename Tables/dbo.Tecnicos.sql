CREATE TABLE [dbo].[Tecnicos]
(
[TecnicoId] [int] NOT NULL IDENTITY(1, 1),
[Nombre] [nvarchar] (150) COLLATE Modern_Spanish_CI_AS NOT NULL,
[Documento] [nvarchar] (50) COLLATE Modern_Spanish_CI_AS NULL,
[Email] [nvarchar] (100) COLLATE Modern_Spanish_CI_AS NULL,
[Telefono] [nvarchar] (50) COLLATE Modern_Spanish_CI_AS NULL,
[FechaIngreso] [datetime2] NULL CONSTRAINT [DF__Tecnicos__FechaI__3A81B327] DEFAULT (getdate())
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Tecnicos] ADD CONSTRAINT [PK__Tecnicos__C866A05DAA9A9ABF] PRIMARY KEY CLUSTERED  ([TecnicoId]) ON [PRIMARY]
GO
