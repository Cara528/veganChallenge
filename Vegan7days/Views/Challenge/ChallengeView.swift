//
//  ChallengeView.swift
//  Vegan7days
//
//  Created by Cara Hsu on 2025/3/9.
//

import SwiftUI

struct ChallengeView: View {
    let day: String
    let index: Int
    var onBack: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .center, spacing: 16) {

                // MARK: - 頂部圖片與標題
                ZStack(alignment: .topLeading) {
                    ZStack(alignment: .bottomLeading) {
                        Color.clear
                            .frame(maxWidth: .infinity)
                            .frame(height: 320)
                            .overlay(
                                Image("vegan_restaurant")
                                    .resizable()
                                    .scaledToFill()
                            )
                            .clipped()

                        LinearGradient(
                            colors: [.clear, Color(hex: "FFFFFF")],
                            startPoint: .center,
                            endPoint: .bottom
                        )
                        .frame(maxWidth: .infinity)
                        .frame(height: 320)

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Day \(index + 1)")
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundColor(Color(hex: "253900"))
                                .padding(.horizontal, 12)
                                .padding(.vertical, 4)
                                .background(Color.white)
                                .clipShape(Capsule())

                            Text(day)
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(Color(hex: "303030"))
                        }
                        .padding(16)
                    }
                    .frame(height: 320)

                    // 上方按鈕
                    HStack {
                        Button(action: onBack) {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(Color(hex: "303030"))
                                .frame(width: 44, height: 44)
                                .background(Color.white)
                                .clipShape(Circle())
                                .shadow(color: .black.opacity(0.1), radius: 4, y: 2)
                        }

                        Spacer()

                        Button(action: {
                            // TODO: 書籤功能
                        }) {
                            Image(systemName: "bookmark")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(Color(hex: "303030"))
                                .frame(width: 44, height: 44)
                                .background(Color.white)
                                .clipShape(Circle())
                                .shadow(color: .black.opacity(0.1), radius: 4, y: 2)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                }
                .frame(height: 320)
                .clipped()

                // MARK: - 今天的任務
                HStack(alignment: .center, spacing: 14) {
                    ZStack {
                        Circle()
                            .fill(Color(hex: "E6F3E6"))
                            .frame(width: 48, height: 48)

                        Image(systemName: "leaf.fill")
                            .font(.system(size: 20))
                            .foregroundColor(Color(hex: "53B175"))
                    }

                    VStack(alignment: .leading, spacing: 6) {
                        Text("今天的任務")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(Color(hex: "53B175"))

                        Text(getChallengeContent(for: day))
                            .font(.system(size: 16))
                            .foregroundColor(Color(hex: "303030"))
                            .lineSpacing(4)
                            .fixedSize(horizontal: false, vertical: true)
                    }

                    Spacer(minLength: 0)
                }
                .padding(16)
                .background(Color.white)
                .cornerRadius(16)
                .shadow(color: .black.opacity(0.05), radius: 8, y: 3)
                .padding(.horizontal, 16)

                // MARK: - 任務說明（含小提醒、推薦工具）
                if !getMissionDetail(for: day).intro.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("任務說明")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(Color(hex: "303030"))

                        Text(getMissionDetail(for: day).intro)
                            .font(.system(size: 16))
                            .foregroundColor(Color(hex: "303030"))
                            .lineSpacing(4)
                            .fixedSize(horizontal: false, vertical: true)

                        VStack(alignment: .leading, spacing: 8) {
                            ForEach(getMissionDetail(for: day).tips, id: \.self) { tip in
                                HStack(alignment: .top, spacing: 8) {
                                    Text("•")
                                    Text(tip)
                                }
                                .font(.system(size: 16))
                                .foregroundColor(Color(hex: "303030"))
                            }
                        }

                        if let reminder = getMissionReminder(for: day) {
                            HStack(alignment: .top, spacing: 12) {
                                ZStack {
                                    Circle()
                                        .fill(Color(hex: "D4EBD4"))
                                        .frame(width: 36, height: 36)

                                    Image(systemName: "lightbulb.fill")
                                        .font(.system(size: 16))
                                        .foregroundColor(Color(hex: "53B175"))
                                }

                                VStack(alignment: .leading, spacing: 6) {
                                    Text("小提醒")
                                        .font(.system(size: 15, weight: .semibold))
                                        .foregroundColor(Color(hex: "3A7A3A"))

                                    Text(reminder)
                                        .font(.system(size: 15))
                                        .foregroundColor(Color(hex: "303030"))
                                        .lineSpacing(4)
                                        .fixedSize(horizontal: false, vertical: true)
                                }
                            }
                            .padding(14)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(hex: "EEF7EE"))
                            .cornerRadius(14)
                        }

                        if !getRecommendedTools(for: day).isEmpty {
                            Divider()

                            Text("推薦工具")
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(Color(hex: "303030"))

                            HStack(spacing: 10) {
                                ForEach(getRecommendedTools(for: day)) { tool in
                                    HStack(spacing: 10) {
                                        RoundedRectangle(cornerRadius: 10)
                                            .fill(Color(hex: "F2F2F2"))
                                            .frame(width: 40, height: 40)
                                            .overlay(
                                                Image(systemName: tool.symbol)
                                                    .foregroundColor(Color(hex: "53B175"))
                                            )

                                        VStack(alignment: .leading, spacing: 2) {
                                            Text(tool.name)
                                                .font(.system(size: 14, weight: .semibold))
                                                .foregroundColor(Color(hex: "303030"))
                                            Text(tool.desc)
                                                .font(.system(size: 12))
                                                .foregroundColor(Color(hex: "8D8D8D"))
                                                .lineLimit(1)
                                                .minimumScaleFactor(0.8)
                                        }
                                    }
                                    .padding(10)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(Color.white)
                                    .cornerRadius(12)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color(hex: "E8E8E8"))
                                    )
                                }
                            }
                        }
                    }
                    .padding(16)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.white)
                    .cornerRadius(16)
                    .shadow(color: .black.opacity(0.05), radius: 8, y: 3)
                    .padding(.horizontal, 16)
                }

                // MARK: - 完成任務按鈕
                Button {
                    print("Done!")
                } label: {
                    HStack(spacing: 8) {
                        Text("完成任務")
                            .font(.system(size: 17, weight: .semibold))
                        Image(systemName: "checkmark")
                            .font(.system(size: 15, weight: .bold))
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color(hex: "5C8E00"))
                    .cornerRadius(16)
                    .shadow(color: .black.opacity(0.1), radius: 6, y: 3)
                    .padding(.horizontal, 16)
                }
                .padding(.top, 4)
            }
            .padding(.bottom, 24)
        }
    }

    // MARK: - 資料函式

    func getMissionDetail(for day: String) -> (intro: String, tips: [String]) {
        switch day {
        case "發現 Vegan 料理":
            return (
                "試著在附近的餐廳、熟食店或便利商店，尋找有提供 Vegan 選項的餐點。你可以：",
                ["先看菜單上有沒有標示「Vegan」", "詢問店員是否能客製成全植物餐點"]
            )
        case "認識 Vegan 創作者":
            return (
                "選擇任何你感興趣的內容，透過他們的分享，認識 Vegan 生活更多不同的面向。你可以搜尋以下主題：",
                [
                    "動物權議題探討",
                    "Vegan用品分享",
                    "純素市集活動",
                    "純植食譜研發"
                ]
            )
        case "認識標章：兔兔不哭":
            return (
                "想像今天要購買沐浴乳、洗髮精或保養品等，可以優先選印有「無動物實驗」標章的。",
                [
                    "練習查找截圖或拍照即可，有需要時才購買。",
                    "可以上網搜尋「無動物實驗認證」有哪些，通常以兔子圖案為主。",
                    "無動物實驗≠ Vegan，產品仍可能含蜂蠟、羊毛脂等，但是先練習辨別標章即可。"
                ]
            )
        case "衣鞋或寢具 確認材質":
            return (
                "簡單的一小步，就可以對動物友善。購買前可以看看標籤上沒有動物來源材料，像是：",
                [
                    "羊毛",
                    "牛皮、牛皮",
                    "蠶絲",
                    "羽絨（鵝毛）"
                ]
            )
        case "情境模擬練習：好友過生日":
            return (
                "好友生日快到了，假設你需要準備一份符合 Vegan 理念的禮物或慶祝活動。你可以：",
                [
                    "挑選不含動物性成分的蛋糕或甜點",
                    "選擇不使用動物來源材料的禮物",
                    "如果要送保養品或化妝品，可以確認產品成分及品牌的動物實驗政策"
                ]
            )
        case "問答題：關於B12":
            return (
                "今天來認識維生素 B12，了解它為什麼是 Vegan 飲食中需要特別注意的營養素。完成以下任務：",
                [
                    "了解 B12 在人體中的重要功能",
                    "認識哪些食品有經過 B12 強化",
                    "了解純素者如何透過可靠的補充來源取得足夠的 B12"
                ]
            )
        case "心得打卡":
            return (
                "恭喜你來到最後一天！回顧這 7 天的挑戰，記錄自己學到的事情，以及未來想繼續嘗試的改變。你可以：",
                [
                    "分享這 7 天最有印象的一項任務",
                    "記錄自己對 Vegan 飲食或生活用品的新認識",
                    "寫下一個未來想持續實踐的小行動"
                ]
            )
        default:
            return ("", [])
        }
    }

    func getMissionReminder(for day: String) -> String? {
        switch day {
        case "發現 Vegan 料理":
            return "有些餐廳會標示「全素」、「純素」或「Vegan」，也可以主動詢問店員喔！"
        case "認識 Vegan 創作者":
            return "不侷限於台灣或國外的創作者。優先選擇以 Vegan 為主要內容的帳號。"
        case "認識標章：兔兔不哭":
            return "若想直接參閱有哪些台灣品牌提供「無動物實驗」保養品，可參考下方工具區「花栗愷」整理的清單。（到時候補在推薦工具）"
        case "衣鞋或寢具 確認材質":
            return "如果需要保暖外套可以優先選擇「科技羽絨」，一樣有禦寒效果。"
        case "情境模擬練習：好友過生日":
            return "「無動物實驗」與「不含動物性成分」是兩件不同的事。挑選 Vegan 禮物時，記得分別確認這兩個條件，不必追求一次就找到完美答案。"
        case "問答題：關於B12":
            return "黃建勳醫生B12文章～～～～～～～～～～～設計成選擇題。維生素 B12 對神經系統與紅血球形成十分重要。未經強化的植物性食物，通常不能作為可靠的 B12 來源。採取 Vegan 飲食的人應規劃可靠的 B12 來源，例如經確認含有足量 B12 的強化食品或補充劑。"
        case "心得打卡":
            return "完成挑戰不代表你必須立刻做到所有事情。每個人的起點不同，這 7 天最重要的是增加認識、找到可實踐的方法，並決定下一步想怎麼走。"
        default:
            return nil
        }
    }

    func getRecommendedTools(for day: String) -> [RecommendedTool] {
        switch day {
        case "發現 Vegan 料理":
            return [
                RecommendedTool(name: "HappyCow", desc: "尋找附近 Vegan 餐廳", symbol: "pawprint.fill"),
                RecommendedTool(name: "地圖", desc: "搜尋周邊餐廳", symbol: "map.fill")
            ]
        default:
            return []
        }
    }

    func getChallengeContent(for day: String) -> String {
        switch day {
        case "發現 Vegan 料理":
            return "找一家提供 Vegan 餐點的店面，開始探索你的維根之旅吧！"
        case "認識 Vegan 創作者":
            return "在社群或Youtube，新增關注一位 Vegan相關內容創作者吧！"
        case "認識標章：兔兔不哭":
            return "在實體門市或品牌網頁，找出一款標示「無動物實驗」認證的產品！"
        case "衣鞋或寢具 確認材質":
            return "拍照或截圖衣鞋或寢具的標籤，確認沒有動物性來源的材質。"
        case "情境模擬練習：好友過生日":
            return "幫Vegan朋友慶生，找純植蛋糕的通路"
        case "問答題：關於B12":
            return "上網查看: Vegan怎麼補充蛋白質與B12"
        case "心得打卡":
            return "在社群平台記錄挑戰成果與心得！"
        default:
            return "未知的挑戰內容"
        }
    }
}

// MARK: - 推薦工具資料模型

struct RecommendedTool: Identifiable {
    let id = UUID()
    let name: String
    let desc: String
    let symbol: String
}
