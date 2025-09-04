## IoT Gateway

Gateway configuration file: `iot-gateway/src/config/iot_gateway.yaml`

### YAML Structure

```yaml
iot:
  host: <mqtt-host>
  port: <mqtt-port>
  protocolVersion: 4
  telemetryRequestTopic: /v1/devices/telemetry/request
  gwTelemetryRequestTopic: /v1/gateway/telemetry/request
  security:
    accessToken: "<access-token>"
connectors:
  - name: MQTT Broker Connector
    type: mqtt
    config: mqtt.json
  - name: Rest Connector
    type: rest
    config: rest.json
```

### GatewayService

```1:51:iot-gateway/src/service/gateway_service.js
class GatewayService {
    constructor({iot = {}, connectors = []}) {
        this.mqttClient = new MqttClient(iot);
        this.telemetryRequestTopic = iot["telemetryRequestTopic"];
        this.gwTelemetryRequestTopic = iot["gwTelemetryRequestTopic"];
        this.accessToken = iot["security"]["accessToken"];
        connectors.forEach(connector => {
            const connectorClass = DynamicClass.getConnectorClass(connector.type, connector.config, this);
            connectorClass.run();
        })
    }

    sendTelemetry(convertedData) { /* publishes to telemetryRequestTopic */ }
    gwSendTelemetry(convertedData) { /* publishes to gwTelemetryRequestTopic */ }
}
```

### Connectors

Connector class selection is dynamic:

```1:18:iot-gateway/src/service/dynamic_class.js
const connectorsMapping = { "modbus": ModbusConnector, "mqtt": MqttConnector, "rest": RestConnector };
```

Config files are resolved by name:

```1:19:iot-gateway/src/service/dynamic_config.js
const connectorConfigMapping = { "modbus.json": master, "mqtt.json": mqtt, "rest.json": rest };
```

#### MQTT Connector

Config: `src/config/mqtt.json`

```1:43:iot-gateway/src/config/mqtt.json
{ "broker": { "host": "127.0.0.1", "port": 1883, /* ... */ },
  "mapping": [ { "topicFilter": "/v1/devices/gateway/telemetry", "converter": { "deviceNameExpression": "${serialNumber}", "deviceLabelExpression": "${sensorLabel}", "timeseries": [ {"type":"double","key":"temperature","value":"${temp}"} ] } } ] }
```

Behavior:
- Subscribes to each `topicFilter` and on message converts payload using `converter` expressions.
- Sends gateway telemetry via `gwSendTelemetry`.

#### REST Connector

Config: `src/config/rest.json`

```1:49:iot-gateway/src/config/rest.json
{ "host": "127.0.0.1", "port": "5000", "mapping": [ { "endpoint": "/device1", "HTTPMethods": ["POST","GET"], "converter": { "deviceNameExpression": "Device ${name}", "timeseries": [ {"type":"double","key":"temperature","value":"${temp}"} ] } } ] }
```

Behavior:
- Spins up Express on configured host/port.
- Registers handlers for each method/endpoint and converts request body/query to telemetry.

Example request:

```bash
curl -X POST http://127.0.0.1:5000/device1 -H "Content-Type: application/json" -d '{"name":"S1","temp":22.5,"hum":40}'
```

#### Modbus Connector

Config: `src/config/modbus.json`

```1:27:iot-gateway/src/config/modbus.json
{ "master": { "slaves": [ { "host": "127.0.0.1", "port": 50200, "unitId": 1, "deviceName": "Temperature Sensor", "timeseries": [ { "key": "temperature", "type": "long", "functionCode": 3, "registerCount": 1, "address": 0 } ] } ] } }
```

Behavior:
- Polls Modbus registers for each configured slave on an interval and publishes telemetry.

