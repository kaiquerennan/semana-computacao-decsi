# Frontend - Semana da Computação DECSI

App mobile desenvolvido com **Flutter** para o sistema da Semana da Computação.

## Funcionalidades

- 📅 Listagem da programação completa
- 📋 Agenda personalizada
- ✅ Check-in nos eventos
- ❓ Envio e votação de perguntas

## Estrutura

```
lib/
├── config/           # Configurações (API URL, etc.)
├── models/           # Modelos de dados (Event, Question)
├── providers/        # State management (Provider)
├── screens/          # Telas do app
├── services/         # Comunicação com a API
└── main.dart         # Entry point
```

## Setup

> **Requisito**: Flutter SDK 3.x instalado.

```bash
# Se o projeto foi criado manualmente, gere os arquivos de plataforma:
flutter create --project-name semana_computacao .

# Instalar dependências
flutter pub get

# Rodar no emulador/device
flutter run
```

## Configuração da API

Edite `lib/config/api_config.dart` para apontar para o backend:

- **Android Emulator**: `http://10.0.2.2:3000`
- **iOS Simulator**: `http://localhost:3000`
- **Device físico**: `http://<IP_DA_MAQUINA>:3000`
