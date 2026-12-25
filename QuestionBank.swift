import Foundation

enum QuestionBank {
    static func q(_ id: String, _ subject: Subject, _ unit: String, _ prompt: String,
                  _ options: [String], _ answer: Int, _ explanation: String) -> Question {
        Question(id: id, subject: subject, unit: unit, prompt: prompt,
                 options: options, answer: answer, explanation: explanation)
    }

    static let chinese: [Question] = [
        q("c01",.chinese,"第一单元·校园生活","“坪坝”中的“坝”正确读音是？",["bà","bèi","pèi","bǎ"],0,"“坝”读 bà，指拦水的建筑物，也可指平地。"),
        q("c02",.chinese,"第一单元·校园生活","“绚丽多彩”中“绚丽”的意思是？",["颜色鲜艳美丽","声音很响","速度很快","十分安静"],0,"“绚丽”形容灿烂美丽。"),
        q("c03",.chinese,"第一单元·校园生活","“早晨，校园里传来朗朗的读书声。”句中描写的主要是？",["气味","声音","形状","味道"],1,"“读书声”是听到的声音。"),
        q("c04",.chinese,"第一单元·校园生活","“穿戴”两个字的正确读音是？",["chuān dài","cuān dài","chuān dǎi","chuǎn dài"],0,"“穿”读 chuān，“戴”读 dài。"),
        q("c05",.chinese,"第一单元·校园生活","“同学们向老师问好。”这句话表达了？",["尊敬有礼貌","生气","害怕","着急"],0,"主动向老师问好体现文明礼貌。"),
        q("c06",.chinese,"第二单元·金秋时节","“橙黄橘绿”最适合描写哪个季节？",["春天","夏天","秋天","冬天"],2,"橙子黄、橘子绿，常用来描写秋末初冬的丰收景象。"),
        q("c07",.chinese,"第二单元·金秋时节","“停车坐爱枫林晚”中的“坐”意思是？",["坐下","因为","乘坐","座位"],1,"古诗中的“坐”是“因为”的意思。"),
        q("c08",.chinese,"第二单元·金秋时节","《山行》的作者是？",["李白","杜牧","杜甫","王维"],1,"《山行》是唐代诗人杜牧的作品。"),
        q("c09",.chinese,"第二单元·金秋时节","“金黄金黄”属于哪种词语形式？",["AABB","ABAB","ABB","AABC"],1,"“金黄金黄”是ABAB式词语。"),
        q("c10",.chinese,"第二单元·金秋时节","写日记时，通常不需要写的是？",["日期","天气（可选）","正文","考试分数必须写"],3,"日记一般写日期、正文，天气可根据需要记录。"),
        q("c11",.chinese,"第三单元·童话","童话常常运用什么方法让故事生动有趣？",["拟人和想象","只列数字","只写说明","只写公式"],0,"童话常借助丰富想象和拟人手法。"),
        q("c12",.chinese,"第三单元·童话","“急得直跺脚”表现人物怎样的心情？",["非常着急","十分高兴","很平静","很困倦"],0,"“直跺脚”写出了着急的动作。"),
        q("c13",.chinese,"第三单元·童话","“一阵微风”中量词“一阵”搭配正确吗？",["正确","不正确，应为一条","不正确，应为一匹","不正确，应为一头"],0,"“一阵风”是常见、正确的量词搭配。"),
        q("c14",.chinese,"第三单元·童话","阅读故事时，预测后面情节可以依据？",["故事已有线索","随便猜且不看内容","只看页码","只看字体"],0,"预测要联系题目、插图和上下文线索。"),
        q("c15",.chinese,"第三单元·童话","“它一边唱歌，一边向前走。”句子表示？",["两个动作同时进行","先后相隔很久","只有一个动作","动作已经停止"],0,"“一边……一边……”表示两个动作同时进行。"),
        q("c16",.chinese,"第四单元·观察与思考","“细嚼慢咽”的反义表达更接近？",["狼吞虎咽","津津有味","慢条斯理","小心翼翼"],0,"“狼吞虎咽”形容吃得又急又猛。"),
        q("c17",.chinese,"第四单元·观察与思考","“七上八下”通常形容？",["心里不安","非常整齐","十分宽阔","颜色鲜艳"],0,"“七上八下”常形容心神不定。"),
        q("c18",.chinese,"第四单元·观察与思考","“因为下雨，所以运动会延期。”属于？",["因果关系","并列关系","选择关系","转折关系"],0,"“因为……所以……”表示因果关系。"),
        q("c19",.chinese,"古诗积累","“两岸青山相对出，孤帆一片日边来”出自？",["望天门山","山行","赠刘景文","夜书所见"],0,"这两句出自李白《望天门山》。"),
        q("c20",.chinese,"古诗积累","“知有儿童挑促织”中的“促织”指？",["蟋蟀","蝴蝶","蜻蜓","蚂蚁"],0,"“促织”是蟋蟀的别称。"),
        q("c21",.chinese,"字词积累","下列词语中没有错别字的是？",["飘扬","漂扬","飘杨","漂杨"],0,"“飘扬”表示在空中随风摆动。"),
        q("c22",.chinese,"字词积累","“安静”的近义词是？",["宁静","热闹","喧闹","吵嚷"],0,"“宁静”与“安静”意思相近。"),
        q("c23",.chinese,"句子运用","“树叶像一枚枚邮票。”使用的修辞手法是？",["比喻","拟人","排比","反问"],0,"把树叶比作邮票，是比喻。"),
        q("c24",.chinese,"句子运用","给别人讲故事时，怎样做更清楚？",["按顺序讲清主要内容","想到哪里讲到哪里","只讲结尾","故意省略人物"],0,"按事情发展顺序讲述，听众更容易理解。"),
        q("c25",.chinese,"阅读理解","小松每天给小树浇水、松土。过了一段时间，小树长高了。小松做了什么？",["浇水和松土","摘叶子","砍树枝","搬走小树"],0,"文中明确写了小松浇水、松土。"),
        q("c26",.chinese,"阅读理解","上题中，小树长高的原因最可能是？",["得到认真照料","没人照看","天气一直寒冷","没有阳光"],0,"持续照料帮助小树健康生长。")
    ]

    static let english: [Question] = [
        q("e01",.english,"Unit 1·Hello","“你好！”用英语怎么说？",["Hello!","Good night!","Sorry!","Bye!"],0,"Hello! 是常见的问候语。"),
        q("e02",.english,"Unit 1·Hello","别人说“Hello!”时，你可以回答？",["Hello!","Red.","Eight.","Pencil."],0,"可以用 Hello! 回应问候。"),
        q("e03",.english,"Unit 1·Hello","Which letter comes after C?",["B","D","E","A"],1,"字母表中 C 后面是 D。"),
        q("e04",.english,"Unit 1·Hello","大写字母 a 对应的小写字母是？",["A","B","C","D"],0,"A 是大写，a 是对应的小写。"),
        q("e05",.english,"Unit 1·Hello","“再见”可以说？",["Goodbye!","Good morning!","Please.","Thank you."],0,"Goodbye! 表示再见。"),
        q("e06",.english,"Unit 2·Friends","“朋友”的英文是？",["friend","family","father","fish"],0,"friend 表示朋友。"),
        q("e07",.english,"Unit 2·Friends","“他”用英语表示为？",["he","she","it","we"],0,"he 表示他。"),
        q("e08",.english,"Unit 2·Friends","“她”用英语表示为？",["he","she","they","you"],1,"she 表示她。"),
        q("e09",.english,"Unit 2·Friends","选择正确句子：我是……",["I am ...","I is ...","I are ...","Me am ..."],0,"I 与 am 搭配。"),
        q("e10",.english,"Unit 2·Friends","“Thank you.” 的意思是？",["谢谢你","对不起","再见","早上好"],0,"Thank you. 表示谢谢。"),
        q("e11",.english,"Unit 3·School","“书”用英语怎么说？",["book","ruler","desk","bag"],0,"book 是书。"),
        q("e12",.english,"Unit 3·School","“铅笔”用英语怎么说？",["pencil","pen","eraser","book"],0,"pencil 是铅笔。"),
        q("e13",.english,"Unit 3·School","“橡皮”用英语怎么说？",["eraser","ruler","school","chair"],0,"eraser 是橡皮。"),
        q("e14",.english,"Unit 3·School","“What's this?” 可以回答？",["It's a book.","I am fine.","Goodbye.","I am nine."],0,"询问物品时可用 It's a... 回答。"),
        q("e15",.english,"Unit 3·School","Which one is a school thing?",["ruler","banana","tiger","mother"],0,"ruler 是尺子，属于学习用品。"),
        q("e16",.english,"Unit 4·Numbers","数字“three”是？",["2","3","4","5"],1,"three 表示3。"),
        q("e17",.english,"Unit 4·Numbers","数字“seven”是？",["6","7","8","9"],1,"seven 表示7。"),
        q("e18",.english,"Unit 4·Numbers","How many days are there in a week?",["Five","Six","Seven","Eight"],2,"一周有七天，seven。"),
        q("e19",.english,"Unit 5·Colours","“红色”是？",["red","blue","green","black"],0,"red 表示红色。"),
        q("e20",.english,"Unit 5·Colours","“蓝色”是？",["yellow","blue","white","pink"],1,"blue 表示蓝色。"),
        q("e21",.english,"Unit 5·Colours","What colour is grass usually?",["Green","Purple","Black","Orange"],0,"草通常是绿色的，green。"),
        q("e22",.english,"Unit 6·Family","“妈妈”用英语怎么说？",["mother","brother","father","sister"],0,"mother 是妈妈。"),
        q("e23",.english,"Unit 6·Family","“爸爸”用英语怎么说？",["father","mother","grandma","friend"],0,"father 是爸爸。"),
        q("e24",.english,"Daily English","How are you? 常见回答是？",["I'm fine, thank you.","It's a pen.","Good night.","I'm blue."],0,"How are you? 常用 I'm fine, thank you. 回答。"),
        q("e25",.english,"Daily English","“请”用英语怎么说？",["Please","Sorry","Goodbye","No"],0,"Please 表示请。"),
        q("e26",.english,"Daily English","选择正确表达：一个苹果",["an apple","a apple","two apple","apple an"],0,"apple 以元音音素开头，前面用 an。")
    ]

    static let mathFixed: [Question] = [
        q("m01",.math,"时、分、秒","1分等于多少秒？",["10秒","30秒","60秒","100秒"],2,"1分=60秒。"),
        q("m02",.math,"时、分、秒","秒针走一圈，经过多长时间？",["1秒","1分","1时","半小时"],1,"秒针走一圈是60秒，也就是1分钟。"),
        q("m03",.math,"时、分、秒","下午4时用24时计时法表示是？",["4时","12时","16时","20时"],2,"下午4时=16时。"),
        q("m04",.math,"万以内加减法","245+132=？",["367","377","387","397"],1,"245+132=377。"),
        q("m05",.math,"万以内加减法","600-248=？",["352","362","358","348"],0,"600-248=352。"),
        q("m06",.math,"万以内加减法","一个数比380多125，这个数是？",["495","505","515","525"],1,"380+125=505。"),
        q("m07",.math,"测量","1分米等于多少厘米？",["1厘米","10厘米","100厘米","1000厘米"],1,"1分米=10厘米。"),
        q("m08",.math,"测量","1千米等于多少米？",["100米","500米","1000米","10000米"],2,"1千米=1000米。"),
        q("m09",.math,"测量","2吨等于多少千克？",["20千克","200千克","2000千克","20000千克"],2,"1吨=1000千克，2吨=2000千克。"),
        q("m10",.math,"倍的认识","8的4倍是多少？",["12","24","32","36"],2,"8×4=32。"),
        q("m11",.math,"倍的认识","36是9的多少倍？",["3倍","4倍","5倍","6倍"],1,"36÷9=4。"),
        q("m12",.math,"多位数乘一位数","23×3=？",["59","69","79","89"],1,"20×3+3×3=60+9=69。"),
        q("m13",.math,"多位数乘一位数","125×4=？",["400","450","500","550"],2,"125×4=500。"),
        q("m14",.math,"多位数乘一位数","一个盒子装6支笔，8个盒子装多少支？",["42支","46支","48支","54支"],2,"6×8=48支。"),
        q("m15",.math,"长方形和正方形","长方形长7厘米、宽3厘米，周长是？",["10厘米","20厘米","21厘米","24厘米"],1,"(7+3)×2=20厘米。"),
        q("m16",.math,"长方形和正方形","正方形边长5厘米，周长是？",["10厘米","15厘米","20厘米","25厘米"],2,"5×4=20厘米。"),
        q("m17",.math,"分数初步认识","把一个圆平均分成4份，每份是它的？",["四分之一","四分之二","四分之三","四分之四"],0,"平均分成4份，每份是1/4。"),
        q("m18",.math,"分数初步认识","3/8里面有几个1/8？",["1个","2个","3个","8个"],2,"3/8表示3个1/8。"),
        q("m19",.math,"分数简单计算","1/5+2/5=？",["2/5","3/5","3/10","1/5"],1,"分母相同，分子相加：1/5+2/5=3/5。"),
        q("m20",.math,"数学广角·集合","三年级同学中，喜欢足球的有12人，喜欢篮球的有9人，两种都喜欢的有4人。至少喜欢一种的有？",["17人","21人","25人","8人"],0,"12+9-4=17人，重复部分只算一次。"),
        q("m21",.math,"综合应用","妈妈买了3袋苹果，每袋8个，吃了5个，还剩？",["17个","19个","21个","24个"],1,"3×8-5=24-5=19个。"),
        q("m22",.math,"综合应用","一段绳子长1米，剪去35厘米，还剩？",["55厘米","65厘米","75厘米","85厘米"],1,"1米=100厘米，100-35=65厘米。"),
        q("m23",.math,"时、分、秒","一节课40分钟，上午8:20开始，几点结束？",["8:50","9:00","9:10","9:20"],1,"8:20再过40分钟是9:00。"),
        q("m24",.math,"加减估算","398+205的结果大约是？",["约500","约600","约700","约800"],1,"398约400，205约200，和约600。")
    ]

    static func all(for subject: Subject, difficulty: QuestionDifficulty = .normal) -> [Question] {
        let source: [Question]
        switch subject {
        case .chinese: source = chinese
        case .english: source = english
        case .math: source = mathFixed + generatedMath(difficulty: difficulty)
        }
        return source.map { item in var copy = item; copy.difficulty = difficulty.rawValue; return copy }
    }

    // 参数化题目：每次运行生成不同数值，增加数学练习量。
    private static func generatedMath(difficulty: QuestionDifficulty) -> [Question] {
        var result: [Question] = []
        let upper = difficulty == .easy ? 120 : (difficulty == .normal ? 240 : 328)
        let scale = difficulty == .easy ? 1 : (difficulty == .normal ? 2 : 3)
        for n in 1...upper {
            let a = 120 + n * 7 * scale
            let b = 35 + n * 3 * scale
            let sum = a + b
            result.append(q("mg_add_\(n)",.math,"万以内加减法","\(a)+\(b)=？",
                shuffledOptions(correct: sum, offsets: [0, -10, 10, 20]), 0,
                "\(a)+\(b)=\(sum)。"))
            let x = 500 + n * 9 * scale
            let y = 120 + n * 2 * scale
            let diff = x - y
            result.append(q("mg_sub_\(n)",.math,"万以内加减法","\(x)-\(y)=？",
                shuffledOptions(correct: diff, offsets: [0, -20, 10, 20]), 0,
                "\(x)-\(y)=\(diff)。"))
            let m = 11 + n * scale
            let k = (n % 8) + 2
            let product = m * k
            result.append(q("mg_mul_\(n)",.math,"多位数乘一位数","\(m)×\(k)=？",
                shuffledOptions(correct: product, offsets: [0, -k, k, 2*k]), 0,
                "\(m)×\(k)=\(product)。"))
        }
        return result
    }

    // 正确答案放在A选项；练习界面展示时再打乱选项并同步答案索引。
    private static func shuffledOptions(correct: Int, offsets: [Int]) -> [String] {
        offsets.map { String(correct + $0) }
    }
}
