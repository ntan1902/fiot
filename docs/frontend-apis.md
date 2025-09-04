## Frontend API Clients and Services (Web)

API clients live in `iot-frontend/src/api`. They wrap Axios and map to backend services.

Import index:

```1:24:iot-frontend/src/api/index.js
export { AuthApi, CustomerApi, TenantApi, DeviceApi, TelemetryApi, WidgetsBundleApi, WidgetTypeApi, DashboardApi, SimulatorDeviceApi, TransportApi }
```

### AuthApi

```1:21:iot-frontend/src/api/auth.js
AuthApi.register(data)
AuthApi.login(data)
AuthApi.changePassword(data)
AuthApi.activateUser(data)
AuthApi.getAllUsers(userId)
```

Usage:

```javascript
import { AuthApi } from '../api'
const user = await AuthApi.login({ email, password })
```

### DeviceApi

```1:39:iot-frontend/src/api/device.js
DeviceApi.getAll()
DeviceApi.getById(id)
DeviceApi.create(data)
DeviceApi.update(id, data)
DeviceApi.delete(id)
DeviceApi.getCredentialsById(id)
DeviceApi.updateCredentials(id, data)
DeviceApi.updateAttributes(id, data)
DeviceApi.rpcRequest(id, data)
DeviceApi.getGatewayDevices(id)
```

### DashboardApi

```1:18:iot-frontend/src/api/dashboard.js
DashboardApi.getAll()
DashboardApi.getById(id)
DashboardApi.create(data)
DashboardApi.update(id, data)
DashboardApi.updateConfiguration(id, data)
DashboardApi.delete(id)
```

### CustomerApi

```1:14:iot-frontend/src/api/customer.js
CustomerApi.getAll()
CustomerApi.getById(id)
CustomerApi.create(data)
CustomerApi.update(id, data)
CustomerApi.delete(id)
```

### TenantApi

```1:14:iot-frontend/src/api/tenant.js
TenantApi.getAll()
TenantApi.getById(id)
TenantApi.create(data)
TenantApi.update(id, data)
TenantApi.delete(id)
```

### WidgetsBundleApi

```1:14:iot-frontend/src/api/widgetsBundle.js
WidgetsBundleApi.getAll()
WidgetsBundleApi.getById(id)
WidgetsBundleApi.create(data)
WidgetsBundleApi.update(id, data)
WidgetsBundleApi.delete(id)
```

### WidgetTypeApi

```1:14:iot-frontend/src/api/widgetType.js
WidgetTypeApi.getAll()
WidgetTypeApi.getById(id)
WidgetTypeApi.create(data)
WidgetTypeApi.update(id, data)
WidgetTypeApi.delete(id)
```

### TelemetryApi

```1:12:iot-frontend/src/api/telemetry.js
TelemetryApi.getByDeviceId(deviceId)
TelemetryApi.getLatestByDeviceId(deviceId)
```

### SimulatorDeviceApi

```1:19:iot-frontend/src/api/simulatorDevice.js
SimulatorDeviceApi.getAll()
SimulatorDeviceApi.getById(id)
SimulatorDeviceApi.create(data)
SimulatorDeviceApi.update(id, data)
SimulatorDeviceApi.delete(id)
```

### TransportApi

```1:8:iot-frontend/src/api/transport.js
TransportApi.postTelemetry(body)
```

## Frontend Services (Web)

Service layer in `iot-frontend/src/services` composes API calls with app behaviors (e.g., token storage).

Import index:

```1:29:iot-frontend/src/services/index.js
export { AuthService, TenantService, CustomerService, DeviceService, TelemetryService, WidgetsBundleService, WidgetTypeService, RuleChainService, DashboardService, AlarmService, SimulatorDeviceService, TransportService, UserService }
```

Example: AuthService

```1:60:iot-frontend/src/services/auth.js
register(email, firstName, lastName, password)
login(email, password) // persists accessToken/refreshToken
changePassword(currentPassword, newPassword)
createPassword(activateToken, password) // persists tokens
logout()
```

Usage:

```javascript
import { AuthService } from '../services'
const profile = await AuthService.login('user@example.com', 'secret')
```

