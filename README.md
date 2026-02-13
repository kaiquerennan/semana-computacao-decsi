# Semana da Computação DECSI

Sistema para a **Semana da Computação** do Departamento de Ciência da Computação e Sistemas de Informação (DECSI).

## Propósito

Melhorar a experiência dos participantes centralizando informações e funcionalidades:

- ✅ **Check-in** de participantes nos eventos
- 📅 **Programação** completa do evento
- 📋 **Agenda personalizada** por participante
- ❓ **Envio de perguntas** para palestrantes

## Estrutura do Projeto

```
semana-computacao/
├── backend/    # API REST — Node.js + NestJS
├── frontend/   # App mobile — Flutter
└── README.md
```

## Pré-requisitos

| Ferramenta | Versão mínima |
|------------|---------------|
| Node.js    | 18+           |
| npm        | 9+            |
| NestJS CLI | 10+           |
| Flutter    | 3.x           |
| Dart       | 3.x           |

## Início rápido

### Backend

```bash
cd backend
npm install
npm run start:dev
```

A API estará disponível em `http://localhost:3001`.

### Frontend

```bash
cd frontend
flutter pub get
flutter run
```

## Endpoints da API (v1)

| Método | Rota                        | Descrição                      |
|--------|-----------------------------|--------------------------------|
| GET    | /events                     | Listar todos os eventos        |
| GET    | /events/:id                 | Detalhe de um evento           |
| POST   | /events                     | Criar evento (admin)           |
| POST   | /checkin                    | Realizar check-in              |
| GET    | /schedule/:userId           | Agenda personalizada           |
| POST   | /schedule                   | Adicionar evento à agenda      |
| POST   | /questions                  | Enviar pergunta                |
| GET    | /questions/event/:eventId   | Listar perguntas de um evento  |

## Licença

Projeto acadêmico — DECSI.
