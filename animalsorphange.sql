-- Create Database
CREATE DATABASE AnimalsOrphanageDB;
USE AnimalsOrphanageDB;

-- Table for Species
CREATE TABLE Species (
    species_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT
);

-- Table for Caretakers
CREATE TABLE Caretakers (
    caretaker_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) UNIQUE,
    email VARCHAR(100) UNIQUE,
    hire_date DATE NOT NULL
);

-- Table for Animals
CREATE TABLE Animals (
    animal_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT CHECK (age >= 0),
    gender ENUM('Male','Female') NOT NULL,
    date_rescued DATE NOT NULL,
    species_id INT,
    caretaker_id INT,
    FOREIGN KEY (species_id) REFERENCES Species(species_id),
    FOREIGN KEY (caretaker_id) REFERENCES Caretakers(caretaker_id)
);

-- Table for Adopters
CREATE TABLE Adopters (
    adopter_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) UNIQUE,
    email VARCHAR(100) UNIQUE,
    address VARCHAR(200) NOT NULL
);

-- Table for Adoptions (Many-to-Many)
CREATE TABLE Adoptions (
    adoption_id INT AUTO_INCREMENT PRIMARY KEY,
    animal_id INT,
    adopter_id INT,
    adoption_date DATE NOT NULL,
    FOREIGN KEY (animal_id) REFERENCES Animals(animal_id),
    FOREIGN KEY (adopter_id) REFERENCES Adopters(adopter_id),
    UNIQUE (animal_id, adopter_id) -- Prevent duplicate adoption entries
);

-- Table for Medical Records
CREATE TABLE Medical_Records (
    record_id INT AUTO_INCREMENT PRIMARY KEY,
    animal_id INT,
    visit_date DATE NOT NULL,
    diagnosis TEXT,
    treatment TEXT,
    vet_name VARCHAR(100),
    FOREIGN KEY (animal_id) REFERENCES Animals(animal_id)
);
