

function* infinityGen() {
    let i = 1;
    while(true) yield i++;
}

const infinity = infinityGen()

for(const i of infinity) {
    if(i === 21) {
        console.log("got him")
console.log(infinity.next())
        break;
    }
}
console.log(infinity.next())
