/// 所有需要翻译的字符串 key。
///
/// 使用方式：`Translations.of(context).homeTitle` 或直接用 `_('homeTitle')`。
class Translations {
  Translations(this.locale);

  final AppLocale locale;

  // =======================================================================
  // 启动页
  // =======================================================================
  String get appName => _t('appName');

  // =======================================================================
  // 底部导航
  // =======================================================================
  String get tabHome => _t('tabHome');
  String get tabAlbums => _t('tabAlbums');

  // =======================================================================
  // 首页搜索栏
  // =======================================================================
  String get searchHint => _t('searchHint');

  // =======================================================================
  // 筛选弹层
  // =======================================================================
  String get filterTitle => _t('filterTitle');
  String get filterAll => _t('filterAll');
  String get filterUncategorized => _t('filterUncategorized');
  String get filterCategorized => _t('filterCategorized');

  // =======================================================================
  // 首页空态 + 上传按钮
  // =======================================================================
  String get emptyFeedHint => _t('emptyFeedHint');
  String get uploadImage => _t('uploadImage');

  // =======================================================================
  // 存储失败条
  // =======================================================================
  String get loading => _t('loading');
  String get retry => _t('retry');
  String get saveFailedCannotRead => _t('saveFailedCannotRead');
  String savedNWorks(int n) => _t('savedNWorks').replaceAll('{n}', '$n');
  String get saveFailed => _t('saveFailed');

  // =======================================================================
  // 相册列表页
  // =======================================================================
  String get albumsTitle => _t('albumsTitle');
  String get albumsEmpty => _t('albumsEmpty');
  String get albumsEmptyHint => _t('albumsEmptyHint');
  String albumCount(int n) => _t('albumCount').replaceAll('{n}', '$n');
  String get createAlbumDialogTitle => _t('createAlbumDialogTitle');
  String get createAlbumHint => _t('createAlbumHint');
  String get untitledAlbum => _t('untitledAlbum');
  String get cancel => _t('cancel');
  String get create => _t('create');

  // =======================================================================
  // 相册详情页
  // =======================================================================
  String get edit => _t('edit');
  String get done => _t('done');
  String get editAlbumName => _t('editAlbumName');
  String get editAlbumNameHint => _t('editAlbumNameHint');
  String get save => _t('save');
  String get albumEmpty => _t('albumEmpty');
  String get albumEmptyHint => _t('albumEmptyHint');
  String get addImage => _t('addImage');
  String get noMoreImagesToAdd => _t('noMoreImagesToAdd');
  String get deleteAlbum => _t('deleteAlbum');
  String get setAsCover => _t('setAsCover');
  String get removeFromAlbum => _t('removeFromAlbum');
  String get cover => _t('cover');
  String get selectWorksToAdd => _t('selectWorksToAdd');
  String get selectSome => _t('selectSome');
  String addN(int n) => _t('addN').replaceAll('{n}', '$n');
  String get noWorksSelected => _t('noWorksSelected');
  String addedNWorks(int n) => _t('addedNWorks').replaceAll('{n}', '$n');
  String get deleteAlbumConfirmTitle => _t('deleteAlbumConfirmTitle');
  String get deleteAlbumConfirmDesc => _t('deleteAlbumConfirmDesc');

  // =======================================================================
  // 作品详情页
  // =======================================================================
  String get workDetail => _t('workDetail');
  String get titleField => _t('titleField');
  String get descField => _t('descField');
  String get descHint => _t('descHint');
  String get views => _t('views');
  String get downloading => _t('downloading');
  String get downloadImage => _t('downloadImage');
  String get deleteWork => _t('deleteWork');
  String get imageFileMissing => _t('imageFileMissing');
  String get noAlbumPermission => _t('noAlbumPermission');
  String savedToAlbum(String name) =>
      _t('savedToAlbum').replaceAll('{name}', name);
  String get confirmDeleteTitle => _t('confirmDeleteTitle');
  String get confirmDeleteDesc => _t('confirmDeleteDesc');
  String get delete => _t('delete');
  String deletedWork(String name) =>
      _t('deletedWork').replaceAll('{name}', name);
  String get undo => _t('undo');

  // =======================================================================
  // 设置抽屉
  // =======================================================================
  String get settings => _t('settings');
  String get language => _t('language');
  String get langChinese => _t('langChinese');
  String get langEnglish => _t('langEnglish');
  String get langJapanese => _t('langJapanese');
  String get langThai => _t('langThai');

  // =======================================================================
  // 内部逻辑
  // =======================================================================
  String _t(String key) => _allLocales[locale]![key] ?? _allLocales[AppLocale.zh]![key]!;

  static const Map<AppLocale, Map<String, String>> _allLocales = <AppLocale, Map<String, String>>{
    // -------------------- 中文 --------------------
    AppLocale.zh: <String, String>{
      'appName': '绘画作品集',
      'tabHome': '首页',
      'tabAlbums': '相册',
      'searchHint': '搜索作品标题',
      'filterTitle': '筛选作品',
      'filterAll': '全部作品',
      'filterUncategorized': '只看未分类',
      'filterCategorized': '只看已分类',
      'emptyFeedHint': '按 + 号开始展示自己的作品吧！',
      'uploadImage': '上传图片',
      'loading': '加载中',
      'retry': '重试',
      'saveFailedCannotRead': '保存失败：图片无法读取',
      'savedNWorks': '已保存 {n} 幅作品到本机',
      'saveFailed': '保存失败',
      'albumsTitle': '相册',
      'albumsEmpty': '还没有任何相册',
      'albumsEmptyHint': '点右上角 + 创建一个属于你的第一个相册吧',
      'albumCount': '{n} 项',
      'createAlbumDialogTitle': '创建新相册',
      'createAlbumHint': '给相册起个名字…',
      'untitledAlbum': '未命名相册',
      'cancel': '取消',
      'create': '创建',
      'edit': '编辑',
      'done': '完成',
      'editAlbumName': '编辑相册名',
      'editAlbumNameHint': '相册名字',
      'save': '保存',
      'albumEmpty': '相册里还没有图片',
      'albumEmptyHint': '点下方「添加图片」把已上传的作品分类进来吧',
      'addImage': '添加图片',
      'noMoreImagesToAdd': '已无图片可添加',
      'deleteAlbum': '删除相册',
      'setAsCover': '设为相册封面',
      'removeFromAlbum': '从相册移除',
      'cover': '封面',
      'selectWorksToAdd': '选择要添加的作品',
      'selectSome': '选一些',
      'addN': '添加 {n}',
      'noWorksSelected': '未选择任何作品',
      'addedNWorks': '已添加 {n} 幅作品',
      'deleteAlbumConfirmTitle': '删除相册？',
      'deleteAlbumConfirmDesc': '只会删除相册本身，里面的作品不会被移除。',
      'workDetail': '作品详情',
      'titleField': '标题',
      'descField': '作品描述',
      'descHint': '写下这幅作品的创作想法…',
      'views': '浏览量',
      'downloading': '保存中…',
      'downloadImage': '下载图片',
      'deleteWork': '删除作品',
      'imageFileMissing': '图片文件不存在',
      'noAlbumPermission': '未获得相册权限',
      'savedToAlbum': '已保存「{name}」到相册',
      'confirmDeleteTitle': '确认删除？',
      'confirmDeleteDesc': '删除后可以撤销操作，确定要移除这幅作品吗？',
      'delete': '删除',
      'deletedWork': '已删除「{name}」',
      'undo': '撤销',
      'settings': '设置',
      'language': '语言切换',
      'langChinese': '中文',
      'langEnglish': '英语',
      'langJapanese': '日语',
      'langThai': '泰语',
    },

    // -------------------- English --------------------
    AppLocale.en: <String, String>{
      'appName': 'Painting Gallery',
      'tabHome': 'Home',
      'tabAlbums': 'Albums',
      'searchHint': 'Search artwork title',
      'filterTitle': 'Filter works',
      'filterAll': 'All works',
      'filterUncategorized': 'Uncategorized only',
      'filterCategorized': 'Categorized only',
      'emptyFeedHint': 'Tap + to start showing your own artworks!',
      'uploadImage': 'Upload Image',
      'loading': 'Loading',
      'retry': 'Retry',
      'saveFailedCannotRead': 'Save failed: cannot read image',
      'savedNWorks': 'Saved {n} artworks locally',
      'saveFailed': 'Save failed',
      'albumsTitle': 'Albums',
      'albumsEmpty': 'No albums yet',
      'albumsEmptyHint': 'Tap + on the top right to create your first album',
      'albumCount': '{n} items',
      'createAlbumDialogTitle': 'Create new album',
      'createAlbumHint': 'Name your album…',
      'untitledAlbum': 'Untitled album',
      'cancel': 'Cancel',
      'create': 'Create',
      'edit': 'Edit',
      'done': 'Done',
      'editAlbumName': 'Edit album name',
      'editAlbumNameHint': 'Album name',
      'save': 'Save',
      'albumEmpty': 'No images in this album yet',
      'albumEmptyHint': 'Tap "Add Image" below to categorize your uploaded works',
      'addImage': 'Add Image',
      'noMoreImagesToAdd': 'No more images to add',
      'deleteAlbum': 'Delete Album',
      'setAsCover': 'Set as album cover',
      'removeFromAlbum': 'Remove from album',
      'cover': 'Cover',
      'selectWorksToAdd': 'Select works to add',
      'selectSome': 'Select',
      'addN': 'Add {n}',
      'noWorksSelected': 'No works selected',
      'addedNWorks': 'Added {n} works',
      'deleteAlbumConfirmTitle': 'Delete album?',
      'deleteAlbumConfirmDesc': 'Only the album itself will be deleted, the works inside will remain.',
      'workDetail': 'Work Detail',
      'titleField': 'Title',
      'descField': 'Description',
      'descHint': 'Write your thoughts about this artwork…',
      'views': 'Views',
      'downloading': 'Saving…',
      'downloadImage': 'Download Image',
      'deleteWork': 'Delete Work',
      'imageFileMissing': 'Image file not found',
      'noAlbumPermission': 'Album permission not granted',
      'savedToAlbum': 'Saved "{name}" to album',
      'confirmDeleteTitle': 'Delete this work?',
      'confirmDeleteDesc': 'You can still undo after deletion. Are you sure you want to remove it?',
      'delete': 'Delete',
      'deletedWork': 'Deleted "{name}"',
      'undo': 'Undo',
      'settings': 'Settings',
      'language': 'Language',
      'langChinese': 'Chinese',
      'langEnglish': 'English',
      'langJapanese': 'Japanese',
      'langThai': 'Thai',
    },

    // -------------------- 日本語 --------------------
    AppLocale.ja: <String, String>{
      'appName': '絵画ギャラリー',
      'tabHome': 'ホーム',
      'tabAlbums': 'アルバム',
      'searchHint': '作品タイトルを検索',
      'filterTitle': '作品をフィルター',
      'filterAll': 'すべての作品',
      'filterUncategorized': '未分類のみ',
      'filterCategorized': '分類済みのみ',
      'emptyFeedHint': '+ ボタンで自分の作品を紹介しよう！',
      'uploadImage': '画像をアップロード',
      'loading': '読み込み中',
      'retry': '再試行',
      'saveFailedCannotRead': '保存に失敗しました：画像が読み取れません',
      'savedNWorks': '{n} 点の作品を保存しました',
      'saveFailed': '保存に失敗しました',
      'albumsTitle': 'アルバム',
      'albumsEmpty': 'アルバムがまだありません',
      'albumsEmptyHint': '右上の + を押して最初のアルバムを作りましょう',
      'albumCount': '{n} 点',
      'createAlbumDialogTitle': '新しいアルバムを作成',
      'createAlbumHint': 'アルバムに名前をつけてください…',
      'untitledAlbum': '無題のアルバム',
      'cancel': 'キャンセル',
      'create': '作成',
      'edit': '編集',
      'done': '完了',
      'editAlbumName': 'アルバム名を編集',
      'editAlbumNameHint': 'アルバム名',
      'save': '保存',
      'albumEmpty': 'このアルバムにはまだ画像がありません',
      'albumEmptyHint': '下の「画像を追加」を押してアップロードした作品を分類しましょう',
      'addImage': '画像を追加',
      'noMoreImagesToAdd': '追加できる画像がありません',
      'deleteAlbum': 'アルバムを削除',
      'setAsCover': 'カバーに設定',
      'removeFromAlbum': 'アルバムから削除',
      'cover': 'カバー',
      'selectWorksToAdd': '追加する作品を選択',
      'selectSome': '選択',
      'addN': '{n} を追加',
      'noWorksSelected': '作品が選択されていません',
      'addedNWorks': '{n} 点の作品を追加しました',
      'deleteAlbumConfirmTitle': 'アルバムを削除しますか？',
      'deleteAlbumConfirmDesc': 'アルバム自体だけ削除され、中の作品は残ります。',
      'workDetail': '作品詳細',
      'titleField': 'タイトル',
      'descField': '作品の説明',
      'descHint': 'この作品に込めた想いを書こう…',
      'views': '閲覧数',
      'downloading': '保存中…',
      'downloadImage': '画像をダウンロード',
      'deleteWork': '作品を削除',
      'imageFileMissing': '画像ファイルが見つかりません',
      'noAlbumPermission': 'アルバムの権限がありません',
      'savedToAlbum': '「{name}」をアルバムに保存しました',
      'confirmDeleteTitle': '本当に削除しますか？',
      'confirmDeleteDesc': '削除後でも元に戻せます。本当にこの作品を削除しますか？',
      'delete': '削除',
      'deletedWork': '「{name}」を削除しました',
      'undo': '元に戻す',
      'settings': '設定',
      'language': '言語切り替え',
      'langChinese': '中国語',
      'langEnglish': '英語',
      'langJapanese': '日本語',
      'langThai': 'タイ語',
    },

    // -------------------- ไทย --------------------
    AppLocale.th: <String, String>{
      'appName': 'แกลเลอรีภาพวาด',
      'tabHome': 'หน้าแรก',
      'tabAlbums': 'อัลบั้ม',
      'searchHint': 'ค้นหาชื่อผลงาน',
      'filterTitle': 'ตัวกรองผลงาน',
      'filterAll': 'ผลงานทั้งหมด',
      'filterUncategorized': 'เฉพาะที่ยังไม่จัดหมวดหมู่',
      'filterCategorized': 'เฉพาะที่จัดหมวดหมู่แล้ว',
      'emptyFeedHint': 'กด + เพื่อเริ่มแสดงผลงานของคุณ!',
      'uploadImage': 'อัปโหลดรูปภาพ',
      'loading': 'กำลังโหลด',
      'retry': 'ลองอีกครั้ง',
      'saveFailedCannotRead': 'บันทึกไม่สำเร็จ: ไม่สามารถอ่านรูปภาพได้',
      'savedNWorks': 'บันทึกผลงาน {n} ชิ้นแล้ว',
      'saveFailed': 'บันทึกไม่สำเร็จ',
      'albumsTitle': 'อัลบั้ม',
      'albumsEmpty': 'ยังไม่มีอัลบั้ม',
      'albumsEmptyHint': 'กด + ที่ด้านบนขวาเพื่อสร้างอัลบั้มแรกของคุณ',
      'albumCount': '{n} รายการ',
      'createAlbumDialogTitle': 'สร้างอัลบั้มใหม่',
      'createAlbumHint': 'ตั้งชื่ออัลบั้ม…',
      'untitledAlbum': 'อัลบั้มที่ไม่มีชื่อ',
      'cancel': 'ยกเลิก',
      'create': 'สร้าง',
      'edit': 'แก้ไข',
      'done': 'เสร็จสิ้น',
      'editAlbumName': 'แก้ไขชื่ออัลบั้ม',
      'editAlbumNameHint': 'ชื่ออัลบั้ม',
      'save': 'บันทึก',
      'albumEmpty': 'ยังไม่มีรูปภาพในอัลบั้มนี้',
      'albumEmptyHint': 'กด "เพิ่มรูปภาพ" ด้านล่างเพื่อจัดหมวดหมู่ผลงานที่อัปโหลดแล้ว',
      'addImage': 'เพิ่มรูปภาพ',
      'noMoreImagesToAdd': 'ไม่มีรูปภาพให้เพิ่มอีกแล้ว',
      'deleteAlbum': 'ลบอัลบั้ม',
      'setAsCover': 'ตั้งเป็นปกอัลบั้ม',
      'removeFromAlbum': 'ลบจากอัลบั้ม',
      'cover': 'ปก',
      'selectWorksToAdd': 'เลือกผลงานที่จะเพิ่ม',
      'selectSome': 'เลือก',
      'addN': 'เพิ่ม {n}',
      'noWorksSelected': 'ยังไม่ได้เลือกผลงาน',
      'addedNWorks': 'เพิ่มผลงาน {n} ชิ้นแล้ว',
      'deleteAlbumConfirmTitle': 'ลบอัลบั้มหรือไม่?',
      'deleteAlbumConfirmDesc': 'จะลบเฉพาะอัลบั้มเท่านั้น ผลงานข้างในจะไม่ถูกลบ',
      'workDetail': 'รายละเอียดผลงาน',
      'titleField': 'ชื่อเรื่อง',
      'descField': 'คำอธิบายผลงาน',
      'descHint': 'เขียนความคิดของคุณเกี่ยวกับผลงานนี้…',
      'views': 'จำนวนการดู',
      'downloading': 'กำลังบันทึก…',
      'downloadImage': 'ดาวน์โหลดรูปภาพ',
      'deleteWork': 'ลบผลงาน',
      'imageFileMissing': 'ไม่พบไฟล์รูปภาพ',
      'noAlbumPermission': 'ไม่ได้รับอนุญาตให้เข้าถึงอัลบั้ม',
      'savedToAlbum': 'บันทึก "{name}" ลงอัลบั้มแล้ว',
      'confirmDeleteTitle': 'ยืนยันการลบ?',
      'confirmDeleteDesc': 'สามารถกู้คืนได้หลังลบ คุณแน่ใจหรือไม่ที่จะลบผลงานนี้?',
      'delete': 'ลบ',
      'deletedWork': 'ลบ "{name}" แล้ว',
      'undo': 'เลิกทำ',
      'settings': 'การตั้งค่า',
      'language': 'เปลี่ยนภาษา',
      'langChinese': 'จีน',
      'langEnglish': 'อังกฤษ',
      'langJapanese': 'ญี่ปุ่น',
      'langThai': 'ไทย',
    },
  };
}

/// 应用支持的 Locale。
enum AppLocale { zh, en, ja, th }

extension AppLocaleX on AppLocale {
  String get code {
    switch (this) {
      case AppLocale.zh:
        return 'zh';
      case AppLocale.en:
        return 'en';
      case AppLocale.ja:
        return 'ja';
      case AppLocale.th:
        return 'th';
    }
  }
}
