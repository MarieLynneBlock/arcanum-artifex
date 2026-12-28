Use `map`. This is a code idiom you could change in a minute, so it does not need a scored comparison.

```js
const names = users.map(user => user.name);
```

`map` says what you are doing: turning each user into one name. It returns a new array of the same length, with no accumulator to declare and mutate, so there is less to get wrong.

`forEach` with `push` is the better fit only when the loop does something other than build that array, such as logging or writing to something else. If you need to skip some users, use `filter` and then `map` rather than a conditional `push`.
