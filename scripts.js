alert("JavaScript virker!");

const pizzas = [
    "Image/Supreme_pizza.jpg",
    "Image/pizza3.jpg"
];

let currentPizza = 0;

function nextPizza() {
    currentPizza++;

    if (currentPizza >= pizzas.length) {
        currentPizza = 0;
    }

    document.getElementById("pizzaImage").src = pizzas[currentPizza];
}

function previousPizza() {
    currentPizza--;

    if (currentPizza < 0) {
        currentPizza = pizzas.length - 1;
    }

    document.getElementById("pizzaImage").src = pizzas[currentPizza];
}