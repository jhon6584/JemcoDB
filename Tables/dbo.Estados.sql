CREATE TABLE [dbo].[Estados]
(
[EstadoId] [int] NOT NULL IDENTITY(1, 1),
[NombreEstado] [nvarchar] (50) COLLATE Modern_Spanish_CI_AS NOT NULL,
[Descripcion] [nvarchar] (200) COLLATE Modern_Spanish_CI_AS NULL
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Estados] ADD CONSTRAINT [PK__Estados__FEF86B0003F3325F] PRIMARY KEY CLUSTERED  ([EstadoId]) ON [PRIMARY]
GO
