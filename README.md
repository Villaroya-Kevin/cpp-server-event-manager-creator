# Event Manager Creator

Create events in the event management system.

## Dependencies

- `event-manager-models` - Shared models
- `api-core` - Core API functionality
- `mysql-obspher` - MySQL database driver
- `database-sql` - SQL utilities
- `mutex-manager-module` - Mutex management
- `order-manager-module` - Order management
- `declarative-manager-module` - Declarative management
- `anomaly-manager-module` - Anomaly detection
- `timeoff-module` - Time off management
- `fleet-manager-module` - Fleet management

## Building

```bash
conan create . --build=missing
```

With tests:

```bash
conan create . -o event-manager-creator:test=True --build=missing
```

With coverage:

```bash
conan create . -o event-manager-creator:coverage=True --build=missing
```
