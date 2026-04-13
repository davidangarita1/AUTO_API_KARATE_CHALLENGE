function fn() {
  var env = karate.env;
  karate.log('karate.env system property was:', env);
  if (!env) {
    env = 'dev';
  }
  var config = {
    env: env,
    baseUrl: 'https://api.demoblaze.com'
  }
  if (env == 'dev') {
  } else if (env == 'e2e') {
    // customize
  }
  return config;
}