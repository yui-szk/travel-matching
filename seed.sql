-- データベースが存在すれば削除
DROP DATABASE IF EXISTS app;
-- データベースを新規作成
CREATE DATABASE app;
-- 作成したデータベースを選択
USE app;

-- ここからテーブル作成 ---
CREATE TABLE content_categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE contents (
    id INT PRIMARY KEY AUTO_INCREMENT,
    category_id INT NOT NULL,
    image_url TEXT NOT NULL,
    title VARCHAR(200) NOT NULL,
    summary TEXT,
    description TEXT,
    website_url TEXT,
    location VARCHAR(50),
    address VARCHAR(255),
    FOREIGN KEY(category_id) REFERENCES content_categories(id)
);

CREATE TABLE roles (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role_id INT NOT NULL,
    FOREIGN KEY(role_id) REFERENCES roles(id)
);

CREATE TABLE likes (
	id INT PRIMARY KEY AUTO_INCREMENT,
	user_id INT NOT NULL,
	content_id INT NOT NULL,
    FOREIGN KEY(user_id) REFERENCES users(id),
    FOREIGN KEY(content_id) REFERENCES contents(id)
);

-- ここから初期データ挿入 ---
INSERT INTO content_categories (id, name) VALUES
(1, '食べ物'),
(2, '観光'),
(3, 'イベント'),
(4, '施設');


INSERT INTO contents (category_id, title, summary, description, image_url, website_url, location, address) VALUES
(1, '広島風お好み焼き', '生地と具材を重ねて焼く、広島のソウルフード', '薄く焼いた生地に、たっぷりのキャベ-ツ、もやし、豚肉、そして中華そばを重ねて焼き上げるのが広島流。甘辛いソースとマヨネーズが食欲をそそる、ボリューム満点の一品です。', 'https://www.okonomi.co.jp/images/index/main5.jpg', 'https://www.okonomi.co.jp/', '広島県広島市', '広島県広島市中区八丁堀6-7'),
(1, '宇都宮餃子', '餃子の街・宇都宮が誇る、バリエーション豊かな名物', '「餃子の街」として全国的に有名な宇都宮。野菜たっぷりの餡が特徴で、焼き、水、揚げなど多彩な餃子を市内各店が競い合っています。食べ歩きも楽しみの一つです。', 'https://www.utsunomiya-cvb.org/lsc/upfile/article/0000/0008/8_1_l.jpg', 'https://www.minmin.co.jp/', '栃木県宇都宮市', '栃木県宇都宮市馬場通り4-2-3'),
(1, '甲府鳥もつ煮', '砂肝やレバーを甘辛く煮詰めた、山梨のB級グルメ', '鶏の砂肝、ハツ、レバー、きんかんを、濃厚な甘辛い醤油ダレで照りが出るまで煮詰めた一品。ご飯にもお酒にも合う甲府の郷土料理です。', 'https://www.porta-y.jp/wp-content/uploads/2020/07/gourmet-okutou_kokubo1-1.jpg', 'https://okutou.com/', '山梨県甲府市', '山梨県甲府市国母7-5-12'),
(1, '金沢カレー', '濃厚な黒いルーが特徴的な、クセになるご当地カレー', 'どろりとした濃厚なルー、付け合わせの千切りキャベツ、ステンレス製の皿が金沢カレーの定義。サクサクのカツを乗せたカツカレーが定番で、一度食べたら忘れられない味です。', 'https://chancurry.com/cms/wp-content/themes/chancurry_v2022/main_v2022_assets/images/menu/img_menu_chicken-katsu.jpg', 'https://chancurry.com/', '石川県金沢市', '石川県野々市市高橋町20-17'),
(1, '富士宮やきそば', '独特の麺のコシが自慢！B-1グランプリ王者の味', '水分が少なくコシの強い麺を、ラードを絞った後の「肉かす」と共に炒め、イワシの削り粉をふりかけて仕上げるのが特徴。B-1グランプリ殿堂入りの実力派ご当地グルメです。', 'https://www.at-s.com/ats-tool/thumb.php?file=%2Fgourmet%2Fimages%2Fn13%2F125752%2F125752uruoitei4.jpg&width=500&height=400', 'http://www.uruoi-tei.com/', '静岡県富士宮市', '静岡県富士宮市淀師415-2'),
(1, '名古屋手羽先', '甘辛スパイシー！名古屋の夜を彩る定番おつまみ', '素揚げした手羽先を甘辛いタレと胡椒、ゴマで仕上げた、名古屋を代表する居酒屋グルメ。パリッとした皮の食感とスパイシーな味付けが、ビールとの相性抜群です。', 'https://www.esca-sc.com/app/wp-content/uploads/2021/09/d467e64cae35fc1809b5255ebdc79a80-1-600x600.jpg', 'https://furaibou.com/', '愛知県名古屋市', '愛知県名古屋市中村区椿町6-9'),
(1, '五島うどん', '椿油が香る、細くてなめらかな長崎の伝統うどん', '日本三大うどんの一つ。細麺でありながら、椿油を塗って熟成させるため、切れにくく強いコシが特徴。あご（飛魚）だしの澄んだスープでいただくのが定番です。', 'https://media-cdn.tripadvisor.com/media/photo-s/13/cb/cf/ac/caption.jpg', 'https://www.masuda-udon.co.jp/', '長崎県五島市', '長崎県南松浦郡新上五島町七目郷56-1'),
(1, '日田やきそば', '麺はパリパリ！新食感が楽しい大分のご当地焼きそば', '鉄板で麺の一部がパリパリになるまで焼き付けるのが「日田やきそば」の最大の特徴。シャキシャキのもやしとのコントラストが絶妙な、香ばしさ際立つ一品です。', 'https://oita-local.net/wp-content/uploads/2021/03/mikuma-hanten-yakisoba.jpeg', 'https://oidehita.com/archives/996', '大分県日田市', '大分県日田市隈1-5-21'),
(1, '仙台牛タン焼き', '肉厚ジューシー！仙台発祥の牛タン専門店の味', '厚切りにした牛タンを炭火で一気に焼き上げ、外は香ばしく中はジューシーに仕上げる仙台名物。麦飯、テールスープ、南蛮味噌漬けとのセットは鉄板の組み合わせです。', 'https://www.aji-tasuke.co.jp/images/menu/pic_teshokul.jpg', 'https://www.aji-tasuke.co.jp/', '宮城県仙台市', '宮城県仙台市青葉区国分町2-11-11'),
(1, '博多もつ鍋', 'ぷりぷりの牛もつが絶品！福岡のあったかスタミナ鍋', '新鮮な牛もつと、たっぷりのキャベツやニラを、醤油や味噌ベースのスープで煮込む福岡の郷土料理。コラーゲン豊富で、〆のちゃんぽん麺も格別です。', 'https://arne.media/uploads/2021/11/E12D4C9A-DE4D-4175-AE9A-C7FA4A7876E0-675x675.jpeg', 'https://motsunabe-maedaya.com/', '福岡県福岡市', '福岡県福岡市博多区博多駅東2-9-20'),
(2, '兼六園', '四季が織りなす美の競演、日本三名園のひとつ', '石川県金沢市に位置する、江戸時代の代表的な大名庭園。広大な敷地には池、築山、茶屋が巧みに配置され、いつ訪れても異なる表情で訪れる人々を魅了します。', 'https://upload.wikimedia.org/wikipedia/commons/f/fc/Kenrokuen10-r.jpg', 'https://www.kanazawa-kankoukyoukai.or.jp/spot/detail_10106.html', '石川県金沢市', '石川県金沢市兼六町1'),
(2, '松本城', '漆黒の天守が映える、現存12天守の国宝', '黒と白のコントラストが美しい現存最古の五重六階の天守。雄大な北アルプスを背景にそびえる姿は圧巻で、戦国時代からの歴史を今に伝えています。', 'https://i0.wp.com/visitmatsumoto.com/wp-content/uploads/2022/06/202206_mv_sp_5.jpg?fit=900%2C600&ssl=1', 'https://visitmatsumoto.com/', '長野県松本市', '長野県松本市丸の内4-1'),
(2, '高野山', '弘法大師空海が開いた、天空の宗教都市', '標高約800mの山上に広がる真言密教の聖地。樹齢数百年の杉木立に包まれた奥之院や、総本山金剛峯寺など100以上の寺院が点在する、荘厳な空間です。', 'https://www.wakayama-kanko.or.jp/lsc/upfile/individual/0000/0252/252_1_m.jpg', 'https://www.koyasan.or.jp/', '和歌山県伊都郡高野町', '和歌山県伊都郡高野町高野山132'),
(2, '知床五湖', '世界遺産・知床の原生林に佇む、神秘の湖沼群', '原生林の中に点在する5つの美しい湖。湖面に映る知床連山や、エゾシカなどの野生動物との出会いが楽しめる、手つかずの大自然が魅力です。', 'https://img.rurubu.jp/img_srw/andmore/images/0000612244/ZrcYpJ1pduJ60RfYSfIBE3iShVytEeZL8VdEzoXi.jpg', 'https://www.goko.go.jp/', '北海道斜里郡斜里町', '北海道斜里郡斜里町遠音別村'),
(2, '鶴岡八幡宮', '武家の都・鎌倉の象徴として鎮座する古社', '源頼朝ゆかりの神社で、鎌倉の歴史と文化の中心地。朱塗りの美しい社殿や、季節の花々が咲く源平池など、見どころの多いパワースポットです。', 'https://cdn.zekkei-japan.jp/images/spots/c7216dfdcf2622aa2aa8f4dadec177e1.jpg', 'https://www.hachimangu.or.jp/', '神奈川県鎌倉市', '神奈川県鎌倉市雪ノ下2-1-31'),
(2, '祖谷のかずら橋', '日本三奇橋、スリルと絶景が味わえる秘境の吊り橋', 'シラクチカズラを編んで作られた、長さ45mの吊り橋。一歩踏み出すたびに揺れ、足元の隙間からは渓谷が見える、スリル満点の空中散歩が体験できます。', 'https://images.ctfassets.net/cynoqtn1y5gl/f339_hero_pc/6696dd05dbc0c62a5b8960d7e691d90f/forHero?w=600&q=30', 'https://miyoshi-tourism.jp/spot/46/', '徳島県三好市', '徳島県三好市西祖谷山村善徳162-2'),
(2, '梼原町の棚田', '高知の山間に広がる、天空の絶景ライスアート', '四国カルストの麓に広がる美しい棚田群。特に「神在居の棚田」は、日本の棚田百選にも選ばれており、季節ごとに心洗われる日本の原風景を見せてくれます。', 'https://yusuhara-kumonoue-kanko.jp/wp-content/uploads/2022/02/15-01kannokonosenmaida.jpg', 'http://www.town.yusuhara.kochi.jp/kanko/taiken/', '高知県高岡郡梼原町', '高知県高岡軍檮原町'),
(2, '大歩危小歩危', '吉野川が刻んだ、2億年の時が生んだ渓谷美', '結晶片岩が水蝕されてできた渓谷は、大理石の彫刻のよう。遊覧船から見上げる絶壁や、ラフティングで体感する激流など、大自然の迫力を満喫できます。', 'https://miyoshi-tourism.jp/wp-content/uploads/2023/06/KKZ4804-W2000px.jpg', 'https://miyoshi-tourism.jp/', '徳島県三好市', '徳島県三好市'),
(2, '三内丸山遺跡', '縄文時代の暮らしを体感できる、日本最大級の集落跡', '約5900年前から4200年前にかけての縄文時代の大規模集落跡。復元された大型掘立柱建物や竪穴住居から、当時の人々の高い技術力と文化を学ぶことができます。', 'https://www.driveplaza.com/trip/michinohosomichi/ver199/images/ver199_p7_1.jpg', 'https://sannaimaruyama.pref.aomori.jp/', '青森県青森市', '青森県青森市三内丸山305'),
(2, '軍艦島（端島）', '海上に浮かぶ、近代日本の栄華を物語る産業遺産', 'かつて海底炭鉱で栄え、最盛期には東京以上の人口密度を誇った島。今は無人となり、高層アパート群が静かに佇む姿から、日本の近代化の歴史を肌で感じられます。', 'https://www.at-nagasaki.jp/storage/tourism_attractions/51797/responsive_images/YAWQDrK7vE2oOLmNq9zdyRqcjBHEZyDmiO080CeP__1673_1116.jpg', 'https://www.gunkanjima-concierge.com/', '長崎県長崎市', '長崎県長崎市高島町端島'),
(3, 'ねぶた祭り', '巨大な灯篭山車が練り歩く、東北の夏の魂', '武者や神話をかたどった巨大な灯篭「ねぶた」が、囃子の音色と「ラッセーラー」の掛け声と共に青森の夜を練り歩く、情熱的なお祭りです。', 'https://www.nippon.com/ja/ncommon/contents/guide-to-japan/2635414/2635414.jpg', '青森県青森市', '青森県青森市'),
(3, '祇園祭', '千年の歴史を誇る、京都の豪華絢爛な夏祭り', '7月の1ヶ月間にわたって行われる八坂神社の祭礼。特に、豪華な懸装品で飾られた巨大な山鉾が都大路を巡行する「山鉾巡行」は圧巻です。', 'https://lh5.googleusercontent.com/proxy/k0h9XgGXsNf-qSxIMpj8SkzwBdAcz5x62eRcg-EJUCacMBK4rwiurnhJQMv6JHNQdwpIbUu84tjkZz83rIQUyvGVU-TrIdZV', 'http://www.gionmatsuri.or.jp/', '京都府京都市', '京都府京都市'),
(3, 'よさこい祭り', '鳴子が響く！エネルギッシュな高知のカーニバル', '鳴子を手に、各チームが独創的な衣装と振り付けで街を踊り歩く、エネルギッシュな祭り。自由でパワフルな演舞が観る者を魅了します。', 'https://discoverjapan-web.com/wp-content/uploads/2022/07/35bb601d403b531538058cb8b42abfb7.jpg', 'https://www.city.kochi.kochi.jp/site/kanko/yosakoimatsuri.html', '高知県高知市', '高知県高知市'),
(3, '雪まつり', '札幌の冬を彩る、壮大な雪と氷のアート展', '世界中から観光客が訪れる、日本最大の冬の祭典。大通公園に立ち並ぶ精巧で巨大な雪像や、夜のライトアップが幻想的な氷像など見どころ満載です。', 'https://www.snowfes.com/common/img/p-venue/img-odori01.webp', 'https://www.snowfes.com/', '北海道札幌市', '北海道札幌市'),
(3, '阿波踊り', '踊る阿呆に見る阿呆！徳島の夏を熱くする伝統舞踊', '400年以上の歴史を持つ、日本三大盆踊りの一つ。「連」と呼ばれる踊りのグループが、三味線や太鼓の音色に合わせて街を練り歩きます。', 'https://shikoku-tourism.com/image/rendering/feature_paragraph_image/587/trim.1024/3/2?v=54191f284cadc19264fb5e43bc539029f771a10b', 'https://www.awaodorimirai.com/', '徳島県徳島市', '徳島県徳島市'),
(3, '花輪ばやし', '豪華絢爛な屋台と情熱的なお囃子が魅力の祭り', '国の重要無形民俗文化財。漆塗や金箔で飾られた豪華な屋台（山車）と、哀愁を帯びた日本一のお囃子が、鹿角の短い夏を彩ります。', 'https://upload.wikimedia.org/wikipedia/commons/b/ba/Hanawabayashi_2017_%28Yachidamachi%29.jpg', 'https://www.hanawabayashi.jp/', '秋田県鹿角市', '秋田県鹿角市'),
(3, '大内宿雪まつり', '雪灯籠が照らす、江戸時代の宿場町の幻想的な夜', '茅葺屋根の民家が並ぶ宿場町・大内宿が、一面の雪景色に包まれる冬の祭り。無数の雪灯籠に火が灯され、ノスタルジックで幻想的な雰囲気を醸し出します。', 'https://www.itoenhotel.com/admin/img/imagecache/800x600_0315f573aaebbc61ff0b853240ee4fc0.jpg', 'http://ouchi-juku.com/', '福島県南会津郡下郷町', '福島県南会津郡下郷町'),
(3, '西馬音内盆踊り', '優雅で幻想的、亡者を偲ぶ神秘の盆踊り', '日本三大盆踊りの一つ。編笠や彦三頭巾で顔を隠した踊り手が、端縫い衣装をまとい、お囃子に合わせて優雅に、そして妖艶に舞う姿は必見です。', 'https://ugonews.jp/wp/wp-content/uploads/2019/08/img_0_1450_1100.png', 'https://ugokanko.com/nishimonaibonodori/', '秋田県羽後町', '秋田県羽後町'),
(3, '岸和田だんじり祭り', '猛スピードで角を曲がる「やりまわし」は圧巻！', '300年の伝統を誇る、勇壮な祭り。重さ4トンを超える「だんじり」を数百人の男たちが曳き、勢いよく街中を駆け抜ける姿は迫力満点です。', 'https://image.co-trip.jp/content/book_contents/27001367_1253_1.jpg', 'https://kishibura.jp/', '大阪府岸和田市', '大阪府岸和田市'),
(3, '長崎くんち', '異国情緒あふれる長崎の豪華絢爛な秋祭り', '龍踊（じゃおどり）やコッコデショなど、異国文化の影響を色濃く受けた、ダイナミックで華やかな奉納踊が諏訪神社の秋季大祭を彩ります。', 'https://wcdb.nagasaki-np.co.jp/public/images/554102915969582177/c_limit,w_800,f_auto,q_auto_eco/ch/images/554321394496848993/origin_1.jpg', 'https://nagasaki-kunchi.com/', '長崎県長崎市', '長崎県長崎市'),
(4, '大谷資料館', '地下に広がる巨大採石場跡の幻想的な空間', '栃木県宇都宮市にある、大谷石の採掘の歴史を伝える博物館。地下に広がる約2万平方メートルの巨大な採石場跡は、その圧倒的なスケールと幻想的な雰囲気から、数々の映画やMVのロケ地としても利用されています。', 'https://www.utsunomiya-cvb.org/lsc/upfile/article/0000/0085/85_1_l.jpg', 'http://www.oya909.co.jp/', '栃木県宇都宮市', '栃木県宇都宮市大谷町909'),
(4, '角川武蔵野ミュージアム', '図書館・美術館・博物館が融合した文化の拠点', '埼玉県所沢市の「ところざわサクラタウン」内にある、建築家・隈研吾氏が設計した多面体の岩のような外観が特徴の文化複合施設。特に、高さ8mの巨大本棚に囲まれた「本棚劇場」は圧巻です。', 'https://kkaa.co.jp/img/2021/05/KMMExterior-scaled-1.jpg', 'https://kadcul.com/', '埼玉県所沢市', '埼玉県所沢市東所沢和田3-31-3'),
(4, '養老天命反転地', '常識が覆される、体験型のアート作品', '岐阜県養老公園内にある、現代美術家荒川修作氏と詩人マドリン・ギンズ氏による構想を実現したテーマパーク。水平垂直が意図的に避けられた構造物群の中で、身体の平衡感覚が試される不思議な体験ができます。', 'https://gakirog.com/wp-content/uploads/2019/03/img_0302.jpg', 'https://www.yoro-park.com/facility-map/hantenchi/', '岐阜県養老郡', '岐阜県養老郡養老町高林1298-2'),
(4, '豊島美術館', '瀬戸内の自然とアート、建築が融和した空間', '香川県の豊島（てしま）にある、休耕田となっていた棚田に建てられた美術館。床のいたる所から水が湧き出す「母型」という作品が一つだけ展示されており、自然光の中で静かに時の流れを感じられる場所です。', 'https://benesse-artsite.jp/art/teshima-artmuseum_kv_thumb_01_pc.jpg', 'https://benesse-artsite.jp/art/teshima-artmuseum.html', '香川県小豆郡土庄町', '香川県小豆郡土庄町豊島唐櫃607'),
(4, '卯之町の町並み', '江戸から昭和の面影が残る、愛媛の歴史街道', '愛媛県西予市にある、重要伝統的建造物群保存地区。白壁、うだつ、格子窓といった伝統的な家屋が約800mにわたって続き、まるでタイムスリップしたかのような散策が楽しめます。', 'https://www.iyokannet.jp/image/rendering/attraction_image/5724/trim.900/3/2?v=1609c3ae6adfa4ff7d8edd340fc65fe098dd5c3c', 'https://www.seiyo-kankou.jp/spot/1359/', '愛媛県西予市', '愛媛県西予市宇和町卯之町'),
(4, '出雲日御碕灯台', '日本一の高さを誇る、白亜の石造り灯台', '島根半島の西端にそびえ立つ、明治36年から海の安全を守り続ける現役の灯台。外壁は美しい硬質の石材、内壁はレンガ造りで、日本の灯台50選にも選ばれています。展望台からの日本海の眺めは絶景です。', 'https://izumo-japan-heritage.jp/uploads/entry_meta/file_value/68/3-2-13%E6%97%A5%E5%BE%A1%E7%A2%95%E7%81%AF%E5%8F%B0%EF%BC%88%E6%96%87%E5%8C%96%E8%B2%A1%EF%BC%89.jpg', 'https://www.izumo-kankou.gr.jp/spot/sightseeing/38', '島根県出雲市', '島根県出雲市大社町日御碕1478'),
(4, 'ウポポイ（民族共生象徴空間）', 'アイヌ文化を学び、伝えるナショナルセンター', '北海道白老町のポロト湖畔にある、アイヌ文化復興・創造の拠点。伝統的なコタン（村）の再現や、古式舞踊の上演、多様な展示を通じて、アイヌの歴史と文化を五感で体感できます。', 'https://media.eurasia.co.jp/cms/wp-content/uploads/2020/08/200807%E3%81%86%E3%81%BD%E3%81%BD%E3%81%84%E6%B0%91%E6%97%8F%E5%85%B1%E7%94%9F%E8%B1%A1%E5%BE%B4%E7%A9%BA%E9%96%93-%E3%83%9D%E3%83%B3%E3%83%81%E3%82%BB%E5%86%85%E9%83%A8-1024x768.jpg', 'https://ainu-upopoy.jp/', '北海道白老郡', '北海道白老郡白老町若草町2-3'),
(4, 'いの町紙の博物館', '千年以上の歴史を持つ「土佐和紙」の殿堂', '高知県いの町にある、土佐和紙の歴史や技術を紹介する博物館。原料から紙ができるまでの工程を学べるほか、実際に紙すき体験をすることも可能で、伝統産業の奥深さに触れることができます。', 'https://shikoku-tourism.com/image/rendering/attraction_image/91651/trim.900/3/2?v=c499f87bdc1efd718617adfa1d9793fc5d3e9928', 'https://kamihaku.com/', '高知県吾川郡いの町', '高知県吾川郡いの町幸町110-1'),
(4, '旧閑谷学校', '日本最古の庶民教育の殿堂、国宝の講堂', '岡山県備前市にある、江戸時代前期に岡山藩主が開いた庶民のための学校。国宝に指定されている講堂は、備前焼瓦を使用した屋根と、漆塗りの床が特徴で、300年以上経った今も静謐な学びの場の雰囲気を伝えています。', 'https://www.okayama-kanko.jp/image/rendering/attraction_image/828/keep/1200?v=d1b486a8b35226e37fafb3d8b6dacb20b72914cf', 'https://shizutani.jp/', '岡山県備前市', '岡山県備前市閑谷784'),
(4, '藤田記念庭園', '岩木山を借景にした、弘前市の壮大な和洋折衷庭園', '青森県弘前市出身の実業家、藤田謙一氏が築いた江戸風の趣を持つ広大な庭園。高台にある洋館や、岩木山を望む和館、そして多くの茶室が点在し、東北地方有数の美しい景観を誇ります。', 'https://aomori-artsfest.com/wp/wp-content/uploads/2024/02/H_08_01-1280x853.jpg', 'https://www.hirosakipark.or.jp/fujita/', '青森県弘前市', '青森県弘前市上白銀町8-1');


INSERT INTO roles (id, name) VALUES
(1, 'admin'),
(2, 'general');


INSERT INTO users (id, name, email, password, role_id) VALUES
(1, '管理者ユーザー', 'admin@example.com', 'hashed_password_for_admin', 1),
(2, '一般ユーザー1', 'user1@example.com', 'hashed_password_for_user1', 2),
(3, '一般ユーザー2', 'user2@example.com', 'hashed_password_for_user2', 2),
(4, '一般ユーザー3', 'user3@example.com', 'hashed_password_for_user3', 2),
(5, '一般ユーザー4', 'user4@example.com', 'hashed_password_for_user4', 2),
(6, '一般ユーザー5', 'user5@example.com', 'hashed_password_for_user5', 2);

-- likes テーブルにサンプルデータを追加
INSERT INTO likes (user_id, content_id) VALUES
(1, 1), 
(1, 2),  
(1, 3),  
(1, 4),  
(1, 5); 
