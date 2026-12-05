-- =====================================================================
-- A) إعراب الأبيات المفقودة في «بالرأي والرأي الآخر» (3,5,6,8,10)
-- B) إعراب الأبيات المفقودة في «لغتي» (2,4,5)
-- C) تمارين إضافية لدرس «لغتي» (إملاء+خط+تعبير+ألعب وأتعلم)
-- D) تقويم الوحدة الأولى كدرس مستقل
-- =====================================================================
BEGIN;

-- ===== A: إعرابات «بالرأي والرأي الآخر» الناقصة =====
-- البيت 3
INSERT INTO irab_sentences (lesson_id, verse_id, sentence, source, note, order_index) VALUES
(14, (SELECT id FROM verses WHERE lesson_id=14 AND order_index=3),
 'ماذا لو نَحنُ تجادَلْنا؟ لا نَتَخاصَمْ لا نتشاجَرْ', 'شعر', 'إعراب البيت الثالث', 6);
INSERT INTO irab_words (irab_sentence_id, word, irab, order_index) VALUES
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=6), 'ماذا', 'اسم استفهام مبني على السكون في محل رفع مبتدأ.', 1),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=6), 'لو', 'حرف شرط غير جازم مبني على السكون لا محل له من الإعراب.', 2),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=6), 'نحنُ', 'ضمير منفصل مبني على الضم في محل رفع فاعل لفعل محذوف يفسره ما بعده.', 3),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=6), 'تجادلْنا', 'فعل ماضٍ مبني على السكون لاتصاله بـ«نا» الدالة على الفاعلين، و«نا» ضمير متصل مبني في محل رفع فاعل.', 4),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=6), 'لا', 'حرف نهي وجزم مبني على السكون لا محل له من الإعراب.', 5),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=6), 'نتخاصَمْ', 'فعل مضارع مجزوم بـ«لا» الناهية وعلامة جزمه السكون، والفاعل ضمير مستتر تقديره «نحن».', 6),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=6), 'نتشاجَرْ', 'فعل مضارع مجزوم بـ«لا» الناهية المحذوفة (لدلالة ما قبلها عليها) وعلامة جزمه السكون، والفاعل ضمير مستتر تقديره «نحن».', 7);

-- البيت 5
INSERT INTO irab_sentences (lesson_id, verse_id, sentence, source, note, order_index) VALUES
(14, (SELECT id FROM verses WHERE lesson_id=14 AND order_index=5),
 'نتشاركُ في رسمِ الفكرةِ كي نَحْظى بالمَعْنى الأجْمَلْ', 'شعر', 'إعراب البيت الخامس', 7);
INSERT INTO irab_words (irab_sentence_id, word, irab, order_index) VALUES
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=7), 'نتشاركُ', 'فعل مضارع مرفوع وعلامة رفعه الضمة الظاهرة على آخره، والفاعل ضمير مستتر تقديره «نحن».', 1),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=7), 'في', 'حرف جر مبني على السكون لا محل له من الإعراب.', 2),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=7), 'رسمِ', 'اسم مجرور بـ«في» وعلامة جره الكسرة الظاهرة على آخره، وهو مضاف.', 3),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=7), 'الفكرةِ', 'مضاف إليه مجرور وعلامة جره الكسرة الظاهرة على آخره.', 4),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=7), 'كي', 'حرف مصدري ونصب مبني على السكون لا محل له من الإعراب.', 5),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=7), 'نحظى', 'فعل مضارع منصوب بـ«كي» وعلامة نصبه الفتحة المقدرة على الألف المقصورة منع من ظهورها التعذر، والفاعل ضمير مستتر تقديره «نحن».', 6),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=7), 'بالمعنى', 'الباء حرف جر مبني على الكسر. المعنى: اسم مجرور بالباء وعلامة جره الكسرة المقدرة على الألف المقصورة منع من ظهورها التعذر.', 7),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=7), 'الأجملْ', 'نعت مجرور وعلامة جره الكسرة الظاهرة على آخره (سُكِّن للضرورة الشعرية).', 8);

-- البيت 6
INSERT INTO irab_sentences (lesson_id, verse_id, sentence, source, note, order_index) VALUES
(14, (SELECT id FROM verses WHERE lesson_id=14 AND order_index=6),
 'فإذا لمْ تُولِدْها البَذْرَةُ تلكَ الوَرْدَةُ هلْ تتشَكَّلْ؟', 'شعر', 'إعراب البيت السادس', 8);
INSERT INTO irab_words (irab_sentence_id, word, irab, order_index) VALUES
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=8), 'فإذا', 'الفاء استئنافية. إذا: أداة شرط غير جازمة مبنية على السكون.', 1),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=8), 'لم', 'حرف نفي وجزم مبني على السكون لا محل له من الإعراب.', 2),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=8), 'تُولِدْها', 'فعل مضارع مجزوم بـ«لم» وعلامة جزمه السكون، و«ها» ضمير متصل مبني في محل نصب مفعول به.', 3),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=8), 'البذرةُ', 'فاعل مرفوع وعلامة رفعه الضمة الظاهرة على آخره.', 4),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=8), 'تلكَ', 'اسم إشارة مبني على الفتح في محل رفع مبتدأ.', 5),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=8), 'الوردةُ', 'بدل من «تلك» مرفوع وعلامة رفعه الضمة الظاهرة على آخره.', 6),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=8), 'هل', 'حرف استفهام مبني على السكون لا محل له من الإعراب.', 7),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=8), 'تتشكّلْ', 'فعل مضارع مرفوع وعلامة رفعه الضمة الظاهرة (سُكِّن للضرورة الشعرية)، والفاعل ضمير مستتر تقديره «هي». والجملة الفعلية في محل رفع خبر المبتدأ «تلك».', 8);

-- البيت 8
INSERT INTO irab_sentences (lesson_id, verse_id, sentence, source, note, order_index) VALUES
(14, (SELECT id FROM verses WHERE lesson_id=14 AND order_index=8),
 'أبقى مسجوناً في الحاضرِ إنْ لمْ أرْكُضْ للمُستَقْبَلْ', 'شعر', 'إعراب البيت الثامن', 9);
INSERT INTO irab_words (irab_sentence_id, word, irab, order_index) VALUES
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=9), 'أبقى', 'فعل مضارع مرفوع وعلامة رفعه الضمة المقدرة على الألف المقصورة منع من ظهورها التعذر، والفاعل ضمير مستتر تقديره «أنا».', 1),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=9), 'مسجوناً', 'حال منصوب وعلامة نصبه الفتحة الظاهرة على آخره.', 2),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=9), 'في', 'حرف جر مبني على السكون لا محل له من الإعراب.', 3),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=9), 'الحاضرِ', 'اسم مجرور بـ«في» وعلامة جره الكسرة الظاهرة على آخره.', 4),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=9), 'إنْ', 'حرف شرط جازم مبني على السكون لا محل له من الإعراب.', 5),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=9), 'لم', 'حرف نفي وجزم مبني على السكون لا محل له من الإعراب.', 6),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=9), 'أركُضْ', 'فعل مضارع مجزوم بـ«لم» وعلامة جزمه السكون، والفاعل ضمير مستتر تقديره «أنا».', 7),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=9), 'للمستقبلْ', 'اللام حرف جر مبني على الكسر. المستقبلْ: اسم مجرور باللام وعلامة جره الكسرة الظاهرة على آخره (سُكِّن للضرورة الشعرية).', 8);

-- البيت 10
INSERT INTO irab_sentences (lesson_id, verse_id, sentence, source, note, order_index) VALUES
(14, (SELECT id FROM verses WHERE lesson_id=14 AND order_index=10),
 'ضحكتْ كلّا وأجابَتْها: الحكمةُ لا تنضجُ إلّا بالرَّأيِ والرَّأيِ الآخَرْ', 'شعر', 'إعراب البيت العاشر', 10);
INSERT INTO irab_words (irab_sentence_id, word, irab, order_index) VALUES
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=10), 'ضحكتْ', 'فعل ماضٍ مبني على الفتحة الظاهرة على آخره، والتاء تاء التأنيث الساكنة حرف مبني لا محل له من الإعراب.', 1),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=10), 'كلّا', 'فاعل مرفوع وعلامة رفعه الضمة المقدرة على الألف المقصورة منع من ظهورها التعذر (اسم عَلَم رمزي).', 2),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=10), 'وأجابتْها', 'الواو حرف عطف. أجابتْ: فعل ماضٍ مبني على الفتحة الظاهرة على آخره، والتاء تاء التأنيث الساكنة، والفاعل ضمير مستتر تقديره «هي». «ها»: ضمير متصل مبني في محل نصب مفعول به.', 3),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=10), 'الحكمةُ', 'مبتدأ مرفوع وعلامة رفعه الضمة الظاهرة على آخره.', 4),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=10), 'لا تنضجُ', 'لا: حرف نفي. تنضجُ: فعل مضارع مرفوع وعلامة رفعه الضمة الظاهرة على آخره، والفاعل ضمير مستتر تقديره «هي». والجملة الفعلية في محل رفع خبر المبتدأ.', 5),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=10), 'إلّا', 'أداة حصر (استثناء) حرف مبني لا محل له من الإعراب.', 6),
((SELECT id FROM irab_sentences WHERE lesson_id=14 AND order_index=10), 'بالرأيِ والرأيِ الآخرْ', 'الباء حرف جر. الرأيِ: اسم مجرور بالباء وعلامة جره الكسرة الظاهرة. والرأيِ: معطوف مجرور. الآخرْ: نعت مجرور (سُكِّن للضرورة الشعرية).', 7);

-- ===== B: إعرابات «لغتي» الناقصة (أبيات 2، 4، 5) =====
-- البيت 2
INSERT INTO irab_sentences (lesson_id, verse_id, sentence, source, note, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'),
 (SELECT id FROM verses WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=2),
 'لغةٌ إذا وقعَتْ على أسماعِنا كانتْ لنا بَرْداً على الأكبادِ', 'شعر', 'إعراب البيت الثاني كاملاً', 4);
INSERT INTO irab_words (irab_sentence_id, word, irab, order_index) VALUES
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=4), 'لغةٌ', 'خبر لمبتدأ محذوف تقديره «هي» مرفوع وعلامة رفعه الضمة الظاهرة على آخره (تنوين ضم).', 1),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=4), 'إذا', 'أداة شرط غير جازمة مبنية على السكون في محل نصب ظرف زمان.', 2),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=4), 'وقعَتْ', 'فعل ماضٍ مبني على الفتحة الظاهرة على آخره، والتاء تاء التأنيث الساكنة حرف لا محل له من الإعراب، والفاعل ضمير مستتر تقديره «هي».', 3),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=4), 'على أسماعِنا', 'على: حرف جر. أسماعِنا: اسم مجرور بـ«على» وعلامة جره الكسرة الظاهرة على آخره، وهو مضاف، و«نا» ضمير متصل مبني في محل جر مضاف إليه.', 4),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=4), 'كانتْ', 'فعل ماضٍ ناقص مبني على الفتحة الظاهرة على آخره، والتاء تاء التأنيث الساكنة، واسمها ضمير مستتر تقديره «هي».', 5),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=4), 'لنا', 'اللام حرف جر. «نا»: ضمير متصل مبني في محل جر بحرف الجر. وشبه الجملة متعلق بمحذوف حال.', 6),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=4), 'بَرْداً', 'خبر «كان» منصوب وعلامة نصبه الفتحة الظاهرة على آخره.', 7),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=4), 'على الأكبادِ', 'على: حرف جر. الأكبادِ: اسم مجرور بـ«على» وعلامة جره الكسرة الظاهرة على آخره.', 8);

-- البيت 4
INSERT INTO irab_sentences (lesson_id, verse_id, sentence, source, note, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'),
 (SELECT id FROM verses WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=4),
 'وتقارُبُ الأرواحِ ليسَ يَضيرُهُ بينَ الديارِ تباعُدُ الأجسادِ', 'شعر', 'إعراب البيت الرابع كاملاً', 5);
INSERT INTO irab_words (irab_sentence_id, word, irab, order_index) VALUES
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=5), 'وتقاربُ', 'الواو استئنافية حرف مبني لا محل له من الإعراب. تقاربُ: مبتدأ مرفوع وعلامة رفعه الضمة الظاهرة على آخره، وهو مضاف.', 1),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=5), 'الأرواحِ', 'مضاف إليه مجرور وعلامة جره الكسرة الظاهرة على آخره.', 2),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=5), 'ليسَ', 'فعل ماضٍ ناقص مبني على الفتحة الظاهرة على آخره، واسمه ضمير مستتر تقديره «هو» يعود على التقارب.', 3),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=5), 'يضيرُهُ', 'فعل مضارع مرفوع وعلامة رفعه الضمة الظاهرة على آخره، و«الهاء» ضمير متصل مبني في محل نصب مفعول به. والجملة الفعلية في محل نصب خبر «ليس».', 4),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=5), 'بينَ', 'ظرف مكان منصوب وعلامة نصبه الفتحة الظاهرة على آخره، وهو مضاف.', 5),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=5), 'الديارِ', 'مضاف إليه مجرور وعلامة جره الكسرة الظاهرة على آخره.', 6),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=5), 'تباعدُ', 'فاعل «يضيره» مرفوع وعلامة رفعه الضمة الظاهرة على آخره، وهو مضاف.', 7),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=5), 'الأجسادِ', 'مضاف إليه مجرور وعلامة جره الكسرة الظاهرة على آخره.', 8);

-- البيت 5
INSERT INTO irab_sentences (lesson_id, verse_id, sentence, source, note, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'),
 (SELECT id FROM verses WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=5),
 'أفما رأيتَ الشمسَ وهيَ بعيدةٌ تُهدي الشُّعاعَ لأنجُدٍ ووِهادِ', 'شعر', 'إعراب البيت الخامس كاملاً', 6);
INSERT INTO irab_words (irab_sentence_id, word, irab, order_index) VALUES
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=6), 'أفما', 'الهمزة حرف استفهام مبني لا محل له من الإعراب. الفاء حرف عطف. ما: حرف نفي مبني لا محل له من الإعراب.', 1),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=6), 'رأيتَ', 'فعل ماضٍ مبني على السكون لاتصاله بتاء المخاطب، والتاء ضمير متصل مبني في محل رفع فاعل.', 2),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=6), 'الشمسَ', 'مفعول به منصوب وعلامة نصبه الفتحة الظاهرة على آخره.', 3),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=6), 'وهيَ', 'الواو واو الحال حرف مبني لا محل له من الإعراب. هي: ضمير منفصل مبني في محل رفع مبتدأ.', 4),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=6), 'بعيدةٌ', 'خبر مرفوع وعلامة رفعه الضمة الظاهرة على آخره. والجملة الاسمية في محل نصب حال.', 5),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=6), 'تُهدي', 'فعل مضارع مرفوع وعلامة رفعه الضمة المقدرة على الياء منع من ظهورها الثقل، والفاعل ضمير مستتر تقديره «هي».', 6),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=6), 'الشعاعَ', 'مفعول به منصوب وعلامة نصبه الفتحة الظاهرة على آخره.', 7),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=6), 'لأنجدٍ', 'اللام حرف جر. أنجدٍ: اسم مجرور باللام وعلامة جره الكسرة الظاهرة على آخره (تنوين كسر).', 8),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=6), 'ووهادِ', 'الواو حرف عطف. وهادِ: اسم معطوف مجرور وعلامة جره الكسرة الظاهرة على آخره.', 9);

-- ===== C: تمارين إضافية لدرس «لغتي» =====

-- تمرين 4: الإملاء — همزة الوصل (تكملة)
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'),
 'همزة الوصل: تمارين إضافية', 'إملاء',
 'ميّز بين همزة الوصل وهمزة القطع، وأكمل الجداول.', 4);
INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=4),
 'أميّز همزة الوصل من همزة القطع في الكلمات الآتية وأعلّل: اقرأْ — استفهام — أخذَ — استعجلَ — اشتراك.',
 'اقرأْ: همزة وصل (أمر الفعل الثلاثي «قرأ»). استفهام: همزة وصل (مصدر سداسي «استفهمَ»). أخذَ: همزة قطع (فعل ماضٍ ثلاثي مبدوء بهمزة). استعجلَ: همزة وصل (ماضٍ سداسي). اشتراك: همزة وصل (مصدر خماسي «اشتركَ»).', 1),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=4),
 'أكمل الجدول بالأفعال المناسبة: استقبال ← ............. / انكسار ← ............. / استعلام ← ............. / انتقال ← .............',
 'استقبال ← استقبلَ (6 أحرف، سداسي). انكسار ← انكسرَ (5 أحرف، خماسي). استعلام ← استعلمَ (6 أحرف، سداسي). انتقال ← انتقلَ (5 أحرف، خماسي).', 2),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=4),
 'أكتب فقرة من سطرين أبيّن فيها فوائد تعلم اللغة مستعملاً كلمات تحوي همزة وصل.',
 'اجتهدْ في استعمال لغتك العربية استعمالاً صحيحاً، واحرصْ على اكتساب مهاراتها، فاللغة ابنةُ التاريخ وامتدادُ الحضارة.', 3);

-- تمرين 5: التعبير الكتابي (التقديم والتأخير)
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'),
 'التعبير الكتابي: التقديم والتأخير', 'أعبّر كتابياً',
 'أعيد صياغة النص بعد تقديم وتأخير بعض الكلمات مع المحافظة على المعنى.', 5);
INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=5),
 'أعيد كتابة النص (الريادة السورية) بعد تقديم وتأخير بعض الكلمات أو الجمل الملوّنة.',
 'أرضُ سوريةَ العربيةِ كانتْ مُزدهرةً بالحضارة والفنون والإبداعاتِ البشريةِ، كما أثبتتْ مكتشفاتُ مواقعِ الآثارِ السورية، وقد عملَ أهلُ سوريةَ بالتعدين منذ استخدامِ الفأسِ الحجري، وتقدّمتْ صناعةُ الحُليّ والخزفِ بفضلِهِم.', 1),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=5),
 'أقرأ حوار النهر مع الطبيعة ثم أضيف جملتين من تعبيري.',
 'قال النهرُ: أنا أروي الحقولَ وأسقي الأشجارَ ولا أنتظرُ شكراً من أحد. وأضيف: «ومِنْ مائي تنبتُ الأزهارُ وتفوحُ أطيبُ الروائح في الربيع».', 2);

-- تمرين 6: ألعب وأتعلم — أحجية الجملة الفعلية
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'),
 'ألعب وأتعلم: أحجية الجملة الفعلية', 'لعبة لغوية',
 'أحلّ الأحجية لأعرف المقصود في كل بيت.', 6);
INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=6),
 'تعدّدَتْ أركانُها والفعلُ فيها مُستعمَل. تمامُها في اسمِها يُدريكَ مَنْ أدّى العملَ. وسبعةٌ حروفُهُ عليه مَنْ وقعَ العملُ. ثلاثةٌ أساسُها (فِعْلٌ) فهل حُلَّ وصلْ؟!',
 '1) الجملة الفعلية (أركانها متعددة والفعل أساسها). 2) الفاعل (تمامها في اسمها: فا-عل، يُدريك مَن أدّى العمل). 3) المفعول به (سبعة أحرف: م-ف-ع-و-ل ب-ه، عليه مَن وقع العمل). 4) فِعْل (ثلاثة أحرف، أساس الجملة الفعلية). الجواب الكامل: أركان الجملة الفعلية هي: الفعل والفاعل والمفعول به.', 1),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=6),
 'أبحث بمساعدة أسرتي عن أول أبجدية في التاريخ ومكانها وعدد أحرفها.',
 'أول أبجدية في التاريخ هي الأبجدية الأوغاريتية، اكتُشفت في مدينة أوغاريت (رأس شمرا) على الساحل السوري، وتتألف من 30 حرفاً، ويعود تاريخها إلى نحو 1400 قبل الميلاد.', 2);

-- ===== D: تقويم الوحدة الأولى (درس مستقل) =====
DO $$
BEGIN
  IF EXISTS (SELECT 1 FROM lessons WHERE slug = 'grade-5-s1-unit1-assessment') THEN
    RAISE EXCEPTION 'تقويم الوحدة موجود مسبقاً';
  END IF;
END $$;

INSERT INTO lessons (unit_id, semester_id, slug, title, subtitle, order_index, is_poem, lesson_type, intro, objectives, focus_grammar, focus_dictation, published)
VALUES (
  4, 1,
  'grade-5-s1-unit1-assessment',
  'تقويم الوحدة الأولى',
  'مراجعة شاملة لقواعد الجملة والمصادر وأركان الجملة الفعلية، وهمزتي القطع والوصل، ومهارات الفهم والتعبير.',
  4,
  false,
  'تقويم',
  'هذا التقويم يراجع جميع المهارات التي تعلّمها الطالب في الوحدة الأولى: الفهم القرائي، والقواعد (الجملة وأنواعها، المصادر، أركان الجملة الفعلية)، والإملاء (الهمزة الأولية، همزة القطع، همزة الوصل)، والتعبير الكتابي.',
  E'أن يراجع الطالب ما تعلّمه في الوحدة الأولى.\nأن يطبّق القواعد والإملاء في سياقات جديدة.\nأن يتأكد من إتقانه المهارات الأساسية قبل الانتقال إلى الوحدة التالية.',
  'الجملة وأنواعها — المصادر — أركان الجملة الفعلية.',
  'الهمزة الأولية — همزة القطع — همزة الوصل.',
  true
);

-- تمرين 1: صحّح الخطأ
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment'),
 'أميّز العبارة الصحيحة وأصحّح الخطأ', 'مراجعة شاملة',
 'أميّز العبارة الصحيحة من غير الصحيحة ثم أصحّح الخطأ.', 1);
INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment') AND order_index=1),
 'قصة مركب السمكة الذهبية قصةٌ خيالية. (صحيحة أم خاطئة؟)',
 'خاطئة. التصحيح: قصة مركب السمكة الذهبية قصة واقعية مبنية على التعاون والعمل الجماعي، وليست خيالية.', 1),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment') AND order_index=1),
 'كانت فكرةُ الصيادِ الشابِّ اصطيادَ سمكتين إضافيتين كلَّ يوم لبناء المركب. (صحيحة أم خاطئة؟)',
 'خاطئة. التصحيح: كانت الفكرة اصطياد سمكة واحدة إضافية كل يوم (وليس سمكتين).', 2),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment') AND order_index=1),
 'معنى كلمة «روت» في النص: قصّتْ. (صحيحة أم خاطئة؟)',
 'صحيحة. روت بمعنى: حكت وقصّت.', 3),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment') AND order_index=1),
 'همزة القطع هي همزةٌ تُكتب ولا تُلفظ. (صحيحة أم خاطئة؟)',
 'خاطئة. التصحيح: همزة القطع تُكتب وتُلفظ دائماً. أما التي تُكتب ولا تُلفظ في أثناء الوصل فهي همزة الوصل.', 4);

-- تمرين 2: اختيار متعدد
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment'),
 'أختار الإجابة الصحيحة', 'مراجعة شاملة',
 'أختار الإجابة الصحيحة مما بين القوسين.', 2);
INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment') AND order_index=2),
 'ليس من متطلبات إجراء مقابلة صحفية: (اختيار الموضوع — تحديد الشخصية وإخبارها بالزمان والمكان — تحضير الأسئلة — الموافقة على كل إجابات الشخصية في أثناء اللقاء).',
 'الموافقة على كل إجابات الشخصية في أثناء اللقاء (ليست من متطلبات المقابلة).', 1),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment') AND order_index=2),
 'المصدر هو اسم من جنس الفعل يدلّ على حدث: (مجرّد من الزمن — مقترن بزمن ماضٍ — مقترن بزمن حاضر).',
 'مجرّد من الزمن.', 2),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment') AND order_index=2),
 'كلمتا (تقارُب) و(تباعُد): (مترادفتان — متضادتان — أفعال).',
 'متضادتان.', 3),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment') AND order_index=2),
 'ركنا الجملة الفعلية: (الفعل والفاعل — المبتدأ والخبر — الفعل والحرف).',
 'الفعل والفاعل.', 4);

-- تمرين 3: التعبير
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment'),
 'التعبير الكتابي', 'تعبير',
 'أستعمل التراكيب الآتية في كتابة فقرة عن أهمية الكتاب.', 3);
INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment') AND order_index=3),
 'أستعمل التراكيب: (خير جليس — يُغني معارفي — يزيدني ثقةً) في فقرة عن أهمية الكتاب.',
 'الكتابُ خيرُ جليسٍ يرافقُ الإنسانَ في وحدتِهِ ويُغني معارفَهُ بالعلومِ والثقافة، وكلّما قرأتُ كتاباً جديداً شعرتُ أنه يزيدُني ثقةً بنفسي ويفتحُ أمامي آفاقاً لم أكن أعرفُها من قبل.', 1);

-- تمرين 4: التصنيف
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment'),
 'تصنيف الكلمات', 'قواعد اللغة',
 'أصنّف الكلمات الملوّنة في الجمل الآتية إلى: اسم — فعل — حرف.', 4);
INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment') AND order_index=4),
 'رمى الصيادُ الشباكَ في البحرِ. (الصياد — الشباك — في — البحر)',
 'الصيادُ: اسم (فاعل). الشباكَ: اسم (مفعول به). في: حرف (حرف جر). البحرِ: اسم (اسم مجرور).', 1),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment') AND order_index=4),
 'سقى الطفلُ الحديقةَ. (الطفل — الحديقة)',
 'الطفلُ: اسم (فاعل). الحديقةَ: اسم (مفعول به).', 2),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment') AND order_index=4),
 'زرعَ الفلاحُ قمحاً. (زرع — الفلاح — قمحاً)',
 'زرعَ: فعل (فعل ماضٍ). الفلاحُ: اسم (فاعل). قمحاً: اسم (مفعول به).', 3),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment') AND order_index=4),
 'الحكمةُ لا تُولَدُ إلا بالرأي وبالرأي الآخر. (الحكمة — لا — بالرأي)',
 'الحكمةُ: اسم (مبتدأ). لا: حرف (حرف نفي). بالرأي: الباء حرف (حرف جر) + الرأي اسم (اسم مجرور).', 4);

-- تمرين 5: الأسباب والنتائج
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment'),
 'الأسباب والنتائج', 'فهم وتحليل',
 'أحدد السببين والنتيجتين في العبارة.', 5);
INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment') AND order_index=5),
 'إنّ تبادلَنا الأفكارَ والإصغاءَ باهتمامٍ يصلان بنا إلى تحقيقِ أفضلِ النتائج، والفهمِ الصحيحِ للأمور. أحدد السببين والنتيجتين.',
 'السبب الأول: تبادُل الأفكار. نتيجته: تحقيق أفضل النتائج. السبب الثاني: الإصغاء باهتمام. نتيجته: الفهم الصحيح للأمور.', 1);

-- تمرين 6: المخطط اللغوي
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment'),
 'المخطط اللغوي: كلمة «إعلان»', 'إملاء وقواعد',
 'أكمل المخطط حول كلمة «إعلان».', 6);
INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment') AND order_index=6),
 'أكمل المخطط: كلمة «إعلان» — فعلُها: ............ — نوعُها: ............ — معناها: ............ — ضدُّها: .............',
 'فعلها: أعلنَ. نوعها: مصدر رباعي (على وزن إفعال). معناها: إخبار الناس بشيء ونشره بينهم. ضدها: إخفاء / كتمان.', 1);

-- تمرين 7: أنواع الهمزة
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment'),
 'أكمل الفراغ: أنواع الهمزة', 'إملاء',
 'أكمل الفراغات بالمصطلح الصحيح.', 7);
INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-unit1-assessment') AND order_index=7),
 'الهمزة ............ همزة تقع أول الكلمة. همزة ............ همزة أولية تُكتب ألفاً وتُلفظ في أول الكلام ولا تُلفظ في أثناء الكلام. همزة ............ همزة أولية تُكتب وتُلفظ وتُرسم فوق الألف أو تحتها.',
 'الهمزة الأوّلية همزة تقع أول الكلمة. همزة الوصل همزة أولية تُكتب ألفاً وتُلفظ في أول الكلام ولا تُلفظ في أثنائه. همزة القطع همزة أولية تُكتب وتُلفظ وتُرسم فوق الألف أو تحتها.', 1);

COMMIT;
