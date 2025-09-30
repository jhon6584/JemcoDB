CREATE TABLE [dbo].[Tarjetas]
(
[Id] [int] NOT NULL IDENTITY(1, 1),
[Modelo] [nvarchar] (100) COLLATE Modern_Spanish_CI_AS NOT NULL,
[Serial] [nvarchar] (100) COLLATE Modern_Spanish_CI_AS NOT NULL,
[Descripcion] [nvarchar] (255) COLLATE Modern_Spanish_CI_AS NULL,
[Ubicacion] [nvarchar] (100) COLLATE Modern_Spanish_CI_AS NULL,
[EstadoId] [int] NOT NULL,
[EmpresaId] [int] NOT NULL,
[TecnicoId] [int] NOT NULL,
[Diodo] [bit] NULL,
[Trans] [bit] NULL,
[LM393] [bit] NULL,
[CE] [bit] NULL,
[Campo1] [nvarchar] (100) COLLATE Modern_Spanish_CI_AS NULL,
[Campo2] [nvarchar] (100) COLLATE Modern_Spanish_CI_AS NULL,
[CC_Numero] [nvarchar] (50) COLLATE Modern_Spanish_CI_AS NULL,
[FechaRecibida] [date] NOT NULL,
[FechaFix] [date] NULL,
[FechaPagada] [date] NULL,
[FechaLugarDestino] [date] NULL,
[FechaD21] [date] NULL,
[Fecha3M] [date] NULL,
[FechaRegistro] [datetime2] NULL CONSTRAINT [DF__Tarjetas__FechaR__3F466844] DEFAULT (getdate())
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Tarjetas] ADD CONSTRAINT [PK__Tarjetas__3214EC07EECBD1E8] PRIMARY KEY CLUSTERED  ([Id]) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Tarjetas] ADD CONSTRAINT [FK_Tarjeta_Empresa] FOREIGN KEY ([EmpresaId]) REFERENCES [dbo].[Empresas] ([EmpresaId])
GO
ALTER TABLE [dbo].[Tarjetas] ADD CONSTRAINT [FK_Tarjeta_Estado] FOREIGN KEY ([EstadoId]) REFERENCES [dbo].[Estados] ([EstadoId])
GO
ALTER TABLE [dbo].[Tarjetas] ADD CONSTRAINT [FK_Tarjeta_Tecnico] FOREIGN KEY ([TecnicoId]) REFERENCES [dbo].[Tecnicos] ([TecnicoId])
GO
