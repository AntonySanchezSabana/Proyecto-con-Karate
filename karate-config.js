// src/test/java/karate-config.js
function fn() {
  var env = karate.env || 'local';
  karate.log('karate.env =', env);

  // Base URL del Petstore v2 (se puede sobre-escribir por ENV).
  // swagger.json declara basePath /v2. Usaremos URL completa en config.
  var baseUrl = java.lang.System.getenv('PETSTORE_BASE_URL') || 'https://petstore.swagger.io/v2';

  // API Key: aunque Petstore es demo ("special-key"), trátala como secreto
  // y NO la hardcodees en repositorio.
  var apiKey = java.lang.System.getenv('PETSTORE_API_KEY'); // ej. "special-key"

  // Timeouts globales
  karate.configure('connectTimeout', 5000);
  karate.configure('readTimeout', 30000);

  // Pretty logs: útil en local; en CI conviene reducir ruido
  if (env === 'ci') {
    karate.configure('printEnabled', false);
    karate.configure('report', { showLog: false, showAllSteps: false });
  } else {
    karate.configure('logPrettyRequest', true);
    karate.configure('logPrettyResponse', true);
  }

  // Hook afterScenario para logear fallos (sin imprimir secretos)
  karate.configure('afterScenario', function() {
    if (karate.info.errorMessage) {
      karate.log('FAILED:', karate.info.scenarioName);
      karate.log('ERROR :', karate.info.errorMessage);
    }
  });

  // Config global
  var config = {
    env: env,
    baseUrl: baseUrl,
    apiKey: apiKey,
    defaultHeaders: {
      Accept: 'application/json'
    }
  };

  // Validación: para suites que requieren api_key, forzar existencia en CI
  if (env === 'ci' && !apiKey) {
    throw new Error('Falta PETSTORE_API_KEY en environment variables (usar GitHub Secrets).');
  }

  return config;
}
