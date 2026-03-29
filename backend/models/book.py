class Book:
    def __init__(self, id, title, author, category, price, discount, image_url):
        self.id = id
        self.title = title
        self.author = author
        self.category = category
        self.price = price
        self.discount = discount
        self.image_url = image_url

    def to_dict(self):
        return {
            "id": self.id,
            "title": self.title,
            "author": self.author,
            "category": self.category,
            "price": self.price,
            "discount": self.discount,
            "image_url": self.image_url
        }
