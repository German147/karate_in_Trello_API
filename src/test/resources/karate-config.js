function fn() {

  var env = karate.env || 'dev';
  karate.log('Running Karate tests on env:', env);

  var config = {};

  if (env === 'dev') {
    config = read('classpath:config/trello.yaml');
  } else {
    config.trello = {
      baseUrl: karate.properties['trello.baseUrl'],
      key: karate.properties['trello.key'],
      token: karate.properties['trello.token']
    };
  }

  // 🔒 Validación temprana (best practice)
  if (!config.trello || !config.trello.key || !config.trello.token) {
    karate.fail('Trello API credentials are missing. Set ENV vars or trello.yaml');
  }

  return config;
}
