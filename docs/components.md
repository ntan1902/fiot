## React Components (Web)

Components are located under `iot-frontend/src/components` and `src/pages`.

Below is a non-exhaustive list of exported components and their primary purpose. Refer to the source files for full prop details.

### Device Components

```1:46:iot-frontend/src/components/device/Devices.js
export default Devices // Lists devices, shows CreateDeviceModal for TENANT role
```

```1:279:iot-frontend/src/components/device/DeviceListTable.js
export default DeviceListTable // Table view with actions
```

```1:353:iot-frontend/src/components/device/InfoDeviceModal.js
export default InfoDeviceModal // Edit device details (AntD Form)
```

```1:338:iot-frontend/src/components/device/CreateDeviceModal.js
// Create device dialog (AntD Form)
```

```1:232:iot-frontend/src/components/device/DeviceAttributes.js
export default DeviceAttributes // Show and update attributes
```

```1:48:iot-frontend/src/components/device/DeviceLatestTelemetry.js
export default DeviceLatestTelemetry // Latest telemetry view
```

### Dashboard Components

```1:/* ... */:iot-frontend/src/components/dashboard
// Grid and dashboard configuration components
```

### Widgets Bundle and Widget Types

```1:54:iot-frontend/src/components/widgets-bundle/WidgetsBundles.js
export default WidgetsBundles
```

```1:309:iot-frontend/src/components/widgets-bundle/WidgetsBundleListTable.js
export default WidgetsBundleListTable
```

```1:162:iot-frontend/src/components/widget-type/WidgetTypesGrid.js
export default WidgetTypesGrid
```

### Rule Chain and Rule Node

```1:66:iot-frontend/src/components/rule-chain/RuleChains.js
export default RuleChains
```

```1:542:iot-frontend/src/components/rule-node/RuleNodes.js
export default RuleNodes
```

### Layout and Navigation

```1:136:iot-frontend/src/components/layout/LayoutEntity.js
export default LayoutEntity
```

```1:210:iot-frontend/src/components/layout/Layouts.js
export default Layouts
```

### Users and Tenants

```1:31:iot-frontend/src/components/user/Users.js
export default Users
```

```1:55:iot-frontend/src/components/tenant/Tenants.js
export default Tenants
```

### Example Widgets

```1:81:iot-frontend/src/components/example-widgets/charts/ExLineChart.js
export default ExLineChart
```

```1:73:iot-frontend/src/components/example-widgets/analogue-gauges/ExRadialGauge.js
export default ExRadialGauge
```

### Usage Pattern

```javascript
import Devices from '../components/device/Devices'
// inside a route
<Devices />
```

## Pages

High-level pages are under `iot-frontend/src/pages` and typically compose components listed above. See the directory for specific page exports like `devices`, `dashboards`, `tenants`, etc.

