CREATE DATABASE IF NOT EXISTS DB0512 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
 USE DB0512;
CREATE TABLE product(
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(225) NOT NULL,
    thumbnail VARCHAR(255),
    price DECIMAL(10, 2) NOT NULL DEFAULT 0,
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
); INSERT INTO product(
    title,
    thumbnail,
    price,
    content
)
VALUES(
    'Organic Apple',
    'apple.jpg',
    2.99,
    'Fresh organic apples from local farm.'
),(
    'Organic Banana',
    'banana.jpg',
    1.49,
    'Sweet and natural bananas.'
),(
    'Organic Carrot',
    'carrot.jpg',
    0.99,
    'Crunchy carrots, perfect for salad.'
),(
    'Organic Tomato',
    'tomato.jpg',
    1.89,
    'Juicy red tomatoes.'
),(
    'Organic Spinach',
    'spinach.jpg',
    1.29,
    'Fresh green spinach rich in iron.'
),(
    'Organic Potato',
    'potato.jpg',
    1.59,
    'Organic potatoes for healthy meals.'
),(
    'Organic Avocado',
    'avocado.jpg',
    3.49,
    'Rich in omega 3 fats.'
),(
    'Organic Mango',
    'mango.jpg',
    2.49,
    'Sweet tropical mango.'
),(
    'Organic Cucumber',
    'cucumber.jpg',
    1.19,
    'Crisp and refreshing cucumber.'
),(
    'Organic Lettuce',
    'lettuce.jpg',
    1.09,
    'Crispy green lettuce.'
),(
    'Organic Eggplant',
    'eggplant.jpg',
    1.79,
    'Soft and delicious eggplants.'
),(
    'Organic Onion',
    'onion.jpg',
    1.29,
    'Strong and healthy onions.'
),(
    'Organic Garlic',
    'garlic.jpg',
    0.89,
    'Powerful immune booster.'
),(
    'Organic Pepper',
    'pepper.jpg',
    2.59,
    'Spicy organic peppers.'
),(
    'Organic Orange',
    'orange.jpg',
    2.19,
    'Citrus fruit rich in vitamin C.'
),(
    'Organic Grapes',
    'grapes.jpg',
    3.09,
    'Sweet seedless grapes.'
),(
    'Organic Pear',
    'pear.jpg',
    2.39,
    'Juicy organic pears.'
),(
    'Organic Strawberry',
    'strawberry.jpg',
    3.59,
    'Fresh red strawberries.'
),(
    'Organic Blueberry',
    'blueberry.jpg',
    4.19,
    'Rich in antioxidants.'
),(
    'Organic Kiwi',
    'kiwi.jpg',
    2.79,
    'Tart and sweet kiwi.'
),(
    'Organic Watermelon',
    'watermelon.jpg',
    5.49,
    'Refreshing watermelon.'
),(
    'Organic Pineapple',
    'pineapple.jpg',
    4.29,
    'Tropical and sweet pineapple.'
),(
    'Organic Papaya',
    'papaya.jpg',
    3.89,
    'Ripe organic papaya.'
),(
    'Organic Lemon',
    'lemon.jpg',
    1.99,
    'Sour lemons rich in vitamin C.'
),(
    'Organic Coconut',
    'coconut.jpg',
    4.59,
    'Natural coconut water and meat.'
),(
    'Organic Corn',
    'corn.jpg',
    1.49,
    'Sweet and juicy corn.'
),(
    'Organic Pumpkin',
    'pumpkin.jpg',
    2.99,
    'Perfect for soup and pies.'
),(
    'Organic Beans',
    'beans.jpg',
    1.79,
    'Healthy source of protein.'
),(
    'Organic Peas',
    'peas.jpg',
    1.69,
    'Small but nutritious peas.'
),(
    'Organic Broccoli',
    'broccoli.jpg',
    2.49,
    'Fresh green broccoli.'
),(
    'Organic Cabbage',
    'cabbage.jpg',
    1.59,
    'Crunchy cabbage.'
),(
    'Organic Chilli',
    'chilli.jpg',
    1.99,
    'Hot and spicy chillies.'
),(
    'Organic Radish',
    'radish.jpg',
    1.39,
    'Crunchy and tangy radish.'
),(
    'Organic Celery',
    'celery.jpg',
    1.89,
    'Crisp organic celery.'
),(
    'Organic Beetroot',
    'beetroot.jpg',
    2.19,
    'Rich in natural iron.'
),(
    'Organic Cauliflower',
    'cauliflower.jpg',
    2.29,
    'Healthy cauliflower.'
);