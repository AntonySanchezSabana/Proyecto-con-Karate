function fn() {
  var env = karate.env; // get system property 'karate.env'
  karate.log('karate.env system property was:', env);
  if (!env) {
    env = 'dev';
  }

  // Cargar utilidades
  var DataGenerator = karate.read('classpath:utils/DataGenerator.js');

  var config = {
    env: env,
    myVarName: 'someValue',
    // Exponer las funciones generadoras
    dataGenerator: new DataGenerator()
  }

  if (env == 'dev') {
    config.serverRest = 'https://serverest.dev';
  } else if (env == 'cert') {
    config.serverRest = 'https://serverest.dev';
  }


  return config;
}