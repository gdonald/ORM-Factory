use lib 'lib';
use BDD::Behave;
use Text::Inflector;
use ORM::Factory;

Text::Inflector.inflections: { .acronym('API') };

describe 'factory class names', {
  before-each {
    ORM::Factory.reload;
    ORM::Factory.set-allow-class-lookup(False);
    define {
      .factory: 'api-key', { ; };
      .factory: 'api_token', { ; };
    };
  }

  after-each {
    ORM::Factory.set-allow-class-lookup(True);
  }

  it 'keep an acronym the app registers with Text::Inflector', {
    expect(ORM::Factory.factory-by-name('api-key').class-name).to.eq('APIKey');
  }

  it 'keep the acronym in an underscored name', {
    expect(ORM::Factory.factory-by-name('api_token').class-name).to.eq('APIToken');
  }
}
