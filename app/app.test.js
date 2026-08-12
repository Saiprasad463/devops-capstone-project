const { add, greet } = require('./app');

test('add adds two numbers correctly', () => {
  expect(add(2, 3)).toBe(5);
});

test('greet returns a friendly greeting', () => {
  expect(greet('World')).toBe('Hello, World!');
});

test('greet throws when name is missing', () => {
  expect(() => greet()).toThrow('name is required');
});
