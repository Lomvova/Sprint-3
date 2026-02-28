//
//  ViewController.swift
//  Counter
//
//  Created by Владимир on 26.02.2026.
//

import UIKit

class ViewController: UIViewController {
//Цифра счётчика
    private var counter: Int = 0
    
    private static let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        formatter.locale = Locale()
        return formatter
    }()
// Дата и время Изменений
    private func appendToHistory(message: String) {
        // 1. Дата
        let timestamp = Self.dateFormatter.string(from: Date())
        
        // 2. Запись
        let newEntry = "[\(timestamp)]: \(message)\n"
        
        // 3. Обновляем текст
        history.text.append(newEntry)
        
        // 4. Прокрутка
        DispatchQueue.main.async {
            let location = self.history.text.count - 1
            let range = NSRange(location: max(0, location), length: 1)
            self.history.scrollRangeToVisible(range)
        }
    }
    
// Кнопка Плюс
    @IBAction func buttonPlus(_ sender: Any) {
        print("Нажатие +")
        
        counter += 1
        label.text = "Значение счётчика: \(counter)"
        appendToHistory(message: "значение изменено на +1")
    }
    
    @IBOutlet weak var buttonTPlus: UIButton!
    
// Кнопка Минус
    @IBAction func buttonMinus(_ sender: Any) {
        print("Нажатие -")
        
        if counter > 0 {
                    counter -= 1
                    label?.text = "Значение счётчика: \(counter)"
                    appendToHistory(message: "значение изменено на -1")
                } else {
                    appendToHistory(message: "попытка уменьшить значение счётчика ниже 0")
                }

    }
    
    @IBOutlet weak var buttonTMinus: UIButton!
    
// Кнопка Обнулить
    @IBAction func nullButton(_ sender: Any) {
        print("Обнулить")
       
        counter = 0
        label.text = "Значение счётчика: \(counter)"
        appendToHistory(message: "значение сброшено")

    }
    
    @IBOutlet weak var nullTButton: UIButton!
    
//Счётчик
    @IBOutlet weak var label: UILabel!
    
//История изменений
    @IBOutlet weak var history: UITextView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        label?.text = "\(counter)"
        history?.text = "История изменений:\n"
//Цвет
        label.backgroundColor = .gray
        
        buttonTPlus.backgroundColor = .red
        
        buttonTMinus.backgroundColor = .blue

        nullTButton.backgroundColor = .brown
        
    }

}

