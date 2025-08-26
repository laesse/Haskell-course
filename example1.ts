// shape.ts
type Shape =
  | { kind: "circle"; radius: number }
  | { kind: "rectangle"; width: number; height: number }
  | { kind: "triangle"; base: number; height: number };

const exhaustive = (a: never): never => {
  throw new Error();
};

function area(shape: Shape): number {
  switch (shape.kind) {
    case "circle":
      return Math.PI * shape.radius ** 2;
    case "rectangle":
      return shape.width * shape.height;
    case "triangle":
      return 0.5 * shape.base * shape.height;
    default:
      return exhaustive(shape);
  }
}

function describe(shape: Shape): string {
  return `Area is ${area(shape)}`;
}

console.log(describe({ kind: "circle", radius: 3 }));
console.log(describe({ kind: "rectangle", width: 4, height: 5 }));
console.log(describe({ kind: "triangle", base: 3, height: 6 }));

const myFunction = <t>(param1: t): t => param1;

// regular ts function
const add = (a: number, b: number): number => a + b;

const add2 = (a: number): number => a + 2;

const add2Alt = (a: number): number => add(2, a);

// with currying
const addC =
  (a: number) =>
  (b: number): number =>
    a + b;

const add2C = addC(2);

// currying the js pro way ;-)
const add2Pro = add.bind(add, 2);

const myList: number[] = [1, 2, 3];

const sumIter = (list: number[]) => {
  let sumVal = 0;
  for (let i = 0; i < list.length; i++) {
    sumVal += list[i];
  }
  return sumVal;
};

const sumRec = ([a, ...list]: number[]) => {
  if (list.length === 0) {
    return a;
  }
  return a + sumRec(list);
};

const sumTco =
  (acc: number) =>
  ([a, ...list]: number[]) => {
    if (list.length === 0) {
      return acc + a;
    }
    return sumTco(acc + a)(list);
  };

const sumReduce = (list: number[]) => list.reduce(add, 0);
