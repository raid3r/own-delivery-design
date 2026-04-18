# OwnDelivery Design System

UI-kit та дизайн-система для проєкту OwnDelivery.

## Структура

```
own-delivery-design/
├── src/
│   ├── tokens/           # Кольори, типографіка, відступи, брейкпоінти
│   ├── components/       # Button.vue, Input.vue, Card.vue ...
│   ├── composables/      # useTheme, useToast і т.д.
│   ├── icons/
│   └── utils/
├── stories/              # Storybook stories
├── docs/                 # Документація компонентів
├── html/                 # HTML-прототипи сторінок
├── package.json
├── vite.config.ts
├── tsconfig.json
└── README.md
```

## HTML прототипи

У директорії `html/` знаходяться статичні HTML-макети сторінок:

- `index.html` — головна
- `login.html` — вхід
- `authorize.html` — авторизація
- `orders.html` — список замовлень
- `order-details.html` — деталі замовлення
- `profile.html` — профіль
- `settings.html` — налаштування
- `styles.css` — загальні стилі

