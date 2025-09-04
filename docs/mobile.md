## Mobile App (React Native)

Source: `iot-frontend-mobile/`

API client exports mirror the web app:

```1:24:iot-frontend-mobile/src/api/index.js
export { AuthApi, CustomerApi, TenantApi, DeviceApi, TelemetryApi, WidgetsBundleApi, WidgetTypeApi, DashboardApi, SimulatorDeviceApi, TransportApi }
```

Use just like web API clients:

```javascript
import { DeviceApi } from '../api'
const devices = await DeviceApi.getAll()
```

Project structure highlights:
- `src/screens/`: screens composing mobile UI
- `src/components/`: reusable presentational components
- `src/store/`: Redux store/actions/reducers
- `src/api/`: API clients

Note: Authentication flow and endpoints match the web app; token handling should align with mobile storage (e.g., AsyncStorage) as implemented in the app.

