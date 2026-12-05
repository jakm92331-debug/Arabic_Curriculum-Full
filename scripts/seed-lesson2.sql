-- =====================================================================
-- درس 2: بالرأي والرأي الآخر — قصيدة — الوحدة الأولى / الصف الخامس / الفصل الأول
-- =====================================================================
BEGIN;

-- تحقق من عدم وجود الدرس مسبقاً
DO $$
BEGIN
  IF EXISTS (SELECT 1 FROM lessons WHERE slug = 'grade-5-s1-opinion-and-other') THEN
    RAISE EXCEPTION 'الدرس موجود مسبقاً';
  END IF;
END $$;

-- ============ الدرس ============
INSERT INTO lessons (unit_id, semester_id, slug, title, subtitle, order_index, is_poem, lesson_type, intro, objectives, focus_grammar, focus_dictation, published)
VALUES (
  4, 1,
  'grade-5-s1-opinion-and-other',
  'بالرأي والرأي الآخر',
  'قصيدة وطنية تعلّم الطالب أن الحوار الإيجابي والاحترام المتبادل هما الطريق الصحيح لبناء وطن أجمل.',
  2,
  true,
  'شعر',
  'في هذه القصيدة يخاطب الشاعر صالح هواري أبناء سوريا ويدعوهم إلى الحوار البنّاء والابتعاد عن الخصام والتشاجر، مؤكداً أن الحكمة لا تنضج إلا حين نحترم الرأي والرأي الآخر، وأن الوطن الأمثل لا يُبنى بالفوضى بل بالتشارك في رسم الفكرة وصنع المستقبل.',
  E'أن يقرأ الطالب القصيدة قراءةً جهريةً سليمة مراعياً التلوين الصوتي.\nأن يشرح أبيات القصيدة شرحاً صحيحاً بأسلوبه.\nأن يستنتج القيم الوطنية التي تدعو إليها القصيدة.\nأن يعرف المصدر ويميزه عن الفعل.\nأن يتعرف مواضع همزة القطع ويكتبها كتابة صحيحة.\nأن يعرب كلمات من أبيات القصيدة إعراباً كاملاً دقيقاً.',
  'المصادر: اسم من جنس الفعل يدل على حدث مجرد من الزمن.',
  'همزة القطع: مواضعها وكيفية تمييزها.',
  true
);

-- ============ المفردات ============
INSERT INTO vocab_items (lesson_id, word, meaning, example, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 'نتحاوَر', 'نتبادل الآراء والأفكار بهدوء واحترام.', 'تعالوا نتحاوَر لنصل إلى الحل الأفضل.', 1),
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 'نتباهى', 'نفتخر ونعتزّ.', 'نتباهى بوطننا سوريا أمام العالم.', 2),
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 'نتفاخَر', 'نعبّر عن فخرنا وعزتنا.', 'نتفاخر بتراث بلادنا العريق.', 3),
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 'تنضج', 'تكتمل وتصل إلى تمامها. وفي سياق القصيدة: تكتمل وتصبح ناضجة صحيحة.', 'الحكمة لا تنضج إلا بتبادل الآراء.', 4),
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 'نحظى', 'ننال ونفوز.', 'نحظى باحترام الآخرين حين نحترم آراءهم.', 5),
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 'البذرة', 'ما يُزرع في الأرض لينبت منه النبات.', 'إذا لم تُولِدها البذرة فلن تتشكل الوردة.', 6),
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 'الأمثل', 'الأفضل والأكمل.', 'نحلم بالوطن الأمثل الذي يسوده العدل.', 7),
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 'تاج', 'ما يُوضع على الرأس علامة الملك والعزة، وهنا مجاز عن أعلى مراتب الحب.', 'سوريةُ تاجُ محبتنا.', 8),
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 'الحكمة', 'اعتماد العقل والعلم بحقائق الأمور واتخاذ القرار الصواب.', 'الحكمة ضالّة المؤمن.', 9),
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 'مسجوناً', 'محبوساً مقيّداً لا يستطيع التقدم.', 'من لا يسعى إلى المستقبل يبقى مسجوناً في الحاضر.', 10);

-- ============ كتل الشرح ============
INSERT INTO explanation_blocks (lesson_id, kind, title, body, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 'heading', 'الفكرة العامة للقصيدة', '', 1),
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 'paragraph', '', 'يدعو الشاعر إلى الحوار الإيجابي القائم على الحب والاحترام بدلاً من الخصام والتشاجر، ويؤكد أن الحكمة الحقيقية لا تكتمل إلا حين نستمع للرأي والرأي الآخر. كما يحثّ على التطلع نحو المستقبل والمشاركة الفاعلة في بناء الوطن الأمثل.', 2),
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 'heading', 'الأفكار الجزئية', '', 3),
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 'list', 'أفكار القصيدة مرتبة', E'الدعوة إلى التحاور بالحب والاحترام بعيداً عن الخصام.\nالاعتزاز بسوريا والتفاخر بالانتماء إليها.\nالحكمة لا تنضج إلا بتبادل الآراء وقبول الاختلاف.\nالمشاركة في رسم الأفكار والعمل الجماعي لتحقيق المعنى الأجمل.\nمن حق كل إنسان أن يعبر عن رأيه ويحلم بمستقبل أفضل.\nمن يتوقف عن السعي يبقى سجين الحاضر ولا يتقدم.\nالفوضى لا تصنع حلاً، والحوار البنّاء هو الطريق الوحيد.', 4),
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 'note', 'قيم نتعلمها', 'القصيدة تعلّمنا: احترام الرأي الآخر، والحوار بدل الخصام، والاعتزاز بالوطن، والسعي نحو المستقبل بدل الجمود، وأن الحكمة تحتاج إلى تعدد الآراء لتنضج وتكتمل.', 5),
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 'paragraph', 'الشاعر صالح هواري', 'صالح هواري شاعر سوري معاصر، كتب هذه القصيدة بأسلوب سهل قريب من فهم الأطفال، واستعمل فيها الحوار بين شخصيتين رمزيتين هما «نعم» و«كلا» ليوصل فكرته بطريقة محببة ومؤثرة.', 6);

-- ============ أبيات القصيدة وشرحها ============
INSERT INTO verses (lesson_id, order_index, verse_text, explanation, glossary, imagery) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 1,
 'يا عشاقَ الشمسِ تعالوا     بالحُبِّ هنا كي نَتَحاوَرْ',
 'يدعو الشاعر محبّي النور والحياة إلى أن يجتمعوا ويتحاوروا بالحب والاحترام، فالحوار الحقيقي يبدأ بالمحبة.',
 'عشاق الشمس: كناية عن محبي الحياة والنور والخير. نتحاوَر: نتبادل الآراء.',
 'شبّه المُحاوِرين بعشّاق الشمس ليدلّ على أنهم يحبون النور والوضوح والحقيقة.'),

((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 2,
 'سوريّةُ تاجُ مَحَبَّتِنا     وبها نَتَباهى .. نَتَفاخَرْ',
 'يعبّر الشاعر عن حبه العميق لسوريا واعتزازه بها، فهي بمنزلة التاج الذي يزيّن رؤوسنا ونفتخر بالانتماء إليها.',
 'تاج: رمز للعزة والشرف. نتباهى: نفتخر. نتفاخر: نعتزّ.',
 'استعارة مكنية: شبّه سوريا بشيء ثمين له تاج، ليدلّ على أنها أغلى ما نملك.'),

((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 3,
 'ماذا لو نَحنُ تجادَلْنا؟     لا نَتَخاصَمْ لا نتشاجَرْ',
 'يتساءل الشاعر: ماذا لو اختلفنا في الرأي؟ ويجيب فوراً: ينبغي ألّا يتحول الاختلاف إلى خصام أو شجار، بل يبقى حواراً هادئاً.',
 'تجادلنا: اختلفنا في الرأي. نتخاصم: نتعادى. نتشاجر: نتقاتل بالكلام أو الفعل.',
 'الأسلوب الاستفهامي يثير التفكير، ثم يأتي الجواب بأسلوب نهي يوجّه السلوك.'),

((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 4,
 'فالحِكْمَةُ لا تَنْضُجُ إلّا     بالرَّأيِ والرَّأيِ الآخَرْ',
 'يقرر الشاعر حقيقة عميقة: الحكمة الحقيقية لا تكتمل ولا تنضج إلا حين نستمع إلى الرأي المختلف ونقبل التنوّع في وجهات النظر.',
 'تنضج: تكتمل وتصل إلى الصواب. الرأي الآخر: وجهة النظر المختلفة.',
 'تشبيه الحكمة بثمرة تنضج بالوقت والتعدد، يدل على أن الحكمة تحتاج إلى مناخ حر يتنوع فيه الفكر.'),

((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 5,
 'نتشاركُ في رسمِ الفكرةِ     كي نَحْظى بالمَعْنى الأجْمَلْ',
 'حين نشترك جميعاً في صنع الفكرة وتطويرها، نصل إلى أفضل نتيجة وأجمل معنى، لأن العقول المتعددة تُنتج أفكاراً أغنى.',
 'نتشارك: نشترك معاً. نحظى: ننال ونفوز. المعنى الأجمل: الفكرة الأفضل والأكمل.',
 'تصوير الأفكار كلوحة فنية يرسمها الجميع معاً للوصول إلى أجمل صورة ممكنة.'),

((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 6,
 'فإذا لمْ تُولِدْها البَذْرَةُ     تلكَ الوَرْدَةُ هلْ تتشَكَّلْ؟',
 'يستعمل الشاعر صورة من الطبيعة: الوردة الجميلة لا تنبت من العدم، بل تحتاج إلى بذرة تُزرع أولاً. كذلك الأفكار الناضجة تحتاج إلى بذرة أولى هي الحوار.',
 'تُولدها: تُنبتها وتُخرجها. البذرة: أصل النبات. تتشكّل: تأخذ شكلها الكامل.',
 'تشبيه بليغ: الفكرة كالوردة، والحوار كالبذرة التي من غيرها لن تنبت الوردة أبداً.'),

((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 7,
 'مِنْ حقّي أنْ أرفَعَ صَوتي     أنْ أحلَمَ بالوَطَنِ الأمثَلْ',
 'يؤكد الشاعر حق كل إنسان في التعبير عن رأيه والحلم بوطن أفضل وأكمل، فحرية الرأي والطموح حقان أساسيان لكل مواطن.',
 'أرفع صوتي: أعبّر عن رأيي بجرأة واحترام. الأمثل: الأفضل والأكمل.',
 'المعنى مجازي: رفع الصوت ليس صراخاً بل هو التعبير الحرّ المسؤول عن الرأي.'),

((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 8,
 'أبقى مسجوناً في الحاضرِ     إنْ لمْ أرْكُضْ للمُستَقْبَلْ؟',
 'يحذّر الشاعر من الجمود والتوقف: من لا يسعى نحو المستقبل ويتطلع إلى الأمام يظل أسيراً للحاضر، ولا يتقدم خطوة واحدة.',
 'مسجوناً: محبوساً مقيداً. أركض: أسعى وأجري نحو الهدف. المستقبل: الزمن القادم.',
 'استعارة: شبّه من لا يسعى للمستقبل بالسجين المحبوس الذي لا يملك حرية التقدم.'),

((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 9,
 '(نعمٌ) جاءَتْ تسألُ (كلّا):     الفوضى هلْ تصنعُ حلّاً !؟',
 'يستعمل الشاعر شخصيتين رمزيتين: «نعم» التي تمثل القبول، و«كلا» التي تمثل الرفض. تسأل «نعم»: هل الفوضى تصنع حلاً؟ والجواب واضح: بالطبع لا.',
 'نعم: رمز للموافقة والقبول. كلا: رمز للرفض والاعتراض. الفوضى: غياب النظام والاحترام.',
 'التشخيص: جعل «نعم» و«كلا» شخصيتين تتحاوران، وهذا أسلوب فني جميل يقرّب المعنى من ذهن الطالب.'),

((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'), 10,
 'ضحكتْ (كلّا) وأجابَتْها:     الحكمةُ لا تنضجُ إلّا     بالرَّأيِ والرَّأيِ الآخَرْ',
 'ضحكت «كلا» لأن الجواب بديهي: الفوضى لا تصنع حلاً أبداً، ثم أجابت بأن الحكمة الحقيقية تنضج فقط حين نحترم الرأي والرأي الآخر، وهذا هو مفتاح القصيدة وخلاصتها.',
 'ضحكت: تعبير عن أن الجواب واضح لا يحتاج تفكيراً. أجابتها: ردّت عليها.',
 'التكرار الفني: كرّر الشاعر عبارة «الحكمة لا تنضج إلا بالرأي والرأي الآخر» لتأكيد الفكرة المحورية وترسيخها.');

-- ============ قواعد اللغة: المصادر ============
INSERT INTO grammar_sections (lesson_id, title, category, rule_text, steps, notes, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'),
 'المصادر',
 'نحو وصرف',
 'المصدر اسمٌ من جنس الفعل يدلّ على حدثٍ مجرّدٍ من الزمن. فالفعل «عَمِلَ» يدل على حدث وقع في الماضي، لكن المصدر «عَمَلاً» يدل على الحدث ذاته دون ارتباطه بزمن معين. والمصدر يُشتقّ من الفعل أو يُشتقّ الفعل منه.',
 E'أحدد الفعل المطلوب استخراج مصدره.\nأبحث عن الاسم الذي يدل على الحدث نفسه دون زمن.\nأتأكد أن المصدر مجرد من الزمن: لا يدل على ماضٍ ولا حاضر ولا مستقبل.\nأضعه في جملة للتأكد من صحته.',
 'ينبغي للطالب أن يفرّق بين الفعل والمصدر: الفعل مرتبط بزمن (ماضٍ أو مضارع أو أمر)، أما المصدر فمجرد من الزمن تماماً. مثلاً: «قرأَ» فعل ماضٍ، لكن «قراءة» مصدر لا زمن له.',
 1);

INSERT INTO grammar_examples (grammar_section_id, sentence, analysis, order_index) VALUES
((SELECT id FROM grammar_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND title='المصادر'),
 'يعملُ الإنسانُ عملاً مفيداً.',
 'الفعل: يعمل (مضارع مرتبط بالزمن الحاضر). المصدر: عملاً (يدل على حدث العمل مجرداً من الزمن). فعله: عَمِلَ.', 1),
((SELECT id FROM grammar_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND title='المصادر'),
 'يدرّبُ الإنسانُ نفسَهُ على إتقانِ العملِ.',
 'الفعل: أتقنَ (ماضٍ رباعي). المصدر: إتقان (يدل على حدث الإتقان من غير زمن). وزنه: إفعال.', 2),
((SELECT id FROM grammar_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND title='المصادر'),
 'من واجبِ المؤسساتِ تقديمُ المساعدةِ.',
 'الفعل: قدَّمَ (ماضٍ مضعّف رباعي). المصدر: تقديم (يدل على حدث التقديم مجرداً من الزمن). وزنه: تفعيل.', 3),
((SELECT id FROM grammar_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND title='المصادر'),
 'صَدَقَ → صِدْق، رأى → رؤية، ذَهَبَ → ذَهاب، نامَ → نَوْم، قرأَ → قِراءة.',
 'هذه أمثلة على أفعال ثلاثية ومصادرها: لكل فعل مصدر يدل على الحدث ذاته دون زمن. ولا قاعدة واحدة لأوزان مصادر الثلاثي بل تُحفظ سماعاً.', 4),
((SELECT id FROM grammar_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND title='المصادر'),
 'أسْهَمَ → إسهام، أخْبَرَ → إخبار، أعْلَمَ → إعلام.',
 'هذه أفعال رباعية على وزن أفعَلَ، ومصادرها جميعها على وزن إفعال.', 5);

-- ============ الإملاء: همزة القطع ============
INSERT INTO dictation_sections (lesson_id, title, category, rule_text, notes, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'),
 'همزة القطع: مواضعها وقاعدتها',
 'إملاء',
 'تأتي همزةُ القطعِ في أوّلِ الحروفِ والأسماءِ والأفعالِ. وتُكتب وتُلفظ دائماً سواء جاءت في أول الكلام أم في وصله. ومن مواضعها: (1) الفعلان: الماضي الثلاثي المبدوء بهمزة ومصدره (أَخَذَ / أَخْذ)، والماضي الرباعي وأمره ومصدره (أَقبَلَ / أَقبِلْ / إقبال). (2) في جميع الحروف (إنَّ / أنَّ / إلى). (3) في جميع الأسماء (أساس / أمل / إخلاص) ما عدا الأسماء العشرة المسموعة بهمزة وصل.',
 'همزة القطع تُكتب فوق الألف إذا كانت مفتوحة (أَ) أو مضمومة (أُ)، وتحت الألف إذا كانت مكسورة (إِ). والفرق بينها وبين همزة الوصل: أنّ همزة القطع تبقى ثابتة في النطق عند الوصل، بينما همزة الوصل تسقط.',
 1);

INSERT INTO dictation_examples (dictation_section_id, label, sentence, explanation, order_index) VALUES
((SELECT id FROM dictation_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND title='همزة القطع: مواضعها وقاعدتها'),
 'فعل ماضٍ ثلاثي', 'أَخَذَ — أَكَلَ — أَمَرَ',
 'هذه أفعال ماضية ثلاثية بدأت بهمزة قطع مفتوحة، تُنطق وتُكتب في كل الأحوال.', 1),
((SELECT id FROM dictation_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND title='همزة القطع: مواضعها وقاعدتها'),
 'فعل ماضٍ رباعي', 'أَقْبَلَ — أَحَبَّ — أَخْلَصَ',
 'أفعال ماضية رباعية على وزن أَفْعَلَ، همزتها همزة قطع مفتوحة.', 2),
((SELECT id FROM dictation_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND title='همزة القطع: مواضعها وقاعدتها'),
 'مصدر رباعي', 'إقبال — إخلاص — إعلام — إسهام',
 'مصادر الأفعال الرباعية على وزن إفعال، همزتها همزة قطع مكسورة تُكتب تحت الألف.', 3),
((SELECT id FROM dictation_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND title='همزة القطع: مواضعها وقاعدتها'),
 'أسماء وحروف', 'أساس — أنَّ — إلى — أمل — إنَّ',
 'جميع الحروف وجميع الأسماء (عدا العشرة المسموعة) تبدأ بهمزة قطع.', 4),
((SELECT id FROM dictation_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND title='همزة القطع: مواضعها وقاعدتها'),
 'تطبيق من نص الإملاء', 'أَحَبَّ مازنٌ وطنَهُ وأَقبَلَ على الدفاعِ عنهُ بعلمِهِ وبكلِّ ما يستطيعُ من إمكاناتٍ.',
 'أحبَّ: همزة قطع مفتوحة (ماضٍ رباعي). أقبل: همزة قطع مفتوحة (ماضٍ رباعي). إمكانات: همزة قطع مكسورة (اسم).', 5);

-- ============ إعراب القصيدة كاملة ============
-- البيت 1
INSERT INTO irab_sentences (lesson_id, verse_id, sentence, source, note, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'),
 (SELECT id FROM verses WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=1),
 'يا عشاقَ الشمسِ تعالوا بالحُبِّ هنا كي نَتَحاوَرْ',
 'شعر', 'إعراب البيت الأول كاملاً', 1);

INSERT INTO irab_words (irab_sentence_id, word, irab, order_index) VALUES
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=1),
 'يا', 'حرف نداء مبني على السكون لا محل له من الإعراب.', 1),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=1),
 'عشاقَ', 'منادى منصوب وعلامة نصبه الفتحة الظاهرة على آخره، وهو مضاف.', 2),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=1),
 'الشمسِ', 'مضاف إليه مجرور وعلامة جره الكسرة الظاهرة على آخره.', 3),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=1),
 'تعالَوا', 'فعل أمر مبني على حذف النون لأنه من الأفعال الخمسة، وواو الجماعة ضمير متصل مبني في محل رفع فاعل، والألف فارقة.', 4),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=1),
 'بالحُبِّ', 'الباء حرف جر مبني على الكسر لا محل له من الإعراب، الحُبِّ اسم مجرور بالباء وعلامة جره الكسرة الظاهرة على آخره.', 5),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=1),
 'هنا', 'اسم إشارة للمكان مبني على السكون في محل نصب ظرف مكان.', 6),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=1),
 'كي', 'حرف مصدري ونصب مبني على السكون لا محل له من الإعراب.', 7),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=1),
 'نتحاوَرْ', 'فعل مضارع منصوب بـ«كي» وعلامة نصبه الفتحة الظاهرة على آخره (سُكّن للضرورة الشعرية)، والفاعل ضمير مستتر تقديره «نحن».', 8);

-- البيت 2
INSERT INTO irab_sentences (lesson_id, verse_id, sentence, source, note, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'),
 (SELECT id FROM verses WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=2),
 'سوريّةُ تاجُ مَحَبَّتِنا وبها نَتَباهى نَتَفاخَرْ',
 'شعر', 'إعراب البيت الثاني كاملاً', 2);

INSERT INTO irab_words (irab_sentence_id, word, irab, order_index) VALUES
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=2),
 'سوريّةُ', 'مبتدأ مرفوع وعلامة رفعه الضمة الظاهرة على آخره.', 1),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=2),
 'تاجُ', 'خبر مرفوع وعلامة رفعه الضمة الظاهرة على آخره، وهو مضاف.', 2),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=2),
 'محبّتِنا', 'مضاف إليه مجرور وعلامة جره الكسرة الظاهرة على آخره، و«نا» ضمير متصل مبني في محل جر مضاف إليه ثانٍ.', 3),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=2),
 'وبها', 'الواو حرف عطف، الباء حرف جر، «ها» ضمير متصل مبني في محل جر بحرف الجر.', 4),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=2),
 'نتباهى', 'فعل مضارع مرفوع وعلامة رفعه الضمة المقدرة على الألف منع من ظهورها التعذر، والفاعل ضمير مستتر تقديره «نحن».', 5),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=2),
 'نتفاخَرْ', 'فعل مضارع مرفوع وعلامة رفعه الضمة الظاهرة (سُكِّن للضرورة الشعرية)، والفاعل ضمير مستتر تقديره «نحن».', 6);

-- البيت 4 (البيت المحوري)
INSERT INTO irab_sentences (lesson_id, verse_id, sentence, source, note, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'),
 (SELECT id FROM verses WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=4),
 'فالحِكْمَةُ لا تَنْضُجُ إلّا بالرَّأيِ والرَّأيِ الآخَرْ',
 'شعر', 'إعراب البيت الرابع — البيت المحوري', 3);

INSERT INTO irab_words (irab_sentence_id, word, irab, order_index) VALUES
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=3),
 'فالحكمةُ', 'الفاء استئنافية حرف مبني لا محل له من الإعراب، الحكمةُ مبتدأ مرفوع وعلامة رفعه الضمة الظاهرة على آخره.', 1),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=3),
 'لا', 'حرف نفي مبني على السكون لا محل له من الإعراب.', 2),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=3),
 'تنضجُ', 'فعل مضارع مرفوع وعلامة رفعه الضمة الظاهرة على آخره، والفاعل ضمير مستتر تقديره «هي» يعود على الحكمة. والجملة الفعلية في محل رفع خبر المبتدأ.', 3),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=3),
 'إلّا', 'أداة استثناء (حصر) حرف مبني على السكون لا محل له من الإعراب.', 4),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=3),
 'بالرأيِ', 'الباء حرف جر مبني على الكسر، الرأيِ اسم مجرور بالباء وعلامة جره الكسرة الظاهرة على آخره.', 5),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=3),
 'والرأيِ', 'الواو حرف عطف مبني على الفتح، الرأيِ اسم معطوف مجرور وعلامة جره الكسرة الظاهرة على آخره.', 6),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=3),
 'الآخَرْ', 'نعت مجرور وعلامة جره الكسرة الظاهرة على آخره (سُكِّن للضرورة الشعرية).', 7);

-- البيت 7
INSERT INTO irab_sentences (lesson_id, verse_id, sentence, source, note, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'),
 (SELECT id FROM verses WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=7),
 'مِنْ حقّي أنْ أرفَعَ صوتي أنْ أحلمَ بالوطنِ الأمثَلْ',
 'شعر', 'إعراب البيت السابع كاملاً', 4);

INSERT INTO irab_words (irab_sentence_id, word, irab, order_index) VALUES
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=4),
 'مِنْ', 'حرف جر مبني على السكون لا محل له من الإعراب.', 1),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=4),
 'حقّي', 'اسم مجرور بـ«مِن» وعلامة جره الكسرة المقدرة منع من ظهورها اشتغال المحل بحركة المناسبة، وهو مضاف، والياء ضمير متصل مبني في محل جر مضاف إليه. وشبه الجملة في محل رفع خبر مقدم.', 2),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=4),
 'أنْ', 'حرف مصدري ونصب مبني على السكون لا محل له من الإعراب.', 3),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=4),
 'أرفعَ', 'فعل مضارع منصوب بـ«أنْ» وعلامة نصبه الفتحة الظاهرة على آخره، والفاعل ضمير مستتر تقديره «أنا». والمصدر المؤول «أن أرفع» في محل رفع مبتدأ مؤخر.', 4),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=4),
 'صوتي', 'مفعول به منصوب وعلامة نصبه الفتحة المقدرة منع من ظهورها اشتغال المحل بحركة المناسبة، وهو مضاف، والياء ضمير متصل مبني في محل جر مضاف إليه.', 5),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=4),
 'أحلمَ', 'فعل مضارع منصوب بـ«أنْ» وعلامة نصبه الفتحة الظاهرة على آخره، والفاعل ضمير مستتر تقديره «أنا».', 6),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=4),
 'بالوطنِ', 'الباء حرف جر، الوطنِ اسم مجرور بالباء وعلامة جره الكسرة الظاهرة على آخره.', 7),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=4),
 'الأمثلْ', 'نعت مجرور وعلامة جره الكسرة الظاهرة على آخره (سُكِّن للضرورة الشعرية).', 8);

-- البيت 9
INSERT INTO irab_sentences (lesson_id, verse_id, sentence, source, note, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'),
 (SELECT id FROM verses WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=9),
 'نعمٌ جاءَتْ تسألُ كلّا: الفوضى هلْ تصنعُ حلّاً',
 'شعر', 'إعراب البيت التاسع كاملاً', 5);

INSERT INTO irab_words (irab_sentence_id, word, irab, order_index) VALUES
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=5),
 'نعمٌ', 'مبتدأ مرفوع وعلامة رفعه الضمة الظاهرة على آخره (اسم عَلَم رمزي).', 1),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=5),
 'جاءَتْ', 'فعل ماضٍ مبني على الفتحة الظاهرة على آخره، والتاء تاء التأنيث الساكنة حرف مبني لا محل له من الإعراب، والفاعل ضمير مستتر تقديره «هي». والجملة الفعلية في محل رفع خبر المبتدأ.', 2),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=5),
 'تسألُ', 'فعل مضارع مرفوع وعلامة رفعه الضمة الظاهرة على آخره، والفاعل ضمير مستتر تقديره «هي». والجملة الفعلية في محل نصب حال.', 3),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=5),
 'كلّا', 'مفعول به منصوب وعلامة نصبه الفتحة المقدرة على الألف المقصورة (اسم عَلَم رمزي).', 4),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=5),
 'الفوضى', 'مبتدأ مرفوع وعلامة رفعه الضمة المقدرة على الألف المقصورة منع من ظهورها التعذر.', 5),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=5),
 'هلْ', 'حرف استفهام مبني على السكون لا محل له من الإعراب.', 6),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=5),
 'تصنعُ', 'فعل مضارع مرفوع وعلامة رفعه الضمة الظاهرة على آخره، والفاعل ضمير مستتر تقديره «هي» يعود على الفوضى. والجملة الفعلية في محل رفع خبر المبتدأ «الفوضى».', 7),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=5),
 'حلّاً', 'مفعول به منصوب وعلامة نصبه الفتحة الظاهرة على آخره.', 8);

-- ============ التمارين ============
-- تمرين 1: الفهم القرائي
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'),
 'الفهم القرائي والاستنتاج', 'قراءة وفهم',
 'أجب عن الأسئلة التالية بالاستعانة بالقصيدة، ثم اضغط «إظهار الجواب» للتحقق.', 1);

INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=1),
 'جمع كلمة (تاج):', 'تيجان.', 1),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=1),
 'جمع كلمة (الرأي):', 'الآراء.', 2),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=1),
 'ضد كلمة (نتخاصم):', 'نتصالح / نتسامح.', 3),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=1),
 'ضد كلمة (الفوضى):', 'النظام.', 4),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=1),
 'أبيّن الفرق في معنى كلمة (تنضج) في الجملتين: «فالحكمة تنضج بالرأي وبالرأي الآخر» و«ثمرة التين تنضج في فصل الصيف».', 'في الجملة الأولى: تنضج بمعنى تكتمل وتصبح صحيحة ناضجة (معنى مجازي). في الجملة الثانية: تنضج بمعنى تطيب ويكتمل نموّها وتصبح صالحة للأكل (معنى حقيقي).', 5),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=1),
 'المقصود بالتركيب (أرفع صوتي):', 'أعبّر عن رأيي بحرية واحترام (وليس الصراخ أو المخاصمة).', 6),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=1),
 'أرتّب الفِكَر وفق ورودها في النص: (الحكمة تنمو بتعدد الآراء) — (كل حق يقابله واجب) — (بالحوار الإيجابي نصنع مستقبل وطننا).', 'الترتيب الصحيح: 1) الحكمة تنمو بتعدد الآراء. 2) كل حق يقابله واجب. 3) بالحوار الإيجابي نصنع مستقبل وطننا.', 7),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=1),
 'في رأيك، ما سبب تكرار الشاعر عبارة «الحكمة لا تنضج إلا بالرأي وبالرأي الآخر»؟', 'كرّرها لأنها الفكرة المحورية في القصيدة، فأراد ترسيخها في ذهن القارئ وتأكيد أهميتها.', 8),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=1),
 'شبّه الشاعر سورية بالتاج، أشبّهها أنا بـ:', 'يمكن تشبيهها بالنجمة المضيئة التي تنير حياتنا، أو بالقلب الذي ينبض بالحب لكل أبنائها.', 9),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=1),
 'لو كانت الحكمة مشاركة في الحوار، أكتب ما يمكن أن تُخبرنا به.', 'يمكن أن تقول الحكمة: أنا لا أُولد في عقل واحد، بل أحتاج إلى عقول كثيرة تتحاور وتتشارك وتستمع إلى بعضها لأكبر وأنضج وأثمر.', 10);

-- تمرين 2: القواعد — المصادر
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'),
 'المصادر: تطبيقات وتمارين', 'قواعد اللغة',
 'طبّق قاعدة المصادر على الأمثلة الآتية.', 2);

INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=2),
 'أذكر فعل كل من المصادر الآتية: نوم — قراءة — اعتماد — إعلام.', 'نوم ← نامَ. قراءة ← قرأَ. اعتماد ← اعتمدَ. إعلام ← أعلَمَ.', 1),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=2),
 'أذكر مصدر كل من الأفعال الآتية: أسهمَ — أخبرَ — زرعَ — حصدَ.', 'أسهمَ ← إسهام. أخبرَ ← إخبار. زرعَ ← زراعة / زَرْع. حصدَ ← حَصاد / حَصْد.', 2),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=2),
 'ألوّن كل فعل ومصدره: صَدَقَ / صِدْق — رأى / رُؤْية — ذَهَبَ / ذَهاب — اشتَرَكَ / اشتِراك — انتَشَرَ / انتِشار.', 'صَدَقَ ← صِدْق (ثلاثي). رأى ← رُؤْية (ثلاثي). ذَهَبَ ← ذَهاب (ثلاثي). اشتَرَكَ ← اشتِراك (خماسي). انتَشَرَ ← انتِشار (خماسي).', 3),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=2),
 'أكتب فقرة من خمس عشرة كلمة أصف فيها مهنة أفضّلها مستعملاً المصادر في كتابتي.', 'مثال: أحبّ مهنة التعليم لأنها تقوم على الإخلاص والصبر والعطاء، وفيها إسهام في بناء المستقبل وتطوير العقول.', 4);

-- تمرين 3: الإملاء — همزة القطع
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other'),
 'همزة القطع: تطبيقات', 'إملاء',
 'طبّق قاعدة همزة القطع على الكلمات والجمل الآتية.', 3);

INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=3),
 'أضع في الفراغات كلمات مناسبة تبدأ بهمزة قطع: ............ الربيعُ بأزهاره الملونة. ............ التلميذُ من زميله كتاباً. كُنْ صاحبَ ............ قوية لتحقق أهدافك.', 'أقبلَ الربيعُ بأزهاره الملونة. استعارَ... (لا تبدأ بهمزة قطع!) الصواب: أخذَ التلميذُ من زميله كتاباً. كُنْ صاحبَ إرادةٍ قوية لتحقق أهدافك.', 1),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=3),
 'أقرأ الفقرة ثم أستخرج كلمات بهمزة قطع: «يُحبُّ الفتى وطنَهُ، وما زالَ إخلاصُهُ في العملِ دليلاً على تلك المحبة، فكانَ يذهبُ إلى عمله مبكراً، وكثيراً ما أبى مغادرةَ موقعِ العمل...»', 'الكلمات التي تحوي همزة قطع: إخلاصُهُ (مصدر رباعي)، إلى (حرف)، أبى (فعل ماضٍ ثلاثي)، أعمال (اسم).', 2),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=3),
 'أُنشئ ثلاث جمل في كل منها همزة قطع.', 'أحبُّ وطني سوريا حباً كبيراً. إنَّ الإخلاصَ أساسُ النجاح. أقبلَ الطلابُ على العلمِ بإصرارٍ وعزيمة.', 3),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-opinion-and-other') AND order_index=3),
 'أكتب فقرة من سطرين أعبّر فيها عن انتمائي إلى أرضي مستعملاً همزة القطع.', 'أحبُّ أرضي وأعتزُّ بتاريخها العريق، وأسعى إلى إعلاء شأنها بالعلم والإخلاص، فإنَّ الوطنَ أمانةٌ في أعناقنا نحميها ونرعاها.', 4);

COMMIT;
