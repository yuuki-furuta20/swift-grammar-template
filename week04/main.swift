// week04 の演習を終えた main.swift を、このファイルに Upload files で上書きしてください。
// 教材コードは swift-grammar-code の week04/main.swift を Raw 表示から全選択コピーして Xcode に貼ります。
// week04: 構造体とクラス
// このプログラムは、名前と点数のような「いくつかの値」を1つにまとめて扱う書き方を練習します。
//
// 使い方
//   1. week04 のプロジェクト Swift_week04 の main.swift を開く
//   2. 中身をすべて消し、このファイルの内容を貼り付ける
//   3. ⌘R で実行する。最初の行に「OK  Swift 6 の言語モード」が出れば準備完了
//   4. 授業で打つコードは、いつも一番下に足していく

// MARK: - チェック関数（毎週の教材コードの先頭に、これと同じものが入っています）

func check(_ name: String, _ condition: Bool) {
    print(condition ? "OK  \(name)" : "NG  \(name)")
}

// MARK: - 言語モードの確認（最初の行が NG なら、Build Settings の Swift Language Version を Swift 6 にしてください）

#if swift(>=6.0)
let isSwift6 = true
#else
let isSwift6 = false
#endif
check("Swift 6 の言語モード", isSwift6)

// MARK: - ここから下に、授業で打つコードを足していきます
//今日の着地点

struct Student {
    var name: String
    var score: Int
}
let taro = Student(name: "電子太郎", score: 82)
print("\(taro.name)は \(taro.score) 点です")   // 電子太郎は 82 点です


//練習1
struct Subject {
    var title: String
    var hours: Int
}

let grammar = Subject(title: "Swift", hours: 120)
print(grammar.title) // Swift




//練習2
struct Item {
    var name: String
    var price: Int
}

let pen = Item(name: "ボールペン", price: 120)
print("\(pen.name)は \(pen.price) 円です") // ボールペンは 120 円です



//練習3
struct Book {
    var title: String
    var pages: Int
}

let book = Book(title: "Swift入門", pages: 320)
print("\(book.title)は \(book.pages) ページです") // Swift入門は 320 ページです



//見ないで書く
/* struct Student {
    var name: String
    var score: Int
}
let taro = Student(name: "電子太郎", score: 82)
print("\(taro.name)は \(taro.score) 点です") */



//ステップ１
var jiro = Student(name: "電子次郎", score: 58)
jiro.score = 72
print(jiro.score)




//ステップ２
let before = Student(name: "電子花子", score: 55)
var after = before
after.score = 75
print(before.score)
print(after.score)



//練習2  1
struct Drink {
    var name: String
    var price: Int
}
var tea = Drink(name: "お茶", price: 150)
tea.price = 120
print(tea.price) // 120




//練習２  2
let coffee = Drink(name: "コーヒー", price: 200)
var iceCoffee = coffee
iceCoffee.name = "アイスコーヒー"
print(coffee.name) // コーヒー
print(iceCoffee.name) // アイスコーヒー


//ステップ３(class学習）
class Card {
    var name: String
    var score: Int
    init(name: String, score: Int) {
        self.name = name
        self.score = score
    }
}


//ステップ４
let card = Card(name: "電子太郎", score: 82)  //インスタンス
print("\(card.name)は \(card.score) 点です")  //電子太郎は82点です


//ステップ５
let sameCard = card //インスタンス（参照）のコピー
sameCard.score = 90
print(card.score) //90


//練習３
class Room {
    var name: String
    var seats: Int
    init(name: String, seats: Int) {
        self.name = name
        self.seats = seats
    }
}
let room = Room(name: "301教室", seats: 40)
let sameRoom = room
sameRoom.seats = 42
print(room.seats) // 42



//練習４
class Club {
    var name: String
    var members: Int
    init(name: String, members: Int) {
        self.name = name
        self.members = members
    }
}
let club = Club(name: "軽音部", members: 12)
print("\(club.name)は \(club.members) 人です")   // 軽音部は 12 人です


