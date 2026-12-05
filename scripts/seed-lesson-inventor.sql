-- =====================================================================
-- درس «مخترعٌ من بلادي» — الوحدة الثانية / الصف الخامس / الفصل الأول
-- نثر — قواعد: الجملة الاسمية — إملاء: الهمزة الأولية (تعزيز)
-- =====================================================================
BEGIN;

DO $$ BEGIN
  IF EXISTS (SELECT 1 FROM lessons WHERE slug='grade-5-s1-inventor') THEN
    RAISE EXCEPTION 'الدرس موجود';
  END IF;
END $$;

INSERT INTO lessons (unit_id, semester_id, slug, title, subtitle, order_index, is_poem, lesson_type, intro, objectives, focus_grammar, focus_dictation, published)
VALUES (5, 1, 'grade-5-s1-inventor',
  'مخترعٌ من بلادي',
  'قصة المخترع السوري سليمان محمود الذي حوّل أحلام طفولته إلى اختراعات حقيقية تخدم الإنسانية والبيئة.',
  1, false, 'قراءة',
  'يروي هذا الدرس قصة المخترع السوري سليمان محمود الذي كان طفلاً شارد الذهن يحلّق بأفكاره نحو النجوم، ثم كبر ليصبح مخترعاً يستثمر كل لحظة في البحث عن أسرار الأشياء. اخترع آلة خياطة، ومحطة إذاعة، ومذياعاً بالطاقة البديلة، وغربالاً للدراسات، ومروحة تولّد الكهرباء، وسيارة تعمل بالطاقة الشمسية. النص يعلّم الطالب أن الحاجة أمّ الاختراع وأن الإنسان بإيمانه وعمله يستطيع خدمة البشرية.',
  E'أن يقرأ الطالب النص قراءة جهرية سليمة.\nأن يحدد الفكرة العامة والأفكار الجزئية للنص.\nأن يتعرف شخصية المخترع سليمان محمود وسماته.\nأن يتعرف الجملة الاسمية وركنيها: المبتدأ والخبر.\nأن يعرب المبتدأ والخبر إعراباً كاملاً دقيقاً.\nأن يراجع الهمزة الأولية (القطع والوصل) في سياقات جديدة.\nأن يستعمل أساليب التعبير المتنوعة في كتابته.',
  'الجملة الاسمية: تبدأ باسم وتتكون من مبتدأ وخبر مرفوعين.',
  'الهمزة الأولية (تعزيز): تطبيق شامل على همزة القطع وهمزة الوصل.',
  true);

-- ============ المفردات ============
INSERT INTO vocab_items (lesson_id, word, meaning, example, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'), 'شارد الذهن', 'مشغول الفكر، كثير التأمل والتفكير.', 'كان الطفل شارد الذهن يحلّق بأفكاره نحو النجوم.', 1),
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'), 'يحلّق', 'يرتفع ويطير عالياً، ومجازاً: يتخيل ويفكر بعيداً.', 'يحلّق بأفكاره إلى النجوم حالماً بالاختراع.', 2),
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'), 'يستثمر', 'يستغل الشيء ويفيد منه أفضل فائدة.', 'يستثمر اللحظات في البحث عن أسرار الأشياء.', 3),
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'), 'تتجلّى', 'تتضح وتظهر وتنكشف.', 'تتجلّى لعينيه أفكارٌ جديدة كل يوم.', 4),
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'), 'ابتكر', 'اخترع شيئاً جديداً لم يكن موجوداً من قبل.', 'ابتكر المخترع آلة خياطة متطورة.', 5),
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'), 'الدراسات', 'جمع دَرّاسة، وهي آلة لفصل الحبوب عن القش.', 'اخترع الغربال للدراسات بأدق صورة.', 6),
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'), 'تدفّق', 'سال بقوة وغزارة.', 'تدفّق الودّ بين الإنسان والبيئة.', 7),
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'), 'يجول ويصول', 'يتنقل بحرية ونشاط في مجال واسع.', 'ما زال يجول ويصول في عالم الفكر.', 8),
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'), 'تستمد', 'تأخذ وتحصل على الشيء من مصدره.', 'السيارة تستمد طاقتها من الشمس.', 9),
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'), 'مؤمناً', 'واثقاً ومعتقداً اعتقاداً جازماً.', 'ما زال مؤمناً بقدرته على خدمة الإنسانية.', 10);

-- ============ كتل الشرح ============
INSERT INTO explanation_blocks (lesson_id, kind, title, body, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'), 'heading', 'الفكرة العامة', '', 1),
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'), 'paragraph', '', 'يعرض النص حياة المخترع السوري سليمان محمود الذي بدأ حالماً صغيراً ثم حوّل أحلامه إلى اختراعات حقيقية تخدم الزراعة والبيئة والإنسان، مؤكداً أن الحاجة أمّ الاختراع وأن الإيمان بالقدرات يصنع المستحيل.', 2),
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'), 'heading', 'تسلسل أحداث النص', '', 3),
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'), 'list', 'الأحداث بالترتيب', E'المقطع الأول: كان سليمان طفلاً شارد الذهن يحلّق بأفكاره، ولم يكن أحد يظن أنه سيصبح مخترعاً عظيماً.\nالمقطع الثاني: كبر وصار يستثمر كل لحظة في البحث، رأى أمه تخيط فابتكر آلة خياطة، وسمع ترددات الصوت فأنشأ محطة إذاعة ومذياعاً بالطاقة البديلة، وأراد تنمية الزراعة فاخترع غربالاً للدراسات.\nالمقطع الثالث: اخترع مروحة تولّد الطاقة الكهربائية، وسيارة تستمد طاقتها من الشمس وتحافظ على البيئة.\nالخاتمة: ما زال يجول في عالم الفكر مؤمناً بقدرته على خدمة الإنسانية، يتابع اختراعاته ويُهدي أثمن هدايا العلم.', 4),
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'), 'note', 'سمات شخصية المخترع', 'حرصه الدائم على البحث والتجربة. — استثماره للوقت واللحظات. — إيمانه بقدرته على التغيير. — حبه للبيئة ورغبته في حمايتها. — صبره وإصراره على تحويل الأفكار إلى واقع.', 5),
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'), 'quote', 'الحكمة من الدرس', 'الحاجةُ أمُّ الاختراع... ألم يَحِنِ الوقتُ لتفكّرَ باختراعٍ يُسهّلُ حياةَ الأجيالِ القادمة؟ فأنتَ تستطيع!', 6);

-- ============ قواعد اللغة: الجملة الاسمية ============
INSERT INTO grammar_sections (lesson_id, title, category, rule_text, steps, notes, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'),
 'الجملة الاسمية: المبتدأ والخبر',
 'نحو',
 'الجملة الاسمية جملة تبدأ باسم، وتتكون من ركنين أساسيين هما: المبتدأ: اسم تبدأ به الجملة الاسمية ويكون مرفوعاً. والخبر: اسم نُخبر به عن المبتدأ ويكون مرفوعاً أيضاً. والمبتدأ والخبر اسمان مرفوعان وعلامة رفعهما الضمة.',
 E'أحدد الجملة: هل تبدأ باسم أم بفعل؟ إذا بدأت باسم فهي اسمية.\nأسأل: ما الاسم الذي بدأت به الجملة؟ → هذا هو المبتدأ (مرفوع).\nأسأل: ما الذي أُخبر به عن المبتدأ؟ → هذا هو الخبر (مرفوع).\nأتأكد أن المبتدأ والخبر مرفوعان وعلامة رفعهما الضمة.',
 'المبتدأ يكون غالباً معرفة (مُعرَّفاً بـ«ال» أو بالإضافة أو ضميراً أو عَلَماً)، والخبر يكون غالباً نكرة. لكن هذه ليست قاعدة مطلقة في هذا المستوى.',
 1);

INSERT INTO grammar_examples (grammar_section_id, sentence, analysis, order_index) VALUES
((SELECT id FROM grammar_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') LIMIT 1),
 'القمرُ منيرٌ.',
 'القمرُ: مبتدأ مرفوع وعلامة رفعه الضمة الظاهرة على آخره. منيرٌ: خبر مرفوع وعلامة رفعه الضمة الظاهرة على آخره (تنوين ضم).', 1),
((SELECT id FROM grammar_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') LIMIT 1),
 'العاملاتُ نشيطاتٌ.',
 'العاملاتُ: مبتدأ مرفوع وعلامة رفعه الضمة الظاهرة على آخره. نشيطاتٌ: خبر مرفوع وعلامة رفعه الضمة الظاهرة على آخره (تنوين ضم).', 2),
((SELECT id FROM grammar_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') LIMIT 1),
 'الشمسُ مشرقةٌ.',
 'الشمسُ: مبتدأ مرفوع وعلامة رفعه الضمة الظاهرة على آخره. مشرقةٌ: خبر مرفوع وعلامة رفعه الضمة الظاهرة على آخره.', 3),
((SELECT id FROM grammar_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') LIMIT 1),
 'الكتابُ صديقٌ.',
 'الكتابُ: مبتدأ مرفوع وعلامة رفعه الضمة الظاهرة على آخره. صديقٌ: خبر مرفوع وعلامة رفعه الضمة الظاهرة على آخره.', 4),
((SELECT id FROM grammar_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') LIMIT 1),
 'العلمُ أساسٌ لتحضّرِ المجتمعاتِ.',
 'العلمُ: مبتدأ مرفوع وعلامة رفعه الضمة الظاهرة على آخره. أساسٌ: خبر مرفوع وعلامة رفعه الضمة الظاهرة على آخره. لتحضّرِ: اللام حرف جر، تحضّرِ اسم مجرور وعلامة جره الكسرة الظاهرة على آخره وهو مضاف. المجتمعاتِ: مضاف إليه مجرور وعلامة جره الكسرة الظاهرة على آخره.', 5);

-- ============ الإملاء: الهمزة الأولية (تعزيز) ============
INSERT INTO dictation_sections (lesson_id, title, category, rule_text, notes, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'),
 'الهمزة الأولية: تعزيز شامل',
 'إملاء',
 'الهمزة الأولية نوعان: (1) همزة القطع: تُكتب وتُلفظ دائماً، وتُرسم فوق الألف إذا كانت مفتوحة أو مضمومة وتحتها إذا كانت مكسورة. تأتي في: الماضي الثلاثي المبدوء بهمزة ومصدره، والماضي الرباعي وأمره ومصدره، وجميع الحروف والأسماء. (2) همزة الوصل: تُكتب ألفاً بلا رسم همزة، تُلفظ في أول الكلام وتسقط في الوصل. تأتي في: أمر الثلاثي، وماضي الخماسي والسداسي وأمرهما ومصدرهما، وأسماء مسموعة (ابن، ابنة، امرؤ، امرأة، اثنان، اثنتان، اسم).',
 'في هذا الدرس نطبّق على فقرة كاملة تجمع النوعين معاً، ونتدرب على استخراج كل كلمة مبدوءة بهمزة أولية وتصنيفها.',
 1);

INSERT INTO dictation_examples (dictation_section_id, label, sentence, explanation, order_index) VALUES
((SELECT id FROM dictation_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') LIMIT 1),
 'تطبيق من فقرة الإملاء', 'استطاعَ العقلُ البشريُّ أنْ يستثمرَ قدراتِهِ، واجتهدَ المخترعونَ للوصولِ إلى أفضلِ النتائجِ.',
 'استطاعَ: همزة وصل (ماضٍ سداسي). أن: همزة قطع (حرف). اجتهدَ: همزة وصل (ماضٍ خماسي). أفضلِ: همزة قطع (اسم على وزن أَفْعَل).', 1),
((SELECT id FROM dictation_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') LIMIT 1),
 'همزة قطع: أسماء وأفعال', 'أردتَ — أخلِصْ — إتمام — أعمال — أخطاء',
 'أردتَ: همزة قطع (ماضٍ رباعي: أرادَ). أخلِصْ: همزة قطع (أمر رباعي: أخلصَ). إتمام: همزة قطع (مصدر رباعي: أتمَّ). أعمال: همزة قطع (اسم). أخطاء: همزة قطع (اسم).', 2),
((SELECT id FROM dictation_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') LIMIT 1),
 'همزة وصل: أفعال ومصادر', 'استخلصَ — استفادَ — ابذُلْ — اعتمِدْ',
 'استخلصَ: همزة وصل (ماضٍ سداسي). استفادَ: همزة وصل (ماضٍ سداسي). ابذُلْ: همزة وصل (أمر ثلاثي من بَذَلَ). اعتمِدْ: همزة وصل (أمر خماسي من اعتمدَ).', 3);

-- ============ الإعرابات ============
INSERT INTO irab_sentences (lesson_id, sentence, source, note, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'),
 'العلمُ أساسٌ لتحضّرِ المجتمعاتِ.', 'نثر', 'إعراب جملة اسمية من القاعدة.', 1);
INSERT INTO irab_words (irab_sentence_id, word, irab, order_index) VALUES
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=1), 'العلمُ', 'مبتدأ مرفوع وعلامة رفعه الضمة الظاهرة على آخره.', 1),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=1), 'أساسٌ', 'خبر مرفوع وعلامة رفعه الضمة الظاهرة على آخره (تنوين ضم).', 2),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=1), 'لتحضّرِ', 'اللام حرف جر مبني على الكسر لا محل له من الإعراب. تحضّرِ: اسم مجرور باللام وعلامة جره الكسرة الظاهرة على آخره، وهو مضاف.', 3),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=1), 'المجتمعاتِ', 'مضاف إليه مجرور وعلامة جره الكسرة الظاهرة على آخره.', 4);

INSERT INTO irab_sentences (lesson_id, sentence, source, note, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'),
 'الأخلاقُ مؤشرٌ على حضارتِها.', 'نثر', 'إعراب جملة اسمية من فقرة القاعدة.', 2);
INSERT INTO irab_words (irab_sentence_id, word, irab, order_index) VALUES
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=2), 'الأخلاقُ', 'مبتدأ مرفوع وعلامة رفعه الضمة الظاهرة على آخره.', 1),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=2), 'مؤشرٌ', 'خبر مرفوع وعلامة رفعه الضمة الظاهرة على آخره (تنوين ضم).', 2),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=2), 'على', 'حرف جر مبني على السكون لا محل له من الإعراب.', 3),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=2), 'حضارتِها', 'اسم مجرور بـ«على» وعلامة جره الكسرة الظاهرة على آخره، وهو مضاف، و«ها» ضمير متصل مبني في محل جر مضاف إليه.', 4);

INSERT INTO irab_sentences (lesson_id, sentence, source, note, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'),
 'الحكيمُ إنسانٌ جمعَ العلمَ والأخلاقَ.', 'نثر', 'إعراب جملة اسمية مركبة.', 3);
INSERT INTO irab_words (irab_sentence_id, word, irab, order_index) VALUES
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=3), 'الحكيمُ', 'مبتدأ مرفوع وعلامة رفعه الضمة الظاهرة على آخره.', 1),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=3), 'إنسانٌ', 'خبر مرفوع وعلامة رفعه الضمة الظاهرة على آخره (تنوين ضم).', 2),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=3), 'جمعَ', 'فعل ماضٍ مبني على الفتحة الظاهرة على آخره، والفاعل ضمير مستتر تقديره «هو». والجملة الفعلية في محل رفع نعت لـ«إنسان».', 3),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=3), 'العلمَ', 'مفعول به منصوب وعلامة نصبه الفتحة الظاهرة على آخره.', 4),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=3), 'والأخلاقَ', 'الواو حرف عطف مبني على الفتح لا محل له من الإعراب. الأخلاقَ: اسم معطوف على «العلمَ» منصوب وعلامة نصبه الفتحة الظاهرة على آخره.', 5);

INSERT INTO irab_sentences (lesson_id, sentence, source, note, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'),
 'التقنياتُ وسائلُ مفيدةٌ للبشريةِ.', 'نثر', 'إعراب جملة اسمية من التقويم.', 4);
INSERT INTO irab_words (irab_sentence_id, word, irab, order_index) VALUES
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=4), 'التقنياتُ', 'مبتدأ مرفوع وعلامة رفعه الضمة الظاهرة على آخره.', 1),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=4), 'وسائلُ', 'خبر مرفوع وعلامة رفعه الضمة الظاهرة على آخره (ممنوع من الصرف للصيغة).', 2),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=4), 'مفيدةٌ', 'نعت مرفوع وعلامة رفعه الضمة الظاهرة على آخره (تنوين ضم).', 3),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=4), 'للبشريةِ', 'اللام حرف جر مبني على الكسر. البشريةِ: اسم مجرور باللام وعلامة جره الكسرة الظاهرة على آخره.', 4);

INSERT INTO irab_sentences (lesson_id, sentence, source, note, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'),
 'الشجرُ مزهرٌ.', 'نثر', 'إعراب جملة اسمية قصيرة من التمارين.', 5);
INSERT INTO irab_words (irab_sentence_id, word, irab, order_index) VALUES
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=5), 'الشجرُ', 'مبتدأ مرفوع وعلامة رفعه الضمة الظاهرة على آخره.', 1),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=5), 'مزهرٌ', 'خبر مرفوع وعلامة رفعه الضمة الظاهرة على آخره (تنوين ضم).', 2);

-- ============ التمارين ============
-- تمرين 1: الفهم القرائي
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'), 'الفهم القرائي', 'قراءة وفهم', 'أجب عن الأسئلة التالية بالاستعانة بالنص.', 1);
INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=1),
 'أصل الكلمة بضدها: تدفّق ↔ ............، تتجلّى ↔ ............، ابتكر ↔ .............',
 'تدفّق ↔ انقطع. تتجلّى ↔ تغيب / تختفي. ابتكر ↔ قلّد.', 1),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=1),
 'أكمل السمات المميزة لشخصية المخترع سليمان محمود: أ. حرصه الدائم على البحث. ب. ............ ت. ............',
 'ب. استثماره للوقت واللحظات في التفكير والتجريب. ت. إيمانه بقدرته على خدمة الإنسانية وحب البيئة والمحافظة عليها.', 2),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=1),
 'أذكر معنى التركيبين: «المروحة تولّد الطاقة الكهربائية» و«الحوارات الإيجابية تولّد أفكاراً إبداعية».',
 'في الأول: تولّد بمعنى تُنتج وتصنع (معنى حقيقي: إنتاج كهرباء). في الثاني: تولّد بمعنى تُنشئ وتُخرج (معنى مجازي: إنتاج أفكار جديدة).', 3),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=1),
 'أكمل المخطط — الفكرة العامة: حياة المخترع واختراعاته. الأفكار الرئيسة: بدايات ظهور موهبته ← ............، الأسباب التي دفعته ← ............، أهم اختراعاته ← .............',
 'بدايات ظهور موهبته: استثمار الوقت والتفكير منذ الطفولة. الأسباب: رؤيته أمه تخيط، سماعه ترددات الصوت، رغبته في تنمية الزراعة وحماية البيئة. أهم اختراعاته: آلة خياطة، محطة إذاعة ومذياع، غربال للدراسات، مروحة كهربائية، سيارة بالطاقة الشمسية.', 4),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=1),
 'أميّز الحقيقة من الخيال: «اخترع آلة خياطة» — «أنشأ محطة إذاعية» — «يحلّق بأفكاره نحو النجوم».',
 'اخترع آلة خياطة: حقيقة. أنشأ محطة إذاعية: حقيقة. يحلّق بأفكاره نحو النجوم: خيال (تعبير مجازي عن التخيّل والتفكير البعيد).', 5),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=1),
 'أكتب تركيباً بمعنى: «يُعمِلُ عقلَهُ حبّاً بالإنجاز».',
 'يمكن أن نقول: يُشغّل تفكيره شغفاً بالتجديد. أو: يستثمر ذكاءه رغبةً في الإبداع.', 6),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=1),
 'طموحي أن أخترع ............ لأنَّ ............، لذلك سأخطط لـ .............',
 'مثال: طموحي أن أخترع جهازاً ينقّي الماء بالطاقة الشمسية، لأنَّ المياه النظيفة حق لكل إنسان، لذلك سأخطط لدراسة العلوم والتكنولوجيا والتجريب المستمر.', 7),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=1),
 'أقدّم نصيحتي لكل المخترعين.',
 'نصيحتي: آمِنوا بأنفسكم واصبروا على التجريب، فالفشل بداية النجاح، والمخترع الحقيقي لا يستسلم بل يتعلم من أخطائه ويواصل حتى يصل.', 8);

-- تمرين 2: القواعد — الجملة الاسمية
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'), 'الجملة الاسمية: تطبيقات', 'قواعد اللغة', 'طبّق قاعدة الجملة الاسمية.', 2);
INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=2),
 'أستخرج الجمل الاسمية من الفقرة ثم أحدد المبتدأ والخبر: «التقنياتُ وسائلُ مفيدةٌ للبشريةِ إذا ما أُحسنَ استعمالُها، والاستعمالُ المفيدُ مرتبطٌ بالضوابطِ الذاتيةِ، والإنسانُ قادرٌ بحكمتِهِ على تسخيرِها لنفعِهِ».',
 'التقنياتُ وسائلُ: المبتدأ: التقنياتُ، الخبر: وسائلُ. الاستعمالُ المفيدُ مرتبطٌ: المبتدأ: الاستعمالُ، الخبر: مرتبطٌ. الإنسانُ قادرٌ: المبتدأ: الإنسانُ، الخبر: قادرٌ.', 1),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=2),
 'أضبط كلمات الجملتين: الشجر مزهر — الرياضة حياة.',
 'الشَّجَرُ مُزْهِرٌ. الرِّياضَةُ حَياةٌ. (المبتدأ والخبر مرفوعان بالضمة).', 2),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=2),
 'أعرب الجملتين: «العلمُ مفيدٌ» و«الصدقُ منجاةٌ».',
 'العلمُ: مبتدأ مرفوع وعلامة رفعه الضمة الظاهرة على آخره. مفيدٌ: خبر مرفوع وعلامة رفعه الضمة الظاهرة على آخره. | الصدقُ: مبتدأ مرفوع وعلامة رفعه الضمة الظاهرة على آخره. منجاةٌ: خبر مرفوع وعلامة رفعه الضمة الظاهرة على آخره.', 3),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=2),
 'أكمل الجمل الاسمية بركنها الناقص: العلمُ ............. — القراءةُ ............. — ............. مفيدةٌ. — ............. مرتّبٌ.',
 'العلمُ نورٌ. القراءةُ غذاءُ العقلِ. الرياضةُ مفيدةٌ. المكتبُ مرتّبٌ.', 4),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=2),
 'أكتب فقرة من عشرين كلمة عن إنجاز علمي لأحد علماء بلادي مستعملاً الجمل الاسمية.',
 'المخترعُ السوريُّ سليمانُ محمودٌ عالمٌ مبدعٌ، اختراعاتُهُ كثيرةٌ ومتنوعةٌ، والسيارةُ الشمسيةُ أشهرُها. العلمُ طريقُ النجاح، والإصرارُ مفتاحُ الإبداعِ.', 5);

-- تمرين 3: الإملاء — الهمزة الأولية (تعزيز)
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'), 'الهمزة الأولية: تعزيز شامل', 'إملاء', 'استخرج وصنّف الكلمات المبدوءة بهمزة أولية.', 3);
INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=3),
 'أضع عنواناً مناسباً للنص: «استطاعَ العقلُ البشريُّ أن يستثمرَ قدراتِهِ... فإذا أردتَ أن تصبحَ مخترعاً عظيماً فاعتمدْ على مهاراتِك...».',
 'عناوين مقترحة: «العقل البشري وقدرته على الإبداع» أو «طريقك إلى الاختراع» أو «المخترع الحقيقي».', 1),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=3),
 'أستخرج الكلمات المبدوءة بهمزة أولية من الفقرة وأعلّل كتابتها: «استطاعَ — أن — استثمرَ — اجتهدَ — أفضلِ — استخلصَ — استفادَ — أخطائِهِ — أردتَ — اعتمدْ — أخلصْ — ابذلْ».',
 'استطاعَ: همزة وصل (ماضٍ سداسي). أن: همزة قطع (حرف). استثمرَ: همزة وصل (ماضٍ سداسي). اجتهدَ: همزة وصل (ماضٍ خماسي). أفضلِ: همزة قطع (اسم). استخلصَ: همزة وصل (ماضٍ سداسي). استفادَ: همزة وصل (ماضٍ سداسي). أخطائِهِ: همزة قطع (اسم). أردتَ: همزة قطع (ماضٍ رباعي). اعتمِدْ: همزة وصل (أمر خماسي). أخلِصْ: همزة قطع (أمر رباعي). ابذُلْ: همزة وصل (أمر ثلاثي).', 2);

-- تمرين 4: التعبير الكتابي
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'), 'التعبير الكتابي: أساليب للتعبير', 'أعبّر كتابياً', 'أكمل الجمل ثم أكتب مقطعاً عن أهمية الاختراع.', 4);
INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=4),
 'أكمل الجمل من عندي لتعبّر عن موضوع في مجال الاختراع: ألا ترى أنّ ............ ؟ يا لروعة ............ ! لِما لها من أثر كبير ............ . ما أجملَ أنْ ............ ! يجب علينا أن .............',
 'ألا ترى أنّ الاختراعات غيّرت حياتنا وجعلتها أسهل؟ يا لروعة العقل البشري حين يبدع! لِما لها من أثر كبير في تقدم المجتمعات وازدهارها. ما أجملَ أنْ يخترع الإنسان ما ينفع الناس! يجب علينا أن نشجّع المبدعين وندعم أفكارهم.', 1),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=4),
 'أستعمل الجمل السابقة في كتابة مقطع عن أهمية الاختراع في حياتنا.',
 'ألا ترى أنّ الاختراعات الحديثة جعلت العالم قرية صغيرة؟ يا لروعة العقل البشري حين يحوّل الأحلام إلى واقع! لِما للاختراعات من أثر كبير في حياتنا اليومية، علينا أن نقدّر جهود المخترعين. ما أجملَ أن يخترع الإنسان شيئاً يخدم وطنه! يجب علينا أن نتعلم ونجرّب ولا نخاف من الفشل.', 2);

-- تمرين 5: ألعب وأتعلم
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-inventor'), 'ألعب وأتعلم: أضيف النقط', 'لعبة لغوية', 'أضيف النقط لأحصل على جملتين مفيدتين مختلفتين بالمعنى.', 5);
INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=5),
 'أضيف النقط للحروف في العبارة «رأى الحمل حملاً فطن أنه حسل» لأحصل على جملتين مفيدتين مختلفتين.',
 'الجملة الأولى مثلاً: «رأى الجَمَلُ جَمَلاً فظنَّ أنه حَبَل» (بمعنى أنه ظن شيئاً). الجملة الثانية: «رأى الحَمَلُ حَمَلاً فَطِنَ أنه حَسَنٌ». والهدف التدرب على أهمية النقط في تغيير معنى الكلمة.', 1),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-inventor') AND order_index=5),
 'أبحث بمساعدة أسرتي عن مخترع كان له فضل كبير في تقدم البشرية.',
 'مثال: توماس إديسون، اخترع المصباح الكهربائي الذي غيّر حياة البشرية كلها، وقبل أن ينجح فشل أكثر من ألف مرة، لكنه لم يستسلم وقال: «أنا لم أفشل، بل اكتشفت ألف طريقة لا تعمل».', 2);

COMMIT;
