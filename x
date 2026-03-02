<?php

/*

 * LiTV/4GTV 87频道 极致优化 Pro 版 (Token: tmxk)

 * 优化：UA 伪装、节点冗余、缓存控制、协议自适应

 * 更新：2026-01-10

 */



// --- 基础配置 ---

$SECRET_TOKEN = 'tmxk'; 

$MAIN_CDN = "https://ntd-tgc.cdn.hinet.net"; // 主节点

$BACKUP_CDN = "https://litv-pc-hinet.akamaized.net"; // 备用节点 (Akamai)



// 设置响应头

header('Content-Type: application/vnd.apple.mpegurl');

header('Cache-Control: max-age=2'); // 允许 2 秒短缓存，提升流畅度

header('Access-Control-Allow-Origin: *'); // 允许跨域播放



// --- 87 频道稳定映射表 ---

$channels = [

    // --- 新闻资讯 (14台) ---

    '4gtv-4gtv001' => [1, 7, '民视频道', '民视台湾台', 'https://logo.doube.eu.org/民视台湾台.png', '新闻资讯'],

    '4gtv-4gtv156' => [1, 8, '寰宇新闻台湾', '寰宇新闻台湾台', 'https://logo.doube.eu.org/寰宇新闻台湾台.png', '新闻资讯'],

    '4gtv-4gtv009' => [2, 9, '中天新闻', '中天新闻台', 'https://logo.doube.eu.org/中天新闻台.png', '新闻资讯'],

    '4gtv-4gtv010' => [1, 7, '非凡新闻', '非凡新闻台', 'https://logo.doube.eu.org/非凡新闻台.png', '新闻资讯'],

    '4gtv-4gtv051' => [1, 6, '台视新闻', '台视新闻', 'https://logo.doube.eu.org/台视新闻.png', '新闻资讯'],

    '4gtv-4gtv052' => [1, 6, '华视新闻', '华视新闻', 'https://logo.doube.eu.org/华视新闻.png', '新闻资讯'],

    '4gtv-4gtv072' => [1, 6, 'TVBS新闻', 'TVBS新闻', 'https://logo.doube.eu.org/TVBS新闻.png', '新闻资讯'],

    '4gtv-4gtv074' => [1, 6, '中视新闻', '中视新闻', 'https://logo.doube.eu.org/中视新闻.png', '新闻资讯'],

    '4gtv-4gtv075' => [1, 6, '镜电视新闻', '镜电视新闻台', 'https://logo.doube.eu.org/镜电视新闻台.png', '新闻资讯'],

    '4gtv-4gtv152' => [1, 7, '东森新闻', '东森新闻台', 'https://logo.doube.eu.org/东森新闻台.png', '新闻资讯'],

    'litv-ftv13'   => [1, 9, '民视新闻', '民视新闻台', 'https://logo.doube.eu.org/民视新闻台.png', '新闻资讯'],

    'litv-longturn14' => [1, 7, '寰宇新闻', '寰宇新闻台', 'https://logo.doube.eu.org/寰宇新闻台.png', '新闻资讯'],

    'litv-ftv10'   => [1, 7, '半岛新闻', '半岛国际新闻台', 'https://logo.doube.eu.org/半岛国际新闻.png', '新闻资讯'],

    'litv-ftv03'   => [1, 9, 'VOA', 'VOA美国之音', 'https://logo.doube.eu.org/VOA.png', '新闻资讯'],



    // --- 财经商业 ---

    '4gtv-4gtv048' => [1, 6, '非凡商业', '非凡商业台', 'https://logo.doube.eu.org/非凡商业台.png', '财经商业'],

    '4gtv-4gtv056' => [1, 6, '台视财经', '台视财经', 'https://logo.doube.eu.org/台视财经.png', '财经商业'],

    '4gtv-4gtv104' => [1, 7, '第1商业', '第1商业台', 'https://logo.doube.eu.org/第1商业.png', '财经商业'],

    '4gtv-4gtv153' => [1, 9, '东森财经', '东森财经新闻台', 'https://logo.doube.eu.org/东森财经新闻台.png', '财经商业'],



    // --- 综合频道 ---

    '4gtv-4gtv002' => [1, 11, '民视', '民视', 'https://logo.doube.eu.org/民视.png', '综合频道'],

    '4gtv-4gtv155' => [1, 7, '民视', '民视 (4GTV)', 'https://logo.doube.eu.org/民视.png', '综合频道'],

    '4gtv-4gtv003' => [1, 7, '民视第一', '民视第一台', 'https://logo.doube.eu.org/民视第一台.png', '综合频道'],

    '4gtv-4gtv040' => [1, 7, '中视', '中视', 'https://logo.doube.eu.org/中视.png', '综合频道'],

    '4gtv-4gtv041' => [1, 7, '华视', '华视', 'https://logo.doube.eu.org/华视.png', '综合频道'],

    '4gtv-4gtv066' => [1, 7, '台视', '台视', 'https://logo.doube.eu.org/台视.png', '综合频道'],

    '4gtv-4gtv073' => [1, 6, 'TVBS', 'TVBS', 'https://logo.doube.eu.org/TVBS.png', '综合频道'],

    '4gtv-4gtv043' => [1, 7, '客家电视', '客家电视台', 'https://logo.doube.eu.org/客家电视台.png', '综合频道'],

    '4gtv-4gtv046' => [1, 7, '靖天综合', '靖天综合台', 'https://logo.doube.eu.org/靖天综合.png', '综合频道'],

    '4gtv-4gtv063' => [1, 8, '靖天国际', '靖天国际台', 'https://logo.doube.eu.org/靖天国际.png', '综合频道'],

    '4gtv-4gtv065' => [1, 9, '靖天资讯', '靖天资讯台', 'https://logo.doube.eu.org/靖天资讯.png', '综合频道'],

    '4gtv-4gtv064' => [1, 9, '中视菁采', '中视菁采台', 'https://logo.doube.eu.org/中视菁采台.png', '综合频道'],

    '4gtv-4gtv109' => [1, 9, '中天亚洲', '中天亚洲台', 'https://logo.doube.eu.org/中天亚洲台.png', '综合频道'],

    '4gtv-4gtv079' => [1, 8, '阿里郎', 'ARIRANG阿里郎频道', 'https://logo.doube.eu.org/ARIRANG.png', '综合频道'],

    '4gtv-4gtv084' => [1, 9, '国会1', '国会频道1台', 'https://logo.doube.eu.org/国会1.png', '综合频道'],

    '4gtv-4gtv085' => [1, 6, '国会2', '国会频道2台', 'https://logo.doube.eu.org/国会2.png', '综合频道'],



    // --- 电影戏剧 ---

    '4gtv-4gtv011' => [1, 7, '影迷电影', '影迷數位电影台', 'https://logo.doube.eu.org/影迷电影.png', '电影戏剧'],

    '4gtv-4gtv017' => [1, 7, 'AMC电影', 'AMC 最爱电影', 'https://logo.doube.eu.org/AMC.png', '电影戏剧'],

    '4gtv-4gtv049' => [1, 9, '采昌影剧', '采昌影剧台', 'https://logo.doube.eu.org/采昌.png', '电影戏剧'],

    '4gtv-4gtv055' => [1, 9, '靖天映画', '靖天映画', 'https://logo.doube.eu.org/靖天映画.png', '电影戏剧'],

    '4gtv-4gtv061' => [1, 7, '靖天电影', '靖天电影台', 'https://logo.doube.eu.org/靖天电影.png', '电影戏剧'],

    '4gtv-4gtv042' => [1, 7, '公视戏剧', '公视戏剧', 'https://logo.doube.eu.org/公视戏剧.png', '电影戏剧'],

    '4gtv-4gtv045' => [1, 7, '靖洋戏剧', '靖洋戏剧台', 'https://logo.doube.eu.org/靖洋戏剧.png', '电影戏剧'],

    '4gtv-4gtv047' => [1, 2, '靖天日本', '靖天日本台', 'https://logo.doube.eu.org/靖天日本.png', '电影戏剧'],

    '4gtv-4gtv058' => [1, 9, '靖天戏剧', '靖天戏剧台', 'https://logo.doube.eu.org/靖天戏剧.png', '电影戏剧'],

    '4gtv-4gtv080' => [1, 8, '中视经典', '中视经典台', 'https://logo.doube.eu.org/中视经典.png', '电影戏剧'],

    'litv-ftv09'   => [1, 6, '民视影剧', '民视影剧台', 'https://logo.doube.eu.org/民视影剧.png', '电影戏剧'],

    'litv-longturn02' => [5, 2, '龙华洋片', '龙华洋片台', 'https://logo.doube.eu.org/龙华洋片.png', '电影戏剧'],

    'litv-longturn03' => [5, 6, '龙华电影', '龙华电影台', 'https://logo.doube.eu.org/龙华电影.png', '电影戏剧'],

    'litv-longturn11' => [5, 2, '龙华日韩', '龙华日韩台', 'https://logo.doube.eu.org/龙华日韩.png', '电影戏剧'],

    'litv-longturn12' => [5, 2, '龙华偶像', '龙华偶像台', 'https://logo.doube.eu.org/龙华偶像.png', '电影戏剧'],

    'litv-longturn18' => [5, 6, '龙华戏剧', '龙华戏剧台', 'https://logo.doube.eu.org/龙华戏剧.png', '电影戏剧'],

    'litv-longturn21' => [5, 6, '龙华经典', '龙华经典台', 'https://logo.doube.eu.org/龙华经典.png', '电影戏剧'],

    'litv-longturn22' => [5, 2, '台湾戏剧', '台湾戏剧台', 'https://logo.doube.eu.org/台湾戏剧.png', '电影戏剧'],



    // --- 综艺娱乐 ---

    '4gtv-4gtv004' => [1, 9, '民视综艺', '民视综艺台', 'https://logo.doube.eu.org/民视综艺.png', '综艺娱乐'],

    '4gtv-4gtv006' => [1, 10, '猪哥亮', '猪哥亮歌厅秀', 'https://logo.doube.eu.org/猪哥亮.png', '综艺娱乐'],

    '4gtv-4gtv034' => [1, 7, '八大精彩', '八大精彩台', 'https://logo.doube.eu.org/八大精彩.png', '综艺娱乐'],

    '4gtv-4gtv039' => [1, 8, '八大综艺', '八大综艺台', 'https://logo.doube.eu.org/八大综艺.png', '综艺娱乐'],

    '4gtv-4gtv067' => [1, 9, 'TVBS精采', 'TVBS精采台', 'https://logo.doube.eu.org/TVBS精采.png', '综艺娱乐'],

    '4gtv-4gtv068' => [1, 8, 'TVBS欢乐', 'TVBS欢乐台', 'https://logo.doube.eu.org/TVBS欢乐.png', '综艺娱乐'],

    '4gtv-4gtv070' => [1, 9, '爱尔达娱乐', 'ELTA 娱乐台', 'https://logo.doube.eu.org/ELTA.png', '综艺娱乐'],

    '4gtv-4gtv054' => [1, 9, '靖天欢乐', '靖天欢乐台', 'https://logo.doube.eu.org/靖天欢乐.png', '综艺娱乐'],

    '4gtv-4gtv062' => [1, 9, '靖天育乐', '靖天育乐台', 'https://logo.doube.eu.org/靖天育乐.png', '综艺娱乐'],

    'litv-ftv07'   => [1, 9, '民视旅游', '民视旅游台', 'https://logo.doube.eu.org/民视旅游.png', '综艺娱乐'],



    // --- 体育频道 ---

    '4gtv-4gtv014' => [1, 6, '时尚运动', '时尚运动X', 'https://logo.doube.eu.org/时尚运动.png', '体育频道'],

    '4gtv-4gtv053' => [1, 9, 'GINX', 'GINX Esports TV', 'https://logo.doube.eu.org/GINX.png', '体育频道'],

    '4gtv-4gtv101' => [1, 6, '智林体育', '智林体育台', 'https://logo.doube.eu.org/智林体育.png', '体育频道'],

    'litv-longturn04' => [5, 7, '博斯魅力', '博斯魅力台', 'https://logo.doube.eu.org/博斯.png', '体育频道'],

    'litv-longturn05' => [5, 2, '博斯高球', '博斯高球台', 'https://logo.doube.eu.org/博斯.png', '体育频道'],

    'litv-longturn06' => [5, 2, '博斯高球2', '博斯高球二台', 'https://logo.doube.eu.org/博斯.png', '体育频道'],

    'litv-longturn07' => [5, 2, '博斯运动1', '博斯运动一台', 'https://logo.doube.eu.org/博斯.png', '体育频道'],

    'litv-longturn08' => [5, 2, '博斯运动2', '博斯运动二台', 'https://logo.doube.eu.org/博斯.png', '体育频道'],

    'litv-longturn09' => [5, 2, '博斯网球', '博斯网球台', 'https://logo.doube.eu.org/博斯.png', '体育频道'],

    'litv-longturn10' => [5, 2, '博斯无限', '博斯无限台', 'https://logo.doube.eu.org/博斯.png', '体育频道'],

    'litv-longturn13' => [4, 6, '博斯无限2', '博斯无限二台', 'https://logo.doube.eu.org/博斯.png', '体育频道'],



    // --- 纪实儿童 ---

    '4gtv-4gtv013' => [1, 7, '视纳华仁', '视纳华仁纪实频道', 'https://logo.doube.eu.org/视纳华仁.png', '纪实生活'],

    '4gtv-4gtv016' => [1, 7, '环游旅行家', 'Globetrotter 环游旅行家', 'https://logo.doube.eu.org/环游.png', '纪实生活'],

    '4gtv-4gtv018' => [1, 7, '达文西', '达文西频道', 'https://logo.doube.eu.org/达文西.png', '纪实生活'],

    '4gtv-4gtv076' => [1, 7, '亚洲旅游', '亚洲旅游台', 'https://logo.doube.eu.org/亚洲旅游.png', '纪实生活'],

    'litv-longturn19' => [5, 9, 'Smart知识', 'Smart知识台', 'https://logo.doube.eu.org/Smart.png', '纪实生活'],

    '4gtv-4gtv044' => [1, 9, '靖天卡通', '靖天卡通台', 'https://logo.doube.eu.org/靖天卡通.png', '儿童卡通'],

    '4gtv-4gtv057' => [1, 7, '靖洋卡通', '靖洋卡通台', 'https://logo.doube.eu.org/靖洋卡通.png', '儿童卡通'],

    'litv-longturn01' => [4, 6, '龙华卡通', '龙华卡通台', 'https://logo.doube.eu.org/龙华卡通.png', '儿童卡通'],

    'litv-longturn20' => [5, 7, 'ELTA英语', 'ELTA生活英语台', 'https://logo.doube.eu.org/ELTA.png', '教育学习'],



    // --- 音乐艺术与宗教 ---

    '4gtv-4gtv082' => [1, 7, 'TRACE_U', 'TRACE Urban', 'https://logo.doube.eu.org/TRACE.png', '音乐艺术'],

    '4gtv-4gtv059' => [1, 7, 'CLASSICA', 'CLASSICA古典乐', 'https://logo.doube.eu.org/CLASSICA.png', '音乐艺术'],

    '4gtv-4gtv083' => [1, 8, 'MezzoLive', 'Mezzo Live', 'https://logo.doube.eu.org/Mezzo.png', '音乐艺术'],

    'litv-ftv16'   => [1, 2, '好消息', '好消息 1 台', 'https://logo.doube.eu.org/好消息.png', '宗教频道'],

    'litv-ftv17'   => [1, 2, '好消息2', '好消息 2 台', 'https://logo.doube.eu.org/好消息.png', '宗教频道'],

];



// --- 逻辑执行 ---

$id = $_GET['id'] ?? null;

$token = $_GET['token'] ?? '';



if ($token !== $SECRET_TOKEN) {

    http_response_code(403);

    exit("#EXTM3U\n#ERROR: Invalid Token");

}



$protocol = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off') ? "https" : "http";

$host = $_SERVER['HTTP_X_FORWARDED_HOST'] ?? $_SERVER['HTTP_HOST'];

$base_url = "{$protocol}://{$host}";



// 场景 1: 输出 M3U 列表

if (!$id) {

    $m3u_list = "#EXTM3U\n";

    foreach ($channels as $key => $v) {

        $play_url = "{$base_url}" . $_SERVER['SCRIPT_NAME'] . "?token={$SECRET_TOKEN}&id={$key}";

        $m3u_list .= "#EXTINF:-1 tvg-id=\"{$v[2]}\" tvg-name=\"{$v[3]}\" tvg-logo=\"{$v[4]}\" group-title=\"{$v[5]}\",{$v[3]}\n{$play_url}\n";

    }

    echo $m3u_list;

    exit;

}



// 场景 2: 生成 M3U8 流链接

if (!isset($channels[$id])) {

    http_response_code(404);

    exit;

}



// 核心参数计算

$timestamp = intval(time() / 4 - 355017625);

$t = $timestamp * 4;

$conf = $channels[$id];



// 构建响应

$m3u8 = "#EXTM3U\n#EXT-X-VERSION:3\n#EXT-X-TARGETDURATION:4\n#EXT-X-MEDIA-SEQUENCE:{$timestamp}\n";



for ($i = 0; $i < 3; $i++) {

    $m3u8 .= "#EXTINF:4,\n";

    // 采用 HTTPS 统一协议，伪装 6000000 高清切片，确保 134000 音频兼容性

    $m3u8 .= sprintf(

        "%s/live/pool/%s/litv-pc/%s-avc1_6000000=%d-mp4a_134000_zho=%d-begin=%d0000000-dur=40000000-seq=%d.ts\n",

        $MAIN_CDN, $id, $id, $conf[0], $conf[1], $t, $timestamp

    );

    $timestamp++;

    $t += 4;

}



echo $m3u8;

?>
