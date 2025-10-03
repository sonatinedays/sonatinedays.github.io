; ゲームの初期設定
[title name="たぬき学園 ～ポンポコラブ～"]
[iscript]
  // 好感度初期化
  f.tanuyo_love = 0;
  f.tanuko_love = 0;
  f.tanumi_love = 0;
[endscript]

; キャラ定義
[chara_new name="tanuyo" storage="tanuyo_normal.png" jname="たぬ代"]
[chara_new name="tanuko" storage="tanuko_normal.png" jname="たぬ子"]
[chara_new name="tanumi" storage="tanumi_normal.png" jname="たぬ美"]
[chara_new name="midori" storage="midori_normal.png" jname="ミドリ先生"]
[chara_new name="ponta" storage="ponta_normal.png" jname="ポンタ"]
[chara_new name="other_tanuki" storage="other_tanuki.png" jname="モブたぬき"]
[chara_new name="narrator" storage="narrator.png"　jname="ナレーター"]

[chara_face name="tanuko" face="first" storage="tanuko_first.png"]
[chara_mod name="tanuko" face="first"]
[chara_face name="tanuyo" face="first" storage="tanuyo_first.png"]
[chara_mod name="tanuyo" face="first"]
[chara_face name="tanumi" face="first" storage="tanumi_first.png"]
[chara_mod name="tanumi" face="first"]

[chara_face name="ponta" face="xmas" storage="Ponta_xmas.png"]


; ゲーム開始
*start
*title
@layopt layer=message0 visible=false
[image layer="base" page="fore" storage=back.jpg]
;[position width=1200 hight=50 top=500 bottom=10]
[image layer=1 storage=title.png visible=true]
[locate x=200 y=500 ]
[button graphic="button_start2.png" target=*first]
[s]

*first
[cm]
[freeimage layer=1]
@layopt layer=message0 visible=true

; 背景定義
[position width=1200 hight=50 top=500 bottom=10]
[bg storage="pontaroom.jpg"]
チュン、、、チュンチュン、、、[l][r][cm]
ん、、、朝か、、、[l]
僕はポンタ。どこにでもいる冷静沈着な男子学生だ。[r]
今日から新しい学校へ行くことになっている。[l][r][cm]
早めに準備して、、、、[r]
[wait time=1000]
え！！！！？？？？？[l][r]
[chara_show name="ponta"]
姿見を見ると、そこには丸くふさふさとした動物、、、[r]
たぬき！たぬきが映っていた。。。[r]
え、え！？た、たぬっ[l][r][cm]
顔をつねってみたり、指や顔を動かして確認してみるが、[r]
どこもかしこももふもふ。[l][r]
どうやらこれは僕の姿のようだ、、、[l][r][cm]
どうしたものかと部屋を見回してみると、、、、[r]
こんな紙切れが机の上に置いてあった。[l][r][cm]
ポンタへ[l][r]
今日からこの世はたぬきのものになった。[l][r]
君には今日からたぬきとしての生活を送ってもらう。[l][r]
早速新しい学校へ行くこと。時間厳守。[l][r]
神より[l][r][cm]
神、、、いろいろと無茶苦茶じゃないか、、、[l][r]
神か、、、神じゃどうしようもないな、、、[l][r]
よくわからないけど、行くしかないか、、、[l][r][cm]
[chara_hide name="ponta"]
[jump target="*event1"]

; イベント1：初期出会い（たぬ美 → たぬ子 → たぬ代）
*event1
【ポンタ】[r]
この体だと急がないと遅れるっ！[l][r]
ぴょこんぴょこんぴょこんっ[l][r][cm]

; たぬ美：遅刻で激突
*event1_tanumi
[bg storage="load.jpg" time="1000"]
ドンっ[l][r][cm]
[chara_show name="ponta"]
[chara_show name="tanumi"]
【ポンタ】[r]
うわっ！！？[l][r]
(っっってえ、、、何があった？ダンプにでもはねられたか？？？？ん？[r]
狸になって早々ロードキルなんてだめ、ぜったい！)[l][r][cm]
【?】[r]
ご、ごめんね！私、でっかいからさ！[l][r][cm]
体の大きな女の子の狸が心配そうにこちらを見ている。[l][r][cm]
■えらんで！[l][r]
[link target=*event1_tanumi_love]＞いや、こちらこそごめんね、けがはない？？[endlink][r]
[link target=*event1_tanumi_friend]＞いてて！いや、こちらこそごめん！[endlink][r]
[link target=*event1_tanumi_bad]＞衝撃がすごくてびっくりした！！君、でかいね！[endlink][r]
[s]

*event1_tanumi_love
[iscript]
f.tanumi_love += 2;
[endscript]
[cm]
【?】[r]
ありがとう！大丈夫よ！私の心配してくれて優しいのね！[l][r]
[jump target=*event1_tanumi_common]

*event1_tanumi_friend
[iscript]
f.tanuko_love += 1;
[endscript]
[cm]
【?】[r]
すごく吹っ飛んだから無事でよかったわ！[l][r]
[jump target=*event1_tanumi_common]

*event1_tanumi_bad
[cm]
【?】[r]
ご、ごめんなさい、、、しゅん、、、私のせいね、、、[l][r]
でも、でかいってひどい、、、[l][r][cm]
[jump target=*event1_tanumi_common]

*event1_tanumi_common
[cm]
【?】[r]
あ、学校！ぁーあ、、、こりゃだめだぁ！私もあなたもそろって遅刻ね！[l][r]
私たぬ美っていうの！またね！[l][r]
たったった、、、[l][r][cm]
[chara_hide name="tanumi"]
【ポンタ】[r]
かなり大きい子だったけど、かわいかったなぁ、、[l][r]
またね、ってどういうこと？[l][r]
って、僕も急がないと！！[l][r][cm]
[chara_hide name="ponta"]
[jump target=*event1_tanuko]

; たぬ子：学園案内
*event1_tanuko
[bg storage="ground.jpg" time="1000"]
【ポンタ】[r]
ふぅ、何とか学校に到着。[l][r][cm]
[chara_show name="midori"]
【みどり先生】[r]
ポンタ君、初日だからって遅刻は駄目よ。[r]
たぬ子さん、この子今日が初日なの、学内を案内してあげて！[l][r][cm]
この方は、この学園の保健室の先生だ。アルビノっていうのかな、全身真っ白できれいだ。[l][r][cm]
【？】[r]
わかりました、みどり先生。[l][r][cm]
[chara_show name="tanuko"]
[chara_hide name="midori"]
【たぬ子】[r]
ポンタ君、生徒会長の私が学園を案内するわ。[r]
先生も言っていたけれど、時間を守ることは大事よ！[l][r][cm]
【たぬ子】[r]
じー、、、[r]
あなたってどうして朝からそんなにぼさぼさなの？がしがしっ[l][r]
たぬ子さんは急に僕の頭やら尻尾やらを整え始めた。ちょっと痛い。[l][r][cm]

■えらんで！[l][r]
[link target=*event1_tanuko_love]＞ありがとう、きれいに整えてくれてうれしいよ。[endlink][r]
[link target=*event1_tanuko_friend]＞急に何するのさ！やさしくしてよ！[endlink][r]
[link target=*event1_tanuko_bad]＞へたくそ！自分でするから触らないで！[endlink][r]
[s]

*event1_tanuko_love
[iscript]
f.tanuko_love += 2;
[endscript]
[cm]
【たぬ子】[r]
どういたしまして！素直でいい子ね！[l][r]
それに整えたらとってもイケたぬじゃない！見直したわ！[l][r][cm]
【ポンタ】[r]
イケ、、、なんて？ほめられた？[l][r][cm]
[jump target=*event1_tanuko_common]

*event1_tanuko_friend
[iscript]
f.tanuko_love += 1;
[endscript]
[cm]
【たぬ子】[r]
わるかったわ！でもそこまで驚かなくてもいいじゃない？[l][r][cm]
[jump target=*event1_tanuko_common]

*event1_tanuko_bad
[cm]
【たぬ子】[r]
ご、ごめんなさい、、、しゅん、、、[l][r][cm]
[jump target=*event1_tanuko_common]

*event1_tanuko_common
[chara_show name="midori"]
[cm]
【みどり先生】[r]
まぁまぁ！じゃ、とにかくあとはよろしくね！[l][r][cm]
【たぬ子】[r]
はい、先生。[l][r][cm]
[chara_hide name="midori"]
【たぬ子】[r]
まずは、校庭に植えられているたぬ樹から説明するわね[l][r][cm]
【たぬ子】[r]
この学園にはたぬ樹の伝説というジンクスがあるの。[l][r][cm]
【たぬ子】[r]
たぬ樹の下で毛づくろいをして思いが通じ合った2匹は永遠に結ばれ、子宝にも恵まれる。そんなジンクスよ。[l][r]
私はジンクスはどうかと思っているけれど、この学園の女子はみんな気になっていることだと思うの。[l][r]
春にはたぬ樹祭という伝統行事もあるわ。覚えておいて！[l][r][cm]
【たぬ子】[r]
あと、たぬきにとって、冬から春にかけて真剣な恋の季節になるからイベントも目白押しよ！[l][r]
今は秋だからこれからが楽しみね[l][r]
じゃぁ、次は教室を案内するわね！[l][r][cm]
[chara_hide name="tanuko"]
[jump target="*event1_tanuyo"]

; たぬ代：追いかけっこ
*event1_tanuyo
[bg storage="ground.jpg" time="1000"]
一通りの案内を終え、僕は一人で校庭を回ってみることにした。[l][r][cm]
[chara_show name="tanuyo"]
【?】[r]
あなた転入生？私たぬ代！追いかけっこしよ！[l][r][cm]
赤茶色の毛並みともふもふしっぽの小さい子が突進！[l][r][cm]
【ポンタ】[r]
僕はポンta[l][r][cm]
【たぬ代】[r]
どーん★[l][r][cm]
【ポンタ】[r]
わぁ！この子いきなり何？！？！[l][r][cm]
そして、なにやら奥の方から声が聞こえてくる。[l][r][cm]
[chara_show name="other_tanuki"]
【モブたぬき】[r]
やーい、たぬ代、今日も小さくて子供みたいだな！[l][r][cm]
【たぬ代】[r]
うるさーい！子供扱いしないで！[l][r][cm]
[chara_hide name="tanuyo"]
[chara_show name="ponta"]
[bg storage="ground.jpg" time="1000"]

■えらんで！[l][r]
[link target=*event1_tanuyo_love]＞おい、そこのモブ！見てたか、たぬ代はお前なんかより足が速くてすごいぞ！？[endlink][r]
[link target=*event1_tanuyo_friend]＞まぁまぁまぁ、いじめはやめてもろて。[endlink][r]
[link target=*event1_tanuyo_bad]＞まぁ、確かに小さいしな。[endlink][r]
[s]

*event1_tanuyo_love
[iscript]
f.tanuyo_love += 2;
[endscript]
[cm]
[chara_show name="ponta"]
【モブたぬき】[r]
くそ、お前誰だ？！覚えてろよー！[l][r][cm]
[chara_hide name="other_tanuki"]
【たぬ代】[r]
ポンタ、ありがとう。。。びしっとしてかっこよかった！[l][r]
君なら私の元気についてこれるよね！[l][r][cm]
【ポンタ】[r]
ああ、対等にあそぼう！[l][r][cm]
[chara_hide name="tanuyo"]
[chara_hide name="ponta"]
[jump target="*event1_check"]

*event1_tanuyo_friend
[iscript]
f.tanuyo_love += 1;
[endscript]
[cm]
【モブたぬき】[r]
はぁ？い、いじめてねぇし！むしろっ[l][r]
くそ、なんでもねぇ！！！[l][r][cm]
[chara_hide name="other_tanuki"]
[chara_show name="ponta"]
【ポンタ】[r]
あいつ、、、[l][r][cm]
[chara_show name="tanuyo"]
【たぬ代】[r]
さ、いやな奴はどっかいったし、対等に遊ぼう！[l][r][cm]
【ポンタ】[r]
そ、そうだな、、、[l][r][cm]
[chara_hide name="tanuyo"]
[chara_hide name="ponta"]
[jump target="*event1_check"]

*event1_tanuyo_bad
[cm]
【たぬ代】[r]
…もう、ポンタまで子供扱いしないで！[l][r][cm]
[chara_hide name="other_tanuki"]
[chara_hide name="tanuyo"]
[chara_hide name="ponta"]
[jump target="*event1_check"]

; ルート選択
*event1_check
[bg storage="defaultbg.png"]
どの子を追いかける?えらんで！[l][r]
[chara_mod name="tanumi" face="default"]
[chara_mod name="tanuyo" face="default"]
[chara_mod name="tanuko" face="default"]
[chara_show name="tanumi"]
[chara_show name="tanuko"]
[chara_show name="tanuyo"]
[link target=*tanumi]＞たぬ美：青いお花がトレードマーク、体の大きなおっとり女子[endlink][r]
[link target=*tanuko]＞たぬ子：ピンクのリボンがトレードマーク、しっかりきっちり頼りになる女子[endlink][r]
[link target=*tanuyo]＞たぬ代：お星さまがトレードマーク、元気で小柄な赤毛の女子[endlink][r]
[s]

*tanumi
[cm]
[chara_hide name="tanuko"]
[chara_hide name="tanuyo"]
体の大きさは、愛の大きさ！！[l][r][cm]
[chara_hide name="tanumi"]
[jump target="*tanumi_event2"]

*tanuko
[cm]
[chara_hide name="tanumi"]
[chara_hide name="tanuyo"]
パーフェクトなたぬ女子！！[l][r][cm]
[chara_hide name="tanuko"]
[jump target="*tanuko_event2"]

*tanuyo
[cm]
[chara_hide name="tanuko"]
[chara_hide name="tanumi"]
元気でけなげな私でしょ！！[l][r][cm]
[chara_hide name="tanuyo"]
[jump target="*tanuyo_event2"]

; 2. どんぐり収集大会（晩秋、11月）
*tanuyo_event2
[bg storage="forest_autumn.jpg" time="1000"]
今日は晩秋のどんぐり収集大会。たぬ代は今日も元気にどんぐりを集めている。[l][r][cm]
[chara_show name="tanuyo"]
【たぬ代】[r]
ポンタ、どんぐりたくさん集めるよ！[l][r][cm]
【たぬ代】[r]
うぅ…みんなみたいにうまくいかない、、、小さいからダメかな…[l][r][cm]
たぬ代が落ち込む。ポンタが駆け寄る。[l][r][cm]
■えらんで！[l][r]
[link target=*tanuyo_donguri_love]＞君の元気はサイズ関係ない。最高だよ[endlink][r]
[link target=*tanuyo_donguri_friend]＞次はうまくいくさ。一緒に集めよう[endlink][r]
[link target=*tanuyo_donguri_bad]＞僕じゃカバーできない、、、かも？[endlink][r]
[s]

*tanuyo_donguri_love
[iscript]
f.tanuyo_love += 2;
[endscript]
[chara_show name="tanuyo"]
[cm]
【たぬ代】[r]
本当？それならポンタも最高だから私たち最高だね！[l][r][cm]
[jump target="*tanuyo_event3"]

*tanuyo_donguri_friend
[iscript]
f.tanuyo_love += 1;
[endscript]
[cm]
[chara_show name="tanuyo"]
【たぬ代】[r]
うん、一緒なら頑張れる！ありがと！[l][r][cm]
[jump target="*tanuyo_event3"]

*tanuyo_donguri_bad
[cm]
[chara_show name="tanuyo"]
【たぬ代】[r]
…なによー！頼りにならないわね！[l][r][cm]
[jump target="*tanuyo_event3"]

; 3. 嫉妬エピソード（晩秋、11月）
*tanuyo_event3
[bg storage="ground.jpg"]
[cm]
どんぐり収集大会が終わり、それぞれあと片付けをしていた。[r]
ポンタが図書委員のメスたぬきと笑いながらどんぐりを数える。[l][r][cm]
[chara_show name="ponta"]
[chara_show name="other_tanuki"]
物陰から二人を見つめるたぬ代、、、[l][r][cm]
[chara_show name="tanuyo"]
[chara_hide name="ponta"]
[chara_hide name="other_tanuki"]
【たぬ代】[r]
ポンタ、ほかの子と楽しそう…私、子供扱いされないようにもっと頑張らなきゃ！[l][r][cm]
【たぬ代】[r]
わたしも手伝うー！[l][r][cm]
たったったった、どてーん★[l][r][cm]
[chara_show name="ponta"]
【ポンタ】[r]
うわ、大丈夫？？？どうしたの？らしくない、、、[l][r][cm]
[chara_show name="tanuyo"]
【たぬ代】[r]
君が他の子と仲良くして…ちょっと悔しかっただけ！[l][r][cm]
たぬ代が頬を膨らませ、照れながら走り去ろうとする。[l][r][cm]
[chara_hide name="tanuyo"]
[bg storage="ground.jpg"]
■えらんで！[l][r]
[link target=*tanuyo_jealousy_love]＞まって！俺、君のことがほっとけないよ！[endlink][r]
[link target=*tanuyo_jealousy_friend]＞友達として、いつもの元気な君が好きだ。元気出して！[endlink][r]
[link target=*tanuyo_jealousy_bad]＞保健室行って処置してもらいなよ！[endlink][r]
[s]

*tanuyo_jealousy_love
[iscript]
f.tanuyo_love += 2;
[endscript]
[chara_show name="tanuyo"]
[cm]
【たぬ代】[r]
ポンタ…！？う、うれしい！（とぅんく、、、え、なにこれ、、、）[l][r][cm]
[chara_hide name="tanuyo"]
[jump target="*tanuyo_event4"]

*tanuyo_jealousy_friend
[iscript]
f.tanuyo_love += 1;
[endscript]
[cm]
[chara_show name="tanuyo"]
【たぬ代】[r]
友達として…うん、ありがと！また一緒に走ろう！[l][r][cm]
[chara_hide name="tanuyo"]
[jump target="*tanuyo_event4"]

*tanuyo_jealousy_bad
[cm]
[chara_show name="tanuyo"]
【たぬ代】[r]
付き添ってくれないんだね、、、[l][r][cm]
[chara_hide name="tanuyo"]
[jump target="*tanuyo_event4"]

; 4. 冬毛の抜け毛エピソード（初冬、12月）
*tanuyo_event4
[bg storage="classroom.jpg" time="1000"]
[cm]
12月、冬毛への換毛期。ポンタのしっぽが部分的にボリューミーになってきた。[l][r][cm]
[chara_show name="ponta"]
【ポンタ】[r]
うーん、なんか決まらないなぁ…[l][r][cm]
[chara_show name="tanuyo"]
【たぬ代】[r]
ポンタ、君の毛不揃いだねぇ、キレイにしてあげようか？[l][r][cm]
たぬ代がポンタのまわりをくるくる回りながら毛繕い。クルクル回転でポンタが目が回る。[l][r][cm]
【たぬ代】[r]
OK!元気が私の愛だよ！[l][r][cm]
[chara_show name="ponta"]
【ポンタ】[r]
う、うん助かる…（うっぷ、、、）[l][r][cm]
■えらんで！[l][r]
[link target=*tanuyo_fur_love]＞ありがとう。たぬ代も換毛始まったら毛づくろいさせて[endlink][r]
[link target=*tanuyo_fur_friend]＞毛キレイになった。君、いい友達だな[endlink][r]
[link target=*tanuyo_fur_bad]＞クルクルすごいけど…目回るよ[endlink][r]
[s]

*tanuyo_fur_love
[iscript]
f.tanuyo_love += 2;
[endscript]
[cm]
[chara_show name="tanuyo"]
【たぬ代】[r]
やったー！絶対だよ！[l][r][cm]
[chara_hide name="tanuyo"]
[chara_hide name="ponta"]
[jump target="*tanuyo_event5"]

*tanuyo_fur_friend
[iscript]
f.tanuyo_love += 1;
[endscript]
[cm]
[chara_show name="tanuyo"]
【たぬ代】[r]
友達でも、毛キレイにできてよかった！[l][r][cm]
[chara_hide name="tanuyo"]
[chara_hide name="ponta"]
[jump target="*tanuyo_event5"]

*tanuyo_fur_bad
[cm]
[chara_show name="tanuyo"]
【たぬ代】[r]
…目、回っちゃった？ごめんね！[l][r][cm]
[chara_hide name="tanuyo"]
[chara_hide name="ponta"]
[jump target="*tanuyo_event5"]

; 5. クリスマスイベント＆フルーツプレゼント（冬、12月）
*tanuyo_event5
[bg storage="classroom.jpg" time="1000"]
[cm]
時は進み、あっという間にクリスマスの季節が来た。パーティに向けて、学校中でたぬきたちがサンタに変化している。[l][r][cm]
[chara_show name="tanuyo"]
[chara_face name="tanuyo" face="xmas" storage="tanuyo_xmas.png"]
[chara_mod name="tanuyo" face="xmas"]
【たぬ代】[r]
うぅ…また子供向けゲームの担当…子供扱いだよ…[l][r][cm]
[chara_show name="ponta"]
[chara_face name="ponta" face="xmas" storage="ponta_xmas.png"]
[chara_mod name="ponta" face="xmas"]
【ポンタ】[r]
楽しそうじゃないか！ほら、これあげるから一緒に頑張ろう！[l][r][cm]
ポンタが購買でイチゴをプレゼント。[l][r][cm]
■えらんで！[l][r]
[link target=*tanuyo_xmas_friend]＞君の元気でパーティーは最高だ！僕にとって君はそのイチゴのような存在なんだ！[endlink][r]
[link target=*tanuyo_xmas_love]＞みて！たぬ代のおかげでみんな楽しそうだよ！さっすがたぬ代！[endlink][r]
[link target=*tanuyo_xmas_bad]＞まぁ、少し子供っぽけど、いいんじゃない？[endlink][r]
[s]

*tanuyo_xmas_love
[iscript]
f.tanuyo_love += 1;
[endscript]
[cm]
[chara_show name="tanuyo"]
【たぬ代】[r]
でしょ！なかなかセンスいいでしょ？[l][r][cm]
【ポンタ】[r]
うん！最高！[l][r][cm]
[jump target="*tanuyo_event6"]

*tanuyo_xmas_friend
[iscript]
f.tanuyo_love += 2;
[endscript]
[cm]
[chara_hide name="ponta"]
[chara_show name="tanuyo"]
【たぬ代】[r]
？？？どういうこと？？？いみわかんない！[l][r][cm]
[jump target="*tanuyo_event6"]

*tanuyo_xmas_bad
[cm]
[chara_show name="tanuyo"]
【たぬ代】[r]
…うう、気にしてるのに！[l][r][cm]
[jump target="*tanuyo_event6"]

; 6. バレンタインデーイベント：良嫁コンテスト（2月、恋の季節）
*tanuyo_event6
[chara_hide name="ponta"]
[chara_mod name="tanuyo" face="default"]
[bg storage="school_hall.png" time="1000"]
[cm]
2月のたぬきたちはどこか浮足立っている。[l][r]
この時期のたぬき学園は1月から準備をしてきた良嫁コンテストで盛り上がる。[l][r]
良嫁コンテストとは、女子たぬきたちの嫁力を競うイベントである。[l][r]
たぬ代は元気さとけなげで甲斐甲斐しい姿をアピールした。[l][r]

[chara_show name="tanuyo"]
【たぬ代】[r]
ポンタ、子供扱いしないで受け取って！[l][r][cm]
たぬ代がイチゴケーキを差し出す。[l][r][cm]
【たぬ代】[r]
それで、来月のたぬ樹祭のペアになってほしいの、、、[l][r][cm]
【たぬ代】[r]
ポンタに元気をあげたい！ずっと一緒に走りたい！おねがい！[l][r][cm]
観客が「たぬ代、健気！」と拍手。[l][r][cm]
[chara_mod name="ponta" face="default"]
[chara_show name="ponta"]
【ポンタ】[r]
…ありがとな。[l][r][cm]
■えらんで！[l][r]
[link target=*tanuyo_valentine_bad]＞でもごめん、僕は君の気持に答えることができない。妹みたいに思っているんだ。[endlink][r]
[link target=*tanuyo_valentine_love]＞イチゴケーキ最高！君の元気、お嫁さんにするたぬきとして好きだよ。[endlink][r]
[link target=*tanuyo_valentine_friend]＞でもごめん、友達として楽しく一緒にいたいんだ。[endlink][r]
[s]

*tanuyo_valentine_love
[iscript]
f.tanuyo_love += 2;
[endscript]
[cm]
[chara_show name="tanuyo"]
【たぬ代】[r]
ポンタ…君、ほんと大好き！やった！[l][r][cm]
[jump target="*tanuyo_fainal_check"]

*tanuyo_valentine_friend
[iscript]
f.tanuyo_love += 1;
[endscript]
[cm]
[chara_show name="tanuyo"]
【たぬ代】[r]
友達でも、ケーキ喜んでくれてうれしい！[l][r][cm]
[jump target="*tanuyo_fainal_check"]

*tanuyo_valentine_bad
[cm]
[chara_show name="tanuyo"]
【たぬ代】[r]
…やっぱり私は妹なのね、、、[l][r][cm]
[chara_hide name="tanuyo"]
[jump target="*tanuyo_fainal_check"]

*tanuyo_fainal_check
4月、決断の季節ー[l][r]
たぬ代はポンタをたぬ樹に呼び出した。[l][r][cm]
[iscript]
if (f.tanuyo_love >= 10){
    TYRANO.kag.ftag.startTag("jump",{target:"*tanuyo_happy_end"});
} else if (f.tanuyo_love >= 5){
    TYRANO.kag.ftag.startTag("jump",{target:"*tanuyo_normal_end"});
} else {
    TYRANO.kag.ftag.startTag("jump",{target:"*tanuyo_bad_end"});
}
[endscript]

*tanuyo_happy_end
[iscript]
f.tanuyo_love += 2;
[endscript]
[cm]
ポンタとたぬ代は桜咲くたぬ樹の下へやってきた。[l][r][cm]
[chara_show name="tanuyo"]
【たぬ代】[r]
君が対等に見てくれて…ずっと愛してる！[l][r][cm]
[chara_show name="ponta"]
【ポンタ】[r]
俺も君の元気が好きだ。[l][r][cm]
[chara_show name="midori"]
【みどり先生】[r]
愛はたぬ樹に刻まれるわ。[l][r][cm]
[chara_hide name="midori"]
[bg storage="tanutree_spring.jpg" time="1000"]
たぬ代が走りながら毛繕い。桜が舞う中、フルーツサラダを食べ、追いかけっこ。[l][r][cm]
[chara_show name="tanuyo"]
【たぬ代】[r]
君をずっと愛してる！[l][r][cm]
ポンタが毛繕い返し、愛を誓う。[l][r]
たぬ代と爆走Happyエンド★[l][r]
翌年6月には6匹の子たぬきが！それぞれに走り出し、てんてこまいのポンタなのであったー[l][r]
[jump target="*grandend"]

*tanuyo_normal_end
[iscript]
f.tanuyo_love += 1;
[endscript]
[cm]
[chara_show name="ponta"]
【ポンタ】[r]
たぬき友達のスピード、恋の季節でもすげぇぜ[l][r][cm]
[chara_show name="tanuyo"]
【たぬ代】[r]
君、最高の友達！一緒に走ろう！[l][r][cm]
[chara_show name="ponta"]
【ポンタ】[r]
いい友達だ。[l][r][cm]
フルーツを食べ、桜の下で追いかけっこ。友情を深める。[l][r]
[chara_show name="tanuyo"]
【たぬ代】[r]
ずっと友達だよ！[l][r][cm]
[jump target="*grandend"]

*tanuyo_bad_end
[cm]
[chara_show name="ponta"]
【ポンタ】[r]
元気は認めるが…たぬきジンクス、わかんねぇ[l][r][cm]
[chara_show name="tanuyo"]
【たぬ代】[r]
君には私の気持ちがわからない…[l][r][cm]
たぬ代が走り去る。[l][r][cm]
[chara_hide name="tanuyo"]
[chara_show name="ponta"]
【ポンタ】[r]
仕方ない…[l][r][cm]
【ポンタ】[r]
恋の季節、たぬきのスピードについていけねぇ[l][r][cm]
[jump target="*grandend"]

; --- たぬ子ルート ---
; 2. 化け術コンテスト（晩秋、11月）
*tanuko_event2
[bg storage="school_hall.png" time="1000"]
11月も終わりに近づき、たぬき学園では化け術コンテストの日になっていた。[l][r]
たぬ子がウサギに化けて完璧演技を見せる。[l][r][cm]
[chara_face name="tanuko" face="rabbit" storage="tanuko_rabbit.png"]
[chara_mod name="tanuko" face="rabbit"]
[chara_show name="tanuko"]
【たぬ子】[r]
ポンタ君、私の間違いのない演技、ちゃんと見ててね！[l][r]
緊張して失敗し、子狸の姿に。たぬ子はしょんぼり、、、[l][r][cm]
[chara_show name="ponta"]
■えらんで！[l][r]
[link target=*tanuko_contest_love]＞君の真面目さ、最高だよ。次は絶対完璧！[endlink][r]
[link target=*tanuko_contest_friend]＞失敗しても大丈夫。一緒に練習しよう！[endlink][r]
[link target=*tanuko_contest_bad]＞子狸でも、まぁ悪くないかな。頑張って！[endlink][r]
[s]

*tanuko_contest_love
[iscript]
f.tanuko_love += 2;
[endscript]
[cm]
[chara_show name="tanuko"]
【たぬ子】[r]
緊張しちゃったんだよね…でも次はうまくいくよ！[l][r][cm]
【たぬ子】[r]
ポンタ君、応援ありがとう！次は完璧にするわ！[l][r][cm]
[chara_hide name="tanuko"]
[chara_hide name="ponta"]
[jump target="*tanuko_event3"]

*tanuko_contest_friend
[iscript]
f.tanuko_love += 1;
[endscript]
[cm]
[chara_show name="ponta"]
【ポンタ】[r]
ほら、たぬ子らしくシャキッとして！[l][r][cm]
[chara_show name="tanuko"]
【たぬ子】[r]
そうね、友達として、一緒に練習して頑張るわ！[l][r][cm]
[chara_hide name="tanuko"]
[chara_mod name="tanuko" face="default"]
[chara_hide name="ponta"]
[jump target="*tanuko_event3"]

*tanuko_contest_bad
[cm]
[chara_show name="tanuko"]
【たぬ子】[r]
ご、ごめん…はじめが大事なのに…[l][r][cm]
[chara_hide name="tanuko"]
[chara_hide name="ponta"]
[jump target="*tanuko_event3"]

; 3. 嫉妬エピソード（晩秋、11月）
*tanuko_event3
[bg storage="room.jpg" time="1000"]
[cm]
生徒会室。ポンタが後輩のメスたぬきと書類整理で笑い合う。[l][r]
[chara_show name="ponta"]
[chara_show name="other_tanuki"]
物陰から見つめるたぬ子…[l][r][cm]
[chara_show name="tanuko"]
[chara_hide name="other_tanuki"]
【たぬ子】[r]
ポンタ君、楽しそうね…茶目っ気があってかわいい子ね。私と正反対だわ、、、[l][r][cm]
たぬ子がムスッとしながらニンジンをガリガリ。[l][r][cm]
[chara_show name="ponta"]
【ポンタ】[r]
たーぬ子！こんなところでムスッとしてどうしたの？[l][r][cm]
【たぬ子】[r]
他の子と楽しそうだと、ちょっと悔しいの…[l][r][cm]
【ポンタ】[r]
そっか、じゃぁこれ食べて元気出して！[l][r][cm]
■えらんで！[l][r]
[link target=*tanuko_jealousy_love]＞ケール[endlink][r]
[link target=*tanuko_jealousy_friend]＞とりにく[endlink][r]
[link target=*tanuko_jealousy_bad]＞駄菓子[endlink][r]
[s]

*tanuko_jealousy_love
[iscript]
f.tanuko_love += 2;
[endscript]
[cm]
[chara_show name="tanuko"]
【たぬ子】[r]
ポンタ君…！わたし、これほんと健康的で大好き！[l][r][cm]
[chara_hide name="tanuko"]
[chara_hide name="ponta"]
[jump target="*tanuko_event4"]

*tanuko_jealousy_friend
[iscript]
f.tanuko_love += 1;
[endscript]
[cm]
[chara_show name="tanuko"]
【たぬ子】[r]
ありがとう、、、タンパク質もたまには必要よね！[l][r][cm]
[chara_hide name="tanuko"]
[chara_hide name="ponta"]
[jump target="*tanuko_event4"]

*tanuko_jealousy_bad
[cm]
[chara_show name="tanuko"]
【たぬ子】[r]
…うう、、、これ私嫌い！！[l][r][cm]
[chara_hide name="tanuko"]
[chara_hide name="ponta"]
[jump target="*tanuko_event4"]

; 4. 冬毛の抜け毛エピソード（初冬、12月）
*tanuko_event4
[cm]
[bg storage="classroom.jpg" time="1000"]
12月、冬毛の換毛期。ポンタのしっぽがモサモサ。[l][r][cm]
[chara_show name="ponta"]
【ポンタ】[r]
人間ならこんな毛、ありえないよ…[l][r][cm]
[chara_show name="tanuko"]
【たぬ子】[r]
ポンタ君、清潔が大事よ！私がキレイにしてあげる！[l][r][cm]
たぬ子が少し強めに毛繕い。[l][r][cm]
【たぬ子】[r]
君を健康に保つのが私の愛よ！[l][r][cm]
[chara_show name="ponta"]
【ポンタ】[r]
う、うん、助かる…！[l][r][cm]
■えらんで！[l][r]
[link target=*tanuko_fur_love]＞強めの毛繕い、最高！君の真面目さ、好きだよ！[endlink][r]
[link target=*tanuko_fur_friend]＞毛、キレイになった！君、いい友達だな。[endlink][r]
[link target=*tanuko_fur_bad]＞力強いけど…ちょっと痛いかな…[endlink][r]
[s]

*tanuko_fur_love
[iscript]
f.tanuko_love += 2;
[endscript]
[cm]
[chara_show name="tanuko"]
【たぬ子】[r]
ポンタ君、君に尽くしたい！大好きよ！[l][r][cm]
[chara_hide name="tanuko"]
[chara_hide name="ponta"]
[jump target="*tanuko_event5"]

*tanuko_fur_friend
[iscript]
f.tanuko_love += 1;
[endscript]
[cm]
[chara_show name="tanuko"]
【たぬ子】[r]
友達でも、毛キレイにできてよかった！[l][r][cm]
[chara_hide name="tanuko"]
[chara_hide name="ponta"]
[jump target="*tanuko_event5"]

*tanuko_fur_bad
[cm]
[chara_show name="tanuko"]
【たぬ子】[r]
…力、強すぎた？ごめんね！[l][r][cm]
[chara_hide name="tanuko"]
[chara_hide name="ponta"]
[jump target="*tanuko_event5"]

; 5. クリスマスイベント＆野菜プレゼント（冬、12月）
*tanuko_event5
[cm]
[bg storage="tanutree_winter.jpg" time="1000"]
クリスマスパーティーの日がきた。たぬ子がきっちり飾り付けを指揮している。[l][r]
[chara_show name="tanuko"]
【たぬ子】[r]
ポンタ君、私のサツマイモケーキ、食べて？[l][r][cm]
[chara_face name="ponta" face="xmas" storage="ponta_xmas.png"]
[chara_mod name="ponta" face="xmas"]
[chara_show name="ponta"]
ポンタがケーキを食べる。[l][r][cm]
【ポンタ】[r]
うまい！[l][r][cm]
[chara_show name="tanuko"]
【たぬ子】[r]
2月になったら、もっと君と…ね。[l][r][cm]
たぬ子がニンジンスムージーもプレゼント。[l][r][cm]
【たぬ子】[r]
健康が私の愛よ！[l][r][cm]
■えらんで！[l][r]
[link target=*tanuko_xmas_love]＞ケーキ最高！君の真面目さ、めっちゃ好きだよ！[endlink][r]
[link target=*tanuko_xmas_friend]＞ケーキうまい！君、最高の友達だな！[endlink][r]
[link target=*tanuko_xmas_bad]＞ケーキいいけど…ちょっと野菜多めかな？[endlink][r]
[s]

*tanuko_xmas_love
[iscript]
f.tanuko_love += 2;
[endscript]
[cm]
[chara_show name="tanuko"]
【たぬ子】[r]
ポンタ君…君、ほんと大好き！[l][r][cm]
[chara_show name="ponta"]
【ポンタ】[r]
サツマイモケーキで心、つかまれたよ！[l][r][cm]
[chara_hide name="tanuko"]
[chara_hide name="ponta"]
[chara_mod name="ponta" face="default"]
[jump target="*tanuko_event6"]

*tanuko_xmas_friend
[iscript]
f.tanuko_love += 1;
[endscript]
[cm]
[chara_show name="tanuko"]
【たぬ子】[r]
友達として、喜んでくれてうれしいわ！[l][r][cm]
【たぬ子】[r]
これからも一緒に楽しもうね！[l][r][cm]
[chara_hide name="tanuko"]
[chara_hide name="ponta"]
[chara_mod name="ponta" face="default"]
[jump target="*tanuko_event6"]

*tanuko_xmas_bad
[cm]
[chara_show name="tanuko"]
【たぬ子】[r]
…野菜、押しすぎた？ごめんね…[l][r][cm]
[chara_hide name="tanuko"]
[chara_hide name="ponta"]
[chara_mod name="ponta" face="default"]
[jump target="*tanuko_event6"]

; 6. バレンタインデーイベント：良嫁コンテスト（2月、恋の季節）
*tanuko_event6
[cm]
[bg storage="school_hall.png" time="1000"]
2月になり恋の季節、良嫁コンテストの日が来た。[r]
良嫁コンテストとは、女子たぬきたちの嫁力を競うイベントである。[l][r][cm]
そわそわのたぬきたちはこの日のために1カ月かけて準備をしてきた。[l][r][cm]
ほかの生徒たちを観客に、たぬ子が「強めの毛繕いと健康的な生活」をアピール。丁寧な毛繕いとニンジンスムージーを披露。[l][r]
そして、告白を始めた。[l][r][cm]
[chara_show name="tanuko"]
【たぬ子】[r]
ポンタ君、私から愛を込めて！[l][r][cm]
たぬ子がスムージーを渡す。[l][r][cm]
【たぬ子】[r]
ポンタ君をずっと健康で支えたい！たぬ樹伝説のペアになってほしいの！[l][r][cm]
観客が「たぬ子、完璧！」と拍手。[l][r][cm]
[chara_show name="ponta"]
【ポンタ】[r]
…ありがとな。[l][r][cm]
■えらんで！[l][r]
[link target=*tanuko_valentine_love]＞スムージー最高！君の真面目さ、お嫁さんとして最高！[endlink][r]
[link target=*tanuko_valentine_friend]＞スムージーうまい！最高の友達だよ！[endlink][r]
[link target=*tanuko_valentine_bad]＞スムージーもいいけど…毛づくろいはちょっと力強いかな…[endlink][r]
[s]

*tanuko_valentine_love
[iscript]
f.tanuko_love += 2;
[endscript]
[cm]
[chara_show name="tanuko"]
【たぬ子】[r]
ポンタ君…君、ほんと大好き！[l][r][cm]
[chara_show name="ponta"]
【ポンタ】[r]
君のとっても真面目な愛、受け取ったよ！[l][r][cm]
[chara_hide name="tanuko"]
[chara_hide name="ponta"]
[jump target="*tanuko_final_check"]

*tanuko_valentine_friend
[iscript]
f.tanuko_love += 1;
[endscript]
[cm]
[chara_show name="tanuko"]
【たぬ子】[r]
友達でも、ケーキ喜んでくれてうれしい！[l][r][cm]
[chara_hide name="tanuko"]
[chara_hide name="ponta"]
[jump target="*tanuko_final_check"]

*tanuko_valentine_bad
[cm]
[chara_show name="tanuko"]
【たぬ子】[r]
…力、強すぎた？ごめんね…[l][r][cm]
[chara_hide name="tanuko"]
[chara_hide name="ponta"]
[jump target="*tanuko_final_check"]

; 7. たぬ樹の下での毛繕い（4月、恋の季節）
*tanuko_final_check
4月、決断の季節ー[l][r]
たぬ子はポンタをたぬ樹に呼び出した。[l][r][cm]
[iscript]
if (f.tanuko_love >= 10) {
    TYRANO.kag.ftag.startTag("jump", {target:"*tanuko_happy_end"});
} else if (f.tanuko_love >= 5) {
    TYRANO.kag.ftag.startTag("jump", {target:"*tanuko_normal_end"});
} else {
    TYRANO.kag.ftag.startTag("jump", {target:"*tanuko_bad_end"});
}
[endscript]

*tanuko_happy_end
[iscript]
f.tanuko_love += 2;
[endscript]
[cm]
[bg storage="tanutree_spring.jpg" time="1000"]
ポンタとたぬ子は桜咲くたぬ樹の下へやってきた。
たぬ子がニンジンスムージーを用意し、強めに毛繕い。[l][r][cm]
[chara_show name="tanuko"]
【たぬ子】[r]
ポンタ君、君を健康に支えたい…ジンクス信じたい！[r]
君のこと、本気で大好き！[l][r][cm]
[chara_show name="ponta"]
【ポンタ】[r]
君の真面目さ、最高だよ！[l][r][cm]
【ポンタ】[r]
君をずっと愛してる！[l][r][cm]
ポンタが毛繕い返し、愛を誓う。[l][r]
たぬ子と品行方正Happyエンド★[l][r]
翌年6月には4匹の子たぬきが！子たぬきにまで怒られながら子育てをするポンタなのであったー[l][r]
[jump target="*grandend"]

*tanuko_normal_end
[iscript]
f.tanuko_love += 1;
[endscript]
[cm]
[bg storage="tanutree_spring.jpg" time="1000"]
[chara_show name="ponta"]
【ポンタ】[r]
たぬ子、友達でもしっかりしていて最高だぜ！[l][r][cm]
[chara_show name="tanuko"]
【たぬ子】[r]
君、最高の友達よ！[l][r][cm]
[chara_show name="ponta"]
【ポンタ】[r]
いい友達だ。[l][r][cm]
スムージーを飲み、桜の下で健康的な遊び。[l][r]
[chara_show name="tanuko"]
【たぬ子】[r]
ずっと友達よ！[l][r][cm]
たぬ子と友達エンド★
[chara_hide name="tanuko"]
[chara_hide name="ponta"]
[jump target="*grandend"]

*tanuko_bad_end
[cm]
[bg storage="tanutree_spring.jpg" time="1000"]
[chara_show name="ponta"]
【ポンタ】[r]
真面目は認めるけど…たぬきのジンクス、わからないよ…[l][r][cm]
[chara_show name="tanuko"]
【たぬ子】[r]
君には私の気持ちがわからない…[l][r][cm]
たぬ子が桜の下で去る。[l][r][cm]
[chara_hide name="tanuko"]
[chara_show name="ponta"]
【ポンタ】[r]
仕方ない…君の愛、僕にはハードル高すぎる。[l][r][cm]
たぬ子は思い出となった★
[chara_hide name="ponta"]
[jump target="*grandend"]

; --- たぬ美ルート ---
; 2. 化け術コンテスト（晩秋、11月）
*tanumi_event2
[bg storage="school_hall.png" time="1000"]
化け術コンテストの日。たぬ美がクマに化けて大胆な演技を見せる。[l][r][cm]
[chara_face name="tanumi" face="kuma" storage="tanumi_kuma.png"]
[chara_mod name="tanumi" face="kuma"]
[chara_show name="tanumi"]
【たぬ美】[r]
ポンタ君！同じ学校って知って探してたの！私の大胆な演技、ちゃんと見ててね！[l][r][cm]
[chara_show name="ponta"]
緊張して失敗し、子狸の姿に。[l][r][cm]
[chara_show name="ponta"]
【ポンタ】[r]
君のBIGな魅力、失敗してもすごいよ！[l][r][cm]
[chara_show name="tanumi"]
【たぬ美】[r]
ポンタ君、君の言葉で頑張れるよ！[l][r][cm]
■えらんで！[l][r]
[link target=*tanumi_contest_love]＞君のBIGな魅力、最高だよ！次は絶対すごい！[endlink][r]
[link target=*tanumi_contest_friend]＞失敗しても大丈夫。一緒に練習しよう！[endlink][r]
[link target=*tanumi_contest_bad]＞子狸でも、まぁ悪くないかな。頑張って！[endlink][r]
[s]

*tanumi_contest_love
[iscript]
f.tanumi_love += 2;
[endscript]
[cm]
[chara_show name="tanumi"]
【たぬ美】[r]
子狸でもBIGで…かっこいいね！[l][r][cm]
【たぬ美】[r]
ポンタ君、応援ありがとう！次は絶対成功するよ！[l][r][cm]
[chara_hide name="tanumi"]
[chara_mod name="tanumi" face="default"]
[chara_hide name="ponta"]
[jump target="*tanumi_event3"]

*tanumi_contest_friend
[iscript]
f.tanumi_love += 1;
[endscript]
[cm]
[chara_show name="tanumi"]
【ポンタ】[r]
失敗しても、たぬ美らしいくて魅力的だよ！[l][r][cm]
【たぬ美】[r]
友達として、練習つきあってよ！[l][r][cm]
[chara_hide name="tanumi"]
[chara_hide name="ponta"]
[jump target="*tanumi_event3"]

*tanumi_contest_bad
[cm]
[chara_show name="tanumi"]
【たぬ美】[r]
…でかいって言うの、禁止だよ！[l][r][cm]
[chara_hide name="tanumi"]
[chara_hide name="ponta"]
[jump target="*tanumi_event3"]

; 3. 嫉妬エピソード（晩秋、11月）
*tanumi_event3
[cm]
[bg storage="kitchen.png" time="1000"]
ある日の調理室。ポンタが料理部のメスたぬきと肉料理を試食。[l][r]
[chara_show name="ponta"]
[chara_show name="other_tanuki"]
物陰から見つめるたぬ美…[l][r][cm]
[chara_show name="tanumi"]
[chara_hide name="other_tanuki"]
[chara_hide name="ponta"]
【たぬ美】[r]
ポンタ君、楽しそう…やっぱり小さい子の方がかわいいよね、、、[l][r][cm]
たぬ美がしょんぼりしかし豪快に、肉をモグモグ。[l][r][cm]
[chara_show name="ponta"]
【ポンタ】[r]
たぬ美ちゃん！なんか元気なさそうだけど大丈夫？[l][r][cm]
[chara_show name="tanumi"]
【たぬ美】[r]
他の子と楽しそうにしてて、ちょっと寂しかったの…[l][r][cm]
【ポンタ】[r]
そっか、じゃぁこれ食べて元気出して！[l][r][cm]
■えらんで！[l][r]
[link target=*tanumi_jealousy_bad]＞スナック菓子[endlink][r]
[link target=*tanumi_jealousy_love]＞とりにく[endlink][r]
[link target=*tanumi_jealousy_friend]＞にんじん[endlink][r]
[s]

*tanumi_jealousy_love
[iscript]
f.tanumi_love += 2;
[endscript]
[cm]
【たぬ美】[r]
ポンタ君…！私の好きなもの知ってたの？？？ほんと大好き！[l][r][cm]
[chara_hide name="tanumi"]
[chara_hide name="ponta"]
[jump target="*tanumi_event4"]

*tanumi_jealousy_friend
[iscript]
f.tanumi_love += 1;
[endscript]
[cm]
[chara_show name="tanumi"]
【たぬ美】[r]
おやさい、、、健康のためにはちょっとは食べないとね！[l][r][cm]
[chara_hide name="tanumi"]
[chara_hide name="ponta"]
[jump target="*tanumi_event4"]

*tanumi_jealousy_bad
[cm]
[chara_show name="tanumi"]
【たぬ美】[r]
こんなのだめよ！！たぬきの食べるものじゃないわ！[l][r][cm]
[chara_hide name="tanumi"]
[chara_hide name="ponta"]
[jump target="*tanumi_event4"]

; 4. 冬毛の抜け毛エピソード（初冬、12月）
*tanumi_event4
[cm]
[bg storage="classroom.jpg" time="1000"]
冬毛の換毛期。ポンタのしっぽが不揃いにモサモサしている。[l][r][cm]
[chara_show name="ponta"]
【ポンタ】[r]
人間ならこんな毛、ありえないよ…ぺろぺろ、、、[l][r][cm]
[chara_show name="tanumi"]
【たぬ美】[r]
ポンタ君、キレイにしてあげるよ！[l][r][cm]
たぬ美がおおざっぱに毛繕い。[l][r]
【たぬ美】[r]
私の愛はたぬ樹よりでかいよ！[l][r][cm]
[chara_show name="ponta"]
【ポンタ】[r]
う、うん、助かる…！[l][r][cm]
■えらんで！[l][r]
[link target=*tanumi_fur_love]＞心地よい毛づくろいたまらないね！！[endlink][r]
[link target=*tanumi_fur_friend]＞毛、キレイになった！君、いい友達だな。[endlink][r]
[link target=*tanumi_fur_bad]＞ちょっとおざっぱすぎるかな…[endlink][r]
[s]

*tanumi_fur_love
[iscript]
f.tanumi_love += 2;
[endscript]
[cm]
[chara_show name="tanumi"]
【たぬ美】[r]
心地よくできてよかった！またやってあげるね！[l][r][cm]
[chara_hide name="tanumi"]
[chara_hide name="ponta"]
[jump target="*tanumi_event5"]

*tanumi_fur_friend
[iscript]
f.tanumi_love += 1;
[endscript]
[cm]
[chara_show name="tanumi"]
【たぬ美】[r]
友達でも、毛をキレイにできてよかった！[l][r][cm]
[chara_hide name="tanumi"]
[chara_hide name="ponta"]
[jump target="*tanumi_event5"]

*tanumi_fur_bad
[cm]
[chara_show name="tanumi"]
【たぬ美】[r]
…ご、ごめん！力入れたつもりはなかったんだけど、、、[l][r][cm]
[chara_hide name="tanumi"]
[chara_hide name="ponta"]
[jump target="*tanumi_event5"]

; 5. クリスマスイベント＆肉プレゼント（冬、12月）
*tanumi_event5
[cm]
[bg storage="tanutree_winter.jpg" time="1000"]
今日はクリスマスパーティー。たぬ美がBIGな肉料理を振る舞う。[l][r]
[chara_show name="tanumi"]
【たぬ美】[r]
ポンタ君、食べて！[l][r][cm]
[chara_face name="ponta" face="xmas" storage="Ponta_xmas.png"]
[chara_mod name="ponta" face="xmas"]
[chara_show name="ponta"]
もぐもぐ、、、うまい！[l][r][cm]
[chara_show name="tanumi"]
【たぬ美】[r]
自信が出てきちゃった！もう大きいことで悩んだりしないわ！[l][r][cm]
■えらんで！[l][r]
[link target=*tanumi_xmas_love]＞肉も君のBIGな愛、めっちゃ好きだよ！[endlink][r]
[link target=*tanumi_xmas_friend]＞肉うまい！君、こんな友達を持てて、僕は幸せだよ！[endlink][r]
[link target=*tanumi_xmas_bad]＞肉いいけど…ハグ、ちょっと強すぎるかな？[endlink][r]
[s]

*tanumi_xmas_love
[iscript]
f.tanumi_love += 2;
[endscript]
[cm]
[chara_show name="tanumi"]
【たぬ美】[r]
ポンタ君…君、ほんと大好き！[l][r][cm]
[chara_show name="ponta"]
【ポンタ】[r]
君の大きな愛、ぎゅーっと感じるよ！[l][r][cm]
[chara_hide name="tanumi"]
[chara_hide name="ponta"]
[chara_mod name="ponta" face="default"]
[jump target="*tanumi_event6"]

*tanumi_xmas_friend
[iscript]
f.tanumi_love += 1;
[endscript]
[cm]
[chara_show name="tanumi"]
【たぬ美】[r]
と、友達として？、喜んでくれてうれしい！[l][r][cm]
【たぬ美】[r]
これからも一緒に楽しもうね！[l][r][cm]
[chara_hide name="tanumi"]
[chara_hide name="ponta"]
[chara_mod name="ponta" face="default"]
[jump target="*tanumi_event6"]

*tanumi_xmas_bad
[cm]
[chara_show name="tanumi"]
【たぬ美】[r]
…ハグ、強すぎた？ごめんね！[l][r][cm]
[chara_hide name="tanumi"]
[chara_hide name="ponta"]
[chara_mod name="ponta" face="default"]
[jump target="*tanumi_event6"]

; 6. バレンタインデーイベント：良嫁コンテスト（2月、恋の季節）
*tanumi_event6
[cm]
[bg storage="school_hall.png" time="1000"]
年が明け、2月は恋の季節。たぬき学園では1カ月かけて良嫁コンテストの用意をする。[r]
良嫁コンテストとは、女子たぬきたちの嫁力を競うイベントである。[l][r][cm]
ほかの生徒を観客にステージではたぬ美が「優しさと恵まれたボディ」をアピール。[l][r][cm]
続けて、告白をはじめた。[l][r][cm]
[chara_show name="tanumi"]
【たぬ美】[r]
ポンタ君、でっかい愛をあげるよ！[r]
たぬ樹のペアになって、ポンタ君をぎゅーっと幸せにしたい！私の肉入りおやつをうけとって！[l][r][cm]
観客が「たぬ美、でっかい愛！」と拍手。[l][r][cm]
[chara_show name="ponta"]
【ポンタ】[r]
…肉、、入りケーキ、、、聞いたことない料理だけどありがとな。[l][r][cm]
■えらんで！[l][r]
[link target=*tanumi_valentine_love]＞君のBIGな愛、このケーキみたいに沁みたよ！よろこんで！[endlink][r]
[link target=*tanumi_valentine_friend]＞ケーキうまい！最高の友達だよ！[endlink][r]
[link target=*tanumi_valentine_bad]＞肉入りおやつはないわ、、、[endlink][r]
[s]

*tanumi_valentine_love
[iscript]
f.tanumi_love += 2;
[endscript]
[cm]
[chara_show name="tanumi"]
【たぬ美】[r]
ポンタ君…君、ほんと最高！どきどきしちゃった！[l][r][cm]
[chara_show name="ponta"]
【ポンタ】[r]
君の大きな愛、受け取ったよ！[l][r][cm]
[chara_hide name="tanumi"]
[chara_hide name="ponta"]
[jump target="*tanumi_final_check"]

*tanumi_valentine_friend
[iscript]
f.tanumi_love += 1;
[endscript]
[cm]
[chara_show name="tanumi"]
【たぬ美】[r]
友達でも、ケーキ喜んでくれてうれしい！[l][r][cm]
【ポンタ】[r]
これからも一緒に楽しもう！[l][r][cm]
[chara_hide name="tanumi"]
[chara_hide name="ponta"]
[jump target="*tanumi_final_check"]

*tanumi_valentine_bad
[cm]
[chara_show name="tanumi"]
【たぬ美】[r]
…ひどい！せめて食べてから言ってよ！失礼しちゃう！[l][r][cm]
[chara_hide name="tanumi"]
[chara_hide name="ponta"]
[jump target="*tanumi_final_check"]

; 7. たぬ樹の下での毛繕い（4月、恋の季節）
*tanumi_final_check
4月、決断の季節ー[l][r]
たぬ美はポンタをたぬ樹に呼び出した。[l][r][cm]
[iscript]
if (f.tanumi_love >= 10) {
    TYRANO.kag.ftag.startTag("jump", {target:"*tanumi_happy_end"});
} else if (f.tanumi_love >= 5) {
    TYRANO.kag.ftag.startTag("jump", {target:"*tanumi_normal_end"});
} else {
    TYRANO.kag.ftag.startTag("jump", {target:"*tanumi_bad_end"});
}
[endscript]

*tanumi_happy_end
[iscript]
f.tanumi_love += 2;
[endscript]
[cm]
[bg storage="tanutree_spring.jpg" time="1000"]
ポンタとたぬ美は桜咲くたぬ樹の下へやってきた。[r]
たぬ美が肉入りおにぎりを用意し、BIGに毛繕い。[l][r][cm]
[chara_show name="tanumi"]
【たぬ美】[r]
ねえ、ポンタ君はたぬき樹のジンクス信じてる？
私ね、君をぎゅーっと包みたい…ジンクス信じたい！[l][r][cm]
【たぬ美】[r]
君のこと、本気で大好き！[l][r][cm]
[chara_show name="ponta"]
【ポンタ】[r]
君の大きさ、最高だよ！[l][r][cm]
【ポンタ】[r]
君をぎゅーっと愛してる！[l][r][cm]
ポンタが毛繕い返し、愛を誓う。[l][r][cm]
たぬ美のBigな愛を受けてHappyエンド★[l][r]
翌年6月にはBigな双子の子たぬきが！4匹でぬくぬくと暮らしましたとさ。[l][r]
[jump target="*grandend"]

*tanumi_normal_end
[iscript]
f.tanumi_love += 1;
[endscript]
[cm]
[bg storage="tanutree_spring.jpg" time="1000"]
[chara_show name="ponta"]
【ポンタ】[r]
たぬ美、君は規格外なイケてる友達！[l][r][cm]
[chara_show name="tanumi"]
【たぬ美】[r]
そうね、最高の友達！[l][r][cm]
[chara_show name="ponta"]
【ポンタ】[r]
肉おにぎりを食べ、桜の下で遊び。[l][r][cm]
[chara_show name="tanumi"]
【たぬ美】[r]
ずっと友達だよ！[l][r][cm]
たぬ美とずっ友エンド★
[chara_hide name="tanumi"]
[chara_hide name="ponta"]
[jump target="*grandend"]

*tanumi_bad_end
[cm]
[bg storage="tanutree_spring.jpg" time="1000"]
[chara_show name="ponta"]
【ポンタ】[r]
君の大きな愛は認めるけど…たぬきのジンクス、わからないよ…[l][r][cm]
[chara_show name="tanumi"]
【たぬ美】[r]
君には私の大きさがわからない、、、さようなら、、、[l][r][cm]
たぬ美が桜の下で去る。[l][r][cm]
[chara_hide name="tanumi"]
[chara_show name="ponta"]
【ポンタ】[r]
仕方ない…大きな愛、僕にはスケールでかすぎる。[l][r][cm]
たぬ美は思い出になった★
[chara_hide name="ponta"]
[jump target="*grandend"]

*grandend
[iscript]
  // 好感度初期化
  f.tanuyo_love = 0;
  f.tanuko_love = 0;
  f.tanumi_love = 0;
[endscript]
[chara_hide name="ponta"]
[chara_hide name="tanumi"]
[chara_hide name="tanuyo"]
[chara_hide name="tanuko"]
[l][cm]
[link target=*title]〇タイトルへ戻る〇[endlink][r]
[s]
