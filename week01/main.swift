// week01: 型と制御構文の再確認、配列・辞書・範囲
// このプログラムは、1CM1 の成績を並べ替えたり、合格した人を数えたり、名前から点数を引いたりします。

// MARK: - 概念 / Java / Swift
//
//  概念              Java                                Swift
//  定数              final int n = 5;                    let n = 5
//  変数              int n = 5;                          var n = 5
//  型推論            var n = 5;（Java 10 以降）           let n = 5
//  型注釈            int n = 5;                          let n: Int = 5
//  配列              int[] a = {1, 2};                   let a = [1, 2]
//                    List<Integer> a = List.of(1, 2);
//  要素数            a.length ／ a.size()                a.count
//  連想配列          Map<String, Integer> m              let m: [String: Int]
//  添字の繰り返し     for (int i = 0; i < n; i++)         for i in 0..<n
//  拡張for           for (int x : a)                     for x in a
//  条件付きの繰り返し  for の中に if                        for x in a where 条件
//  多分岐            switch (x) { case 1: ... break; }   switch x { case 1: ... }
//                    break を書かないと次に落ちる           break は不要。網羅していないとエラー
//  暗黙の型変換       int から double は自動               自動変換なし。Double(n) と書く

// MARK: - チェック関数
func check(_ name: String, _ condition: Bool) {
    print(condition ? "OK  \(name)" : "NG  \(name)")
}

// MARK: - 言語モードの確認
#if swift(>=6.0)
let isSwift6 = true
#else
let isSwift6 = false
#endif
check("Swift 6 の言語モード", isSwift6)

// MARK: - 読む
// 1.let と var、型注釈と型推論
// 1-1
let className = "1CM1"
var updateCount = 1
updateCount += 1
print("\(className) の成績表は \(updateCount) 回目の更新です")
// 1-2
let passingScore: Int = 60
let targetAverage = 75.5
print(type(of: passingScore), type(of: targetAverage)) // type(of:)変数の型名を出力
// print(passingScore + targetAverage) // この行のコメントを外すと何が起きますか?
print("目標平均との差: \(targetAverage - Double(passingScore))") // 明示的変換

// 2.配列
// 2-1
let names = ["電子太郎", "電子花子", "山田一郎", "佐藤みなみ", "グエン・アン"]
let scores = [82, 55, 91, 60, 72]   // names と同じ並びです→電子太郎82とペアリングしている
print("在籍 \(names.count) 名、点数 \(scores.count) 個") // count個数
print("先頭の人: \(names[0]) \(scores[0]) 点") // 先頭の人：電子太郎　82点
// 2-2
let ranking = scores.sorted(by: >)
print("sorted(by:) が返した配列: \(ranking)")
print("もとの scores: \(scores)")
// 2-3
var work = scores
work[1] = 65 // 電子花子の再テストの点数に書き換えます
work.sort()
print("sort() の後の work: \(work)")
print("もとの scores: \(scores)")


// 3.範囲と繰り返し
// 3-1
for i in 0..<names.count {
    print("\(i + 1)番 \(names[i]) \(scores[i]) 点")
}
// 3-2
for score in scores where score >= passingScore {
    print("合格点: \(score)")
}
// 3-3
var counted = 0
for score in scores {
    if score == 60 { continue }
    if score > 90 { break }
    counted += 1
}
print("counted = \(counted)")
// 実行する前に、いくつになるか予想してください


// 4.if と switch
// 4-1
let target = scores[1]
if target >= 80 {
    print("\(names[1]): よくできました")
} else if target >= passingScore {
    print("\(names[1]): 合格です")
} else {
    print("\(names[1]): 再テストです")
}
// 4-2
switch target {
case 90...100:
    print("評価 A")
case 80..<90:
    print("評価 B")
case passingScore..<80:
    print("評価 C")
default: // 例外処理は必ず記述
    print("評価 D")
}

// 5. 辞書
let scoreOf: [String: Int] = [
    "電子太郎": 82,
    "電子花子": 55,
    "山田一郎": 91,
    "佐藤みなみ": 60,
    "グエン・アン": 72,
]
print("辞書の件数: \(scoreOf.count)")
for (name, score) in scoreOf {
    print("\(name) \(score) 点")
}
// 上の for-in を3回実行して、並ぶ順番を見比べてください

// 次の行はコメントのままにしてあります。単元2（Optional）で外します
// print(scoreOf["電子太郎"])


// MARK: - 演習
// 演習1:
// 60点以上の者の名前を、names の並び順のまま passers に集める
// 0..<names.count で回して、if で選びます
var passers: [String] = []
for i in 0..<names.count {
    if scores[i] >= 60 {
        passers.append(names[i])
    }
}
check("演習1 合格者は4名", passers.count == 4)
check("演習1 並び順は names のまま", passers == ["電子太郎", "山田一郎", "佐藤みなみ", "グエン・アン"])


// 演習2
// scoreOf を for-in で回して、80点以上の人数を highScorers に入れてください
var highScorers = 0
for i in 0..<scores.count {
    if scores[i] >= 80 {
        highScorers += 1
    }
}
check("演習2 80点以上は2名", highScorers == 2)


// 演習3:
// scores の合計を total に、平均を average に入れてください
// average は Double です。Int のまま割ると小数点以下が消えます
var total = 0
var average = 0.0
for i in 0..<scores.count {
    // 合計
    total += scores[i]
    // 合計をダブルにキャスト
    total = Double(total)
    // 合計を個数で割って格納
    averege = total / scores.count
}
check("演習3 合計は360", total == 360)
check("演習3 平均は72.0", average == 72.0)
