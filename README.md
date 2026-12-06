<div align="center">

# Eliascentrismo-SL

*Un ecosistema multiservicio interconectado y diseñado para la máxima eficiencia operativa y escalabilidad.*

[![Build Status](https://img.shields.io/badge/build-passing-brightgreen.svg)](https://github.com/Eliascentrismo/Eliascentrismo-SL)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](http://makeapullrequest.com)
[![GitHub stars](https://img.shields.io/badge/stars-active-yellow.svg)](https://github.com/Eliascentrismo/Eliascentrismo-SL/stargazers)

</div>

---

## 🎯 The Strategic "Why" (Overview)

> **El Problema:** Las organizaciones modernas sufren de una fragmentación tecnológica severa, donde la gestión de infraestructura, servicios web, control de versiones, soporte y seguridad operan en silos desconectados, generando ineficiencia, altos costes de mantenimiento y vulnerabilidades.

**La Solución:** **Eliascentrismo-SL** unifica y orquesta un ecosistema multiservicio totalmente interconectado. Proporciona una arquitectura centralizada y estandarizada que simplifica el despliegue, la gestión de redes, la colaboración en la nube y el monitoreo continuo, garantizando una experiencia fluida, segura y altamente disponible para los administradores y usuarios finales.

---

## 🚀 Key Features

- 🌐 **Gestión de Redes y DNS Centralizada:** Control total sobre la resolución de nombres y el enrutamiento de tráfico de forma automatizada.
- 🛠️ **Helpdesk y Gestión de TI Integrada (GLPI):** Optimización del soporte técnico, inventario de activos y resolución de incidencias en un solo lugar.
- 🚀 **CMS de Alto Rendimiento (Joomla):** Despliegue rápido de sitios web dinámicos y autogestionables con estrictos estándares de seguridad.
- ☁️ **Colaboración Segura en la Nube (Nextcloud):** Almacenamiento, sincronización de archivos y compartición de datos bajo control soberano y privado.
- 🔒 **Proxy Inverso y Automatización SSL (NPM):** Gestión simplificada de certificados SSL/TLS y enrutamiento seguro mediante Nginx Proxy Manager.
- 📊 **Monitoreo de Disponibilidad en Tiempo Real (Kuma):** Visibilidad absoluta del estado de los servicios con alertas proactivas.

---

## 🏗️ Technical Architecture

### Tech Stack

| Technology | Purpose | Key Benefit |
| :--- | :--- | :--- |
| **Just** | Automatización de tareas (Task Runner) | Ejecución rápida y estandarizada de comandos complejos. |
| **GLPI** | Gestión de Servicios de TI (ITSM) | Trazabilidad completa de activos y soporte. |
| **Joomla** | Sistema de Gestión de Contenidos | Flexibilidad y robustez para portales web. |
| **Nextcloud** | Nube Privada | Privacidad de datos y colaboración sin intermediarios. |
| **Nginx Proxy Manager** | Gestión de Tráfico & SSL | Administración intuitiva de certificados y accesos web. |
| **Uptime Kuma** | Monitoreo de Infraestructura | Detección temprana de fallas y métricas de uptime. |

### Directory Structure

```text
Eliascentrismo-SL/
├── 📁 .github/
│   └── 📄 .gitignore
├── 📁 DNS/
├── 📁 GLPI/
├── 📁 JOOMLA/
├── 📁 NEXTCLOUD/
├── 📁 NPM/
├── 📁 kuma/
├── 📁 ssl/
├── 📄 README.md
├── 📄 WEB.just
└── 📄 co-re.just
```

---

## ⚙️ Operational Setup

### Prerequisites

Asegúrate de contar con los siguientes entornos instalados en tu sistema host antes de continuar:

- **Git** (Para control de versiones)
- **Docker & Docker Compose** (Para la contenerización de servicios)
- **Just** (Herramienta de automatización de tareas)

### Installation

Sigue estos pasos para clonar y poner en marcha el ecosistema:

1. **Clona el repositorio:**
   ```bash
   git clone https://github.com/Eliascentrismo/Eliascentrismo-SL.git
   cd Eliascentrismo-SL
   ```

2. **Configura las variables de entorno:**
   Revisa los archivos de configuración en cada directorio de servicio (`NPM`, `NEXTCLOUD`, `GLPI`, etc.) y ajusta los parámetros según tu entorno de producción.

3. **Ejecuta el orquestador con Just:**
   ```bash
   just --list
   ```
   Utiliza las recetas definidas en los archivos `.just` para desplegar los servicios requeridos de manera automatizada.

---

## 🤝 Community & Governance

### Contributing

¡Las contribuciones son bienvenidas y altamente apreciadas! Para mantener la calidad y estabilidad del ecosistema, por favor sigue este flujo de trabajo:

1. **Haz un Fork** del proyecto.
2. **Crea tu rama de características** (`git checkout -b feature/AmazingFeature`).
3. **Realiza tus cambios** y haz commit (`git commit -m 'Add some AmazingFeature'`).
4. **Sube tu rama** (`git push origin feature/AmazingFeature`).
5. **Abre un Pull Request** detallando tus modificaciones.

### License

Este proyecto se distribuye bajo los términos de la licencia especificada en el repositorio. Consulta el archivo [LICENSE](LICENSE) para más detalles sobre los permisos, limitaciones y condiciones de uso.
