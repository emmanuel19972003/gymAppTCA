// BooksApi.js
import { error } from 'console';
import fs from "fs";
import path from 'path';

class BooksApi {

    constructor(mainApp) {
        this.app = mainApp;
        this.setupEndpoints();
    }

    setupEndpoints() {
        this.setGetBooks();
        this.setGetBookById();
        this.setGetBookByTitle();
        this.setAddBook();
    }

    readData() {
        try {
            const data = fs.readFileSync("./jsonsData/db.json");
            return JSON.parse(data);
        } catch {
            console.log(error);
            return { libros: [] };
        }
    }

    writeData(data) {
        try {
            fs.writeFileSync("./jsonsData/db.json", JSON.stringify(data));
        } catch {
            console.log(error);
        }
    }

    setGetBookByTitle() {
        this.app.get("/books/title/:titulo", (req, res) => {
            const data = this.readData();
            const titulo = req.params.titulo;
            const book = data.libros.find((libros) => libros.titulo === titulo);
            if (!book) {
                return res.status(404).json({ error: "Book not found" });
            }
            res.json(book)
        })
    }

    setGetBooks() {
        this.app.get("/books", (req, res) => {
            const data = this.readData();
            res.json(data);
        })
    }

    setGetBookById() {
        this.app.get("/books/:id", (req, res) => {
            const data = this.readData();
            const id = parseInt(req.params.id);
            const book = data.libros.find((libros) => libros.id === id);
            if (!book) {
                return res.status(404).json({ error: "Book not found" });
            }
            res.json(book)
        })
    }

    setAddBook() {
        this.app.post("/books", (req, res) => {
            const data = this.readData();
            const body = req.body;
            const newBook = {
                id: data.libros.length + 1,
                ...body,
            };
            data.libros.push(newBook);
            this.writeData(data);
            res.json(newBook);
        })
    }

}

export default BooksApi;

