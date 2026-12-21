// week05 の演習を終えた main.swift を、このファイルに Upload files で上書きしてください。
// 教材コードは swift-grammar-code の week05/main.swift を Raw 表示から全選択コピーして Xcode に貼ります。


// week05: 列挙型と switch
// このプログラムは、決まった選択肢から1つを選ぶ型（列挙型）と、それを switch で分ける書き方を練習します。
//
// 使い方
//   1. week05 のプロジェクト Swift_week05 の main.swift を開く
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

// ステップ１
enum Grade {
    case good
    case pass
    case fail
}



// ステップ２
let grade = Grade.pass
print(grade)



// ステップ３
switch grade {
case .good: print("よくできました")
case .pass: print("合格です")
case .fail: print("再テストです")
}



// 練習1

enum Signal {
    case red
    case yellow
    case green
}

let signal = Signal.green
print(signal) // green

switch signal {
case .red: print("止まれ")
case .yellow: print("注意")
case .green: print("進め") // 進め
}


// 練習２

enum Weather {
    case sunny
    case cloudy
    case rainy
}

let today = Weather.rainy
print(today) // rainy

switch today {
case .sunny: print("晴れ")
case .cloudy: print("くもり")
case .rainy: print("雨") // 雨
}


// 着地点
enum Grade1 {
    case good1
    case pass1
    case fail1
}
let grade1 = Grade1.pass1
switch grade1 {
case .good1: print("よくできました")
case .pass1: print("合格です")
case .fail1: print("再テストです")
}



// week2 練習1

let age = 8
print(age) // 8
switch age {
case 0...5: print("無料")
case 6...12: print("子ども料金") // 子ども料金
default: print("大人料金")
}



// week2 練習2

let battery = 35
switch battery {
case 50...100: print("十分です")
case 20..<50: print("少なくなっています")
default: print("充電してください")
}


// 今日の着地点
func judgeGrade(score: Int) -> Grade {
    switch score {
    case 80...100: return .good
    case 60..<80: return .pass
    default: return .fail
    }
}
print(judgeGrade(score: 72))

let result = judgeGrade(score: 91)
print(result)
switch result {
case .good: print("よくできました")
case .pass: print("合格です")
case .fail: print("再テストです")
}


//　練習3

enum Ticket {
    case free
    case child
    case adult
}

func judgeTicket(age: Int) -> Ticket {
    switch age {
    case 0...5: return .free
    case 6...12: return .child
    default: return .adult
    }
}

print(judgeTicket(age: 30)) // adult



// 練習4

enum Power {
    case high
    case middle
    case low
}

func judgePower(battery: Int) -> Power {
    switch battery {
    case 50...100: return .high
    case 20..<50: return .middle
    default: return .low
    }
}
