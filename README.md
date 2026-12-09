# cf_SocioG — Suite de Análisis y Visor de Datos

Conjunto de módulos y bibliotecas orientadas al acceso a datos, visualización gráfica y soporte SQL para análisis biométrico/audiovisual.

> **Categoría:** Ingeniería de Datos · Aplicaciones de Escritorio .NET / SQL  
> **Stack principal:** .NET (VB.NET / C#) · SQL Server · Charting UI  
> **Autor:** Daniel San Miguel López  
> **Portfolio:** https://danielsanmiguel.vercel.app

---

## 1. Funcionalidades principales

1. **Capa de datos y negocio modular:**
   - Separación en proyectos especializados (`CapaDatosSociograph`, `Sociograph.Business.Common`, `Sociograph.Business.JCamp`).
   - Script de estructura de base de datos en `trunk/SQLSociograph.sql`.
2. **Visualización gráfica:**
   - Componentes de representación de señales (`SCGViewer`, `IconMM.Charting`, `Sociograph.UI.ChartingForms`).

---

## 2. Arquitectura del repositorio

```text
cf_SocioG/
├── .gitignore
├── trunk/CapaDatosSociograph/bin/Debug/CapaDatosSociograph.xml
├── trunk/CapaDatosSociograph/bin/Debug/Sociograph.Business.Common.xml
├── trunk/CapaDatosSociograph/bin/Release/CapaDatosSociograph.xml
├── trunk/CapaDatosSociograph/bin/Release/Sociograph.Business.Common.xml
├── trunk/CapaDatosSociograph/obj/Debug/CapaDatosSociograph.vbproj.FileListAbsolute.txt
├── trunk/CapaDatosSociograph/obj/Debug/CapaDatosSociograph.xml
├── trunk/CapaDatosSociograph/obj/Release/CapaDatosSociograph.vbproj.FileListAbsolute.txt
├── trunk/CapaDatosSociograph/obj/Release/CapaDatosSociograph.xml
├── trunk/IconMM.Charting/obj/Debug/IconMM.Charting.csproj.FileListAbsolute.txt
├── trunk/IconMM.Charting/obj/Release/IconMM.Charting.csproj.FileListAbsolute.txt
├── trunk/SCGViewer/bin/Debug/SCGViewer.xml
├── trunk/SCGViewer/bin/Debug/Sociograph.Business.Common.xml
├── trunk/SCGViewer/bin/Debug/Sociograph.Business.JCamp.xml
├── trunk/SCGViewer/bin/Debug/Sociograph.UI.ChartingForms.xml
├── trunk/SCGViewer/bin/Debug/Sociograph.UI.Common.xml
├── trunk/SCGViewer/bin/Release/SCGViewer.xml
├── trunk/SCGViewer/bin/Release/Sociograph.Business.Common.xml
└── ... (17 archivos adicionales)
```

---

## 3. Puesta en marcha

```bash
# Clonar el repositorio
git clone https://github.com/Dvni9/cf_SocioG.git
cd cf_SocioG

# Ejecutar
# Abrir la solución en Visual Studio y compilar en modo Debug o Release
# Revisar trunk/SQLSociograph.sql para el esquema de base de datos
```

---

## 4. Tecnologías utilizadas

| Capa | Tecnología | Uso |
|---|---|---|
| Plataforma | .NET Framework | Módulos de negocio y UI |
| Base de datos | SQL | Esquema y consultas en `SQLSociograph.sql` |
| Gráficas | Charting Forms | Visualización de series de datos |
