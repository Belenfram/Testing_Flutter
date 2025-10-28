import http from 'k6/http';
import { check, sleep } from 'k6';
import { Rate } from 'k6/metrics';

// Métrica personalizada: tasa de error
const errorRate = new Rate('errors');

// Configuración de escenarios de carga
export const options = {
  stages: [
    { duration: '30s', target: 10 },  // Ramp-up: 0 a 10 usuarios en 30s
    { duration: '1m', target: 10 },   // Mantener: 10 usuarios por 1 min
    { duration: '30s', target: 50 },  // Spike: subir a 50 usuarios
    { duration: '1m', target: 50 },   // Mantener: 50 usuarios por 1 min
    { duration: '30s', target: 0 },   // Ramp-down: bajar a 0 usuarios
  ],
  thresholds: {
    http_req_duration: ['p(95)<500', 'p(99)<1000'], // 95% < 500ms, 99% < 1000ms
    http_req_failed: ['rate<0.05'],  // Tasa de error < 5%
    errors: ['rate<0.05'],
  },
};

// URL base de la API a probar
const BASE_URL = 'https://jsonplaceholder.typicode.com';

export default function () {
  // Test 1: GET - Listar posts
  let res1 = http.get(`${BASE_URL}/posts`);
  check(res1, {
    'GET /posts - status 200': (r) => r.status === 200,
    'GET /posts - tiene datos': (r) => r.json().length > 0,
  }) || errorRate.add(1);

  sleep(1);

  // Test 2: GET - Obtener post específico
  let res2 = http.get(`${BASE_URL}/posts/1`);
  check(res2, {
    'GET /posts/1 - status 200': (r) => r.status === 200,
    'GET /posts/1 - tiene título': (r) => r.json().title !== undefined,
  }) || errorRate.add(1);

  sleep(1);

  // Test 3: POST - Crear post
  const payload = JSON.stringify({
    title: 'Test Post',
    body: 'This is a test post from k6',
    userId: 1,
  });

  const params = {
    headers: {
      'Content-Type': 'application/json',
    },
  };

  let res3 = http.post(`${BASE_URL}/posts`, payload, params);
  check(res3, {
    'POST /posts - status 201': (r) => r.status === 201,
    'POST /posts - retorna ID': (r) => r.json().id !== undefined,
  }) || errorRate.add(1);

  sleep(1);

  // Test 4: PUT - Actualizar post
  let res4 = http.put(`${BASE_URL}/posts/1`, payload, params);
  check(res4, {
    'PUT /posts/1 - status 200': (r) => r.status === 200,
  }) || errorRate.add(1);

  sleep(1);

  // Test 5: DELETE - Eliminar post
  let res5 = http.del(`${BASE_URL}/posts/1`);
  check(res5, {
    'DELETE /posts/1 - status 200': (r) => r.status === 200,
  }) || errorRate.add(1);

  sleep(1);
}

// Función de resumen al final
export function handleSummary(data) {
  return {
    'performance_tests/results.json': JSON.stringify(data),
    stdout: textSummary(data, { indent: ' ', enableColors: true }),
  };
}

function textSummary(data, options) {
  return `
========================================
  Resumen de Prueba de Carga - API
========================================

Duración total: ${data.state.testRunDurationMs / 1000}s
Peticiones totales: ${data.metrics.http_reqs.values.count}
Peticiones/segundo: ${data.metrics.http_reqs.values.rate.toFixed(2)}

Tiempos de respuesta:
  - Promedio: ${data.metrics.http_req_duration.values.avg.toFixed(2)}ms
  - Mínimo: ${data.metrics.http_req_duration.values.min.toFixed(2)}ms
  - Máximo: ${data.metrics.http_req_duration.values.max.toFixed(2)}ms
  - Mediana (p50): ${data.metrics.http_req_duration.values['p(50)'].toFixed(2)}ms
  - p95: ${data.metrics.http_req_duration.values['p(95)'].toFixed(2)}ms
  - p99: ${data.metrics.http_req_duration.values['p(99)'].toFixed(2)}ms

Tasa de error: ${(data.metrics.http_req_failed.values.rate * 100).toFixed(2)}%
Checks exitosos: ${(data.metrics.checks.values.rate * 100).toFixed(2)}%

Estado de umbrales:
${Object.entries(data.metrics)
  .filter(([_, metric]) => metric.thresholds)
  .map(([name, metric]) => {
    const passed = Object.values(metric.thresholds).every(t => t.ok);
    return `  - ${name}: ${passed ? '✅ PASÓ' : '❌ FALLÓ'}`;
  })
  .join('\n')}

========================================
`;
}