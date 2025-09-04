## Backend REST APIs (iot-entity)

Base path: `/entity/api`

Authentication: JWT via `Authorization` header (configured in middleware). Some endpoints are public as noted.

### Devices

- GET `/devices`
  - Auth: verifyToken
  - Description: List devices for current user/tenant.

- GET `/devices/:deviceId`
  - Auth: verifyToken
  - Description: Get a device by ID.

- POST `/device`
  - Auth: verifyToken, isTenantOrAdmin, validateDeviceDetails, validateDeviceCredentials
  - Body: device details and credentials
  - Description: Create a new device.

- PUT `/devices/:deviceId`
  - Auth: verifyToken, isTenantOrAdmin, validateDeviceDetails
  - Body: device update fields

- DELETE `/devices/:deviceId`
  - Auth: verifyToken, isTenantOrAdmin

- PUT `/devices/attributes/:deviceId`
  - Auth: verifyToken, isTenantOrAdmin
  - Body: `{ attributes: Record<string, any> }`

- GET `/devices/credentials/:deviceId`
  - Auth: verifyToken, isTenantOrAdmin

- PUT `/devices/credentials/:deviceId`
  - Auth: verifyToken, isTenantOrAdmin, validateDeviceCredentials
  - Body: device credential fields

- POST `/device/validate` (public)
  - Body: `{ token: string, type?: string }`
  - Response: `{ device: Device | null }`

- GET `/device/get-or-create` (public for gateway)
  - Query: `name, tenantId, firstTenantId, label, gatewayId`

- POST `/devices/rpc/request/:deviceId`
  - Auth: verifyToken, isTenantOrCustomer
  - Body: `{ method: string, params: any }`

- GET `/devices/gateway-devices/:deviceId`
  - Auth: verifyToken, isTenantOrAdmin

- GET `/device`
  - Public: Get device and user IDs by query `deviceId`

Example: Create device

```bash
curl -H "Authorization: Bearer <token>" \
     -H "Content-Type: application/json" \
     -X POST http://<host>/entity/api/device \
     -d '{
       "name":"Thermometer-1",
       "label":"Room Sensor",
       "credentials": {"type":"ACCESS_TOKEN", "token":"abc123"}
     }'
```

### Dashboards

- GET `/dashboards` (verifyToken)
- GET `/dashboards/:dashboardId` (verifyToken)
- POST `/dashboard` (verifyToken, isTenantOrAdmin)
- PUT `/dashboards/:dashboardId` (verifyToken, isTenantOrAdmin)
- PUT `/dashboards/:dashboardId/configuration` (verifyToken, isTenantOrAdmin)
- DELETE `/dashboards/:dashboardId` (verifyToken, isTenantOrAdmin)
- POST `/dashboards/:dashboardId/customer` (verifyToken, isTenantOrAdmin)

Example: Update dashboard configuration

```bash
curl -H "Authorization: Bearer <token>" \
     -H "Content-Type: application/json" \
     -X PUT http://<host>/entity/api/dashboards/<id>/configuration \
     -d '{"layout": {"rows": []}}'
```

### Tenants

- GET `/tenants` (verifyToken, isTenantOrAdmin)
- GET `/tenants/:tenantId` (verifyToken, isTenantOrAdmin)
- POST `/tenant` (verifyToken, isTenantOrAdmin, validateField("email"), validateAuthorities)
- PUT `/tenants/:tenantId` (verifyToken, isTenantOrAdmin)
- DELETE `/tenants/:tenantId` (verifyToken, isTenantOrAdmin)
- POST `/auth/register-tenant` (public, validateField("email"))

### Customers

- GET `/customers` (verifyToken, isTenantOrAdmin)
- GET `/customers/:customerId` (verifyToken)
- POST `/customer` (verifyToken, isTenantOrAdmin)
- PUT `/customers/:customerId` (verifyToken, isTenantOrAdmin)
- DELETE `/customers/:customerId` (verifyToken, isTenantOrAdmin)

### Widgets Bundles

- GET `/widgets-bundles` (verifyToken, isTenantOrAdmin)
- GET `/widgets-bundles/:bundleId` (verifyToken)
- POST `/widgets-bundle` (verifyToken, isTenantOrAdmin)
- PUT `/widgets-bundles/:bundleId` (verifyToken, isTenantOrAdmin)
- DELETE `/widgets-bundles/:bundleId` (verifyToken, isTenantOrAdmin)

### Widget Types

- GET `/widget-types` (verifyToken, isTenantOrAdmin)
- GET `/widget-types/:widgetId` (verifyToken)
- POST `/widget-type` (verifyToken, isTenantOrAdmin)
- PUT `/widget-types/:widgetId` (verifyToken, isTenantOrAdmin)
- DELETE `/widget-types/:widgetId` (verifyToken, isTenantOrAdmin)

### Alarms

- GET `/alarms/:deviceId` (verifyToken)

