-- =====================================================================
-- A) تمارين إضافية للدرس الثاني «بالرأي والرأي الآخر» (الخط + التعبير + ألعب وأتعلم)
-- B) الدرس الثالث «لغتي» — قصيدة حليم دموس — كامل
-- =====================================================================
BEGIN;

-- ==================== A: تمارين إضافية للدرس 2 ====================

-- تمرين 4: التعبير الكتابي (إضافة تراكيب + حوار الظل والعشب)
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
(14, 'التعبير الكتابي: إضافة تراكيب وحوار', 'أعبّر كتابياً',
 'أقرأ حوار الظل والعشب ثم أنفّذ المهام التالية.', 4);

INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=14 AND order_index=4),
 'في رأيك: بماذا سيجيب العشبُ الظلَّ؟',
 'قد يجيب العشب: أنا أعلم أنك لا تقصد إزعاجي، لكنني أحتاج إلى الشمس كي أنمو وأخضرّ، فلنتعاون معاً: أنتَ تظلّلني في الحرّ الشديد، وأنا أزيّن الأرض تحتك بجمالي الأخضر.', 1),
((SELECT id FROM exercises WHERE lesson_id=14 AND order_index=4),
 'لو كنتَ مكانَ العصفور الذي يستمع لهذا الحوار، ماذا سيكون رأيك؟',
 'سأقول لهما: كلاكما مهمّ ومفيد، فالظلّ يحمي والعشب يجمّل، والطبيعة تحتاج إليكما معاً، فلا داعي للخصام بل تعاونا لتكون الحديقة أجمل.', 2),
((SELECT id FROM exercises WHERE lesson_id=14 AND order_index=4),
 'أضيف حواراً لشخصية جديدة أقترحها ثم أعيد كتابة الحوار.',
 'مثلاً: تدخّلت الشمس وقالت: أنا مَن يُحرّك الظلّ ومَن يُنمّي العشب، فلولاي ما كان لأيّ منكما وجود، فاشكرا بعضكما بدل أن تتعاتبا!', 3),
((SELECT id FROM exercises WHERE lesson_id=14 AND order_index=4),
 'أتأمل الصورة ثم أكتب حواراً بين الأخ وأخته الصغيرة حول دعوة أصدقائهما لزيارة الحديقة.',
 'الأخ: ما رأيكِ لو ندعو أصدقاءنا إلى الحديقة غداً؟ الأخت: فكرة رائعة! سنلعب على الأرجوحة ونتسابق بين الأشجار. الأخ: وأنا سأحضر الكرة والماء. الأخت: وأنا سأخبر ماما لتحضر لنا وجبة لذيذة نتشاركها جميعاً.', 4);

-- تمرين 5: ألعب وأتعلم — المصادر
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
(14, 'ألعب وأتعلم: المصادر والأفعال', 'لعبة لغوية',
 'أضيف حروفاً لتكوين مصادر، وأشطب حروفاً من مصادر لتصبح أفعالاً.', 5);

INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=14 AND order_index=5),
 'أضيف إلى الكلمات الآتية ما يناسبها من الأحرف (و – ة – ا) لتصبح مصادر: كتب — ذهب — صعد — سبح — جلس.',
 'كتب ← كتابة. ذهب ← ذهاب. صعد ← صعود. سبح ← سباحة. جلس ← جلوس.', 1),
((SELECT id FROM exercises WHERE lesson_id=14 AND order_index=5),
 'أشطب من المصادر الآتية أحرفاً لتصبح أفعالاً: وجود — لعباً — زخرفة — علماً.',
 'وجود ← وَجَدَ. لعباً ← لَعِبَ. زخرفة ← زَخْرَفَ. علماً ← عَلِمَ.', 2),
((SELECT id FROM exercises WHERE lesson_id=14 AND order_index=5),
 'أكتب بمساعدة أسرتي جملاً أوضّح فيها بعض قواعد السلامة والأمان في أثناء زيارة أماكن خاصة (مسبح — مناطق مرتفعة...).',
 'يجب الحذرُ عند السباحةِ في المسبح والالتزامُ بتعليماتِ المُنقذ. ومن الواجبِ تجنّبُ الاقترابِ من حافّةِ المناطقِ المرتفعةِ حفاظاً على سلامتنا.', 3);


-- ==================== B: الدرس الثالث «لغتي» ====================

-- تحقق من عدم وجود الدرس
DO $$
BEGIN
  IF EXISTS (SELECT 1 FROM lessons WHERE slug = 'grade-5-s1-my-language') THEN
    RAISE EXCEPTION 'الدرس موجود مسبقاً';
  END IF;
END $$;

INSERT INTO lessons (unit_id, semester_id, slug, title, subtitle, order_index, is_poem, lesson_type, intro, objectives, focus_grammar, focus_dictation, published)
VALUES (
  4, 1,
  'grade-5-s1-my-language',
  'لغتي',
  'قصيدة وطنية يفتخر فيها الشاعر حليم دموس باللغة العربية ويبيّن دورها في توحيد الأمة وربط أبنائها.',
  3,
  true,
  'شعر',
  'في هذه القصيدة يتحدث الشاعر حليم دموس عن عظمة اللغة العربية ومكانتها الرفيعة بين اللغات، ويبيّن أنها رابطة تؤلّف بين أبنائها مهما تباعدت الديار، ويدعو إلى الحفاظ عليها والاعتزاز بها لأنها إرث حضاري يجمعنا.',
  E'أن يقرأ الطالب القصيدة قراءةً جهريةً سليمة مراعياً التلوين الصوتي المناسب.\nأن يشرح أبيات القصيدة بيتاً بيتاً بأسلوبه الخاص.\nأن يستنتج الأفكار الرئيسة والقيم الوطنية في القصيدة.\nأن يتعرف أركان الجملة الفعلية: الفعل والفاعل والمفعول به.\nأن يتعرف همزة الوصل ومواضعها ويميزها عن همزة القطع.\nأن يعرب كلمات من أبيات القصيدة إعراباً كاملاً دقيقاً.',
  'أركان الجملة الفعلية: الفعل والفاعل والمفعول به.',
  'همزة الوصل: مواضعها في أمر الثلاثي وماضي الخماسي والسداسي وأمرهما ومصدرهما وفي أسماء مسموعة.',
  true
);

-- ============ المفردات ============
INSERT INTO vocab_items (lesson_id, word, meaning, example, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'), 'مداد', 'سائل يُكتب به، وهو الحبر.', 'كسّرتُ أقلامي وعففتُ مدادي حزناً على لغتي.', 1),
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'), 'عفّ', 'امتنع عن الشيء وتركه.', 'عفّ القلمُ عن الكتابة حين غابت العربية.', 2),
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'), 'المنى', 'جمع مُنية، وهي الأمنية والحلم.', 'اللغة العربية أمّ اللغات وهي المنى.', 3),
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'), 'برداً على الأكباد', 'راحة وسكينة للنفوس والقلوب.', 'وقعُ اللغة العربية على أسماعنا بردٌ على الأكباد.', 4),
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'), 'ناطق بالضاد', 'متحدث باللغة العربية (لأنها لغة الضاد).', 'فهي الرجاء لناطقٍ بالضاد.', 5),
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'), 'تؤلّف', 'تجمع وتوحّد.', 'ستظلّ اللغة رابطةً تؤلّف بيننا.', 6),
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'), 'يضيره', 'يضرّه ويؤذيه.', 'تقاربُ الأرواح ليس يضيره تباعدُ الأجساد.', 7),
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'), 'الأنام', 'الناس والخلق.', 'أنا كيف سرتُ أرى الأنامَ أحبّتي.', 8),
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'), 'أنجد', 'جمع نَجْد، وهو المرتفع من الأرض.', 'الشمس تهدي الشعاعَ لأنجدٍ ووهاد.', 9),
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'), 'وهاد', 'جمع وَهْدة، وهو المنخفض من الأرض.', 'النور يصل إلى الأنجد والوهاد دون تمييز.', 10);

-- ============ أبيات القصيدة وشرحها ============
INSERT INTO verses (lesson_id, order_index, verse_text, explanation, glossary, imagery) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'), 1,
 'لو لم تكنْ أمُّ اللغاتِ هيَ المُنى     لكسَّرْتُ أقلامي وعِفْتُ مِدادي',
 'يقول الشاعر: لولا أن اللغة العربية هي أعظم اللغات وأجملها وهي حلمي وأمنيتي، لتركت الكتابة وكسّرت أقلامي وامتنعت عن استعمال الحبر.',
 'أم اللغات: أعظمها وأصلها. المنى: الأمنية والحلم. عفت: امتنعت وتركت. مدادي: حبري.',
 'كناية: كسر الأقلام وترك المداد كناية عن التوقف الكامل عن الكتابة والتعبير.'),

((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'), 2,
 'لغةٌ إذا وقعَتْ على أسماعِنا     كانتْ لنا بَرْداً على الأكبادِ',
 'يصف الشاعر أثر اللغة العربية حين نسمعها: إنها تُشعرنا بالراحة والسكينة، كأنها ماء بارد يُطفئ حرارة القلوب ويُريحها.',
 'وقعت على أسماعنا: سمعناها. برداً على الأكباد: راحة وطمأنينة للنفوس.',
 'تشبيه بليغ: شبّه أثر اللغة العربية على النفس بالبرد الذي يُريح الأكباد الحارّة المتعبة.'),

((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'), 3,
 'ستظلُّ رابطةً تُؤلِّفُ بيننا     فهيَ الرَّجاءُ لناطقٍ بالضّادِ',
 'يؤكد الشاعر أن اللغة العربية ستبقى الرابطة التي تجمع بين أبناء الأمة وتوحّدهم، وهي الأمل لكل من ينتمي إلى هذه اللغة.',
 'رابطة: وسيلة ربط وتوحيد. تؤلّف: تجمع وتوحّد. الرجاء: الأمل. ناطق بالضاد: متحدث بالعربية.',
 'استعارة مكنية: شبّه اللغة بحبل يربط الناس ببعضهم، ليدل على قوة تأثيرها في توحيد الأمة.'),

((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'), 4,
 'وتقارُبُ الأرواحِ ليسَ يَضيرُهُ     بينَ الديارِ تباعُدُ الأجسادِ',
 'يقول الشاعر: إن تقارب القلوب والأرواح لا يتأثر ببُعد المسافات بين الناس؛ فحتى لو تفرّقت الأجساد في بلاد مختلفة، تبقى الروابط الروحية قوية بفضل اللغة المشتركة.',
 'تقارب الأرواح: التآلف والمحبة القلبية. يضيره: يضرّه. تباعد الأجساد: البُعد الجغرافي.',
 'مقابلة بلاغية بين تقارب الأرواح وتباعد الأجساد، تبرز فكرة أن الروح أقوى من المسافة.'),

((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'), 5,
 'أفما رأيتَ الشمسَ وهيَ بعيدةٌ     تُهدي الشُّعاعَ لأنجُدٍ ووِهادِ؟',
 'يستدل الشاعر بمثال من الطبيعة: الشمس بعيدة عنّا لكنها تُرسل نورها وشعاعها إلى كل مكان مرتفعاً كان أم منخفضاً. وكذلك اللغة العربية تصل إلى أبنائها أينما كانوا.',
 'أنجد: المرتفعات من الأرض. وهاد: المنخفضات من الأرض. تهدي الشعاع: ترسل النور.',
 'تشبيه ضمني: شبّه اللغة العربية بالشمس التي لا يمنعها البُعد من إيصال نورها إلى الجميع.'),

((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'), 6,
 'أنا كيفَ سِرْتُ أرى الأنامَ أحبَّتي     والقومَ قومي والبلادَ بلادي',
 'يقول الشاعر: أينما ذهبت وسرت أجد الناس الناطقين بالعربية إخوةً لي وأحبّاء، وأرى بلادهم بلادي وقومهم قومي، لأن اللغة المشتركة تجعلنا أسرة واحدة.',
 'الأنام: الناس والبشر. أحبّتي: أحبائي. القوم: الجماعة.',
 'المعنى الإنساني العميق: اللغة المشتركة تمحو الحدود وتجعل كل ناطقٍ بها أخاً لك أينما كنت.');

-- ============ كتل الشرح ============
INSERT INTO explanation_blocks (lesson_id, kind, title, body, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'), 'heading', 'الفكرة العامة للقصيدة', '', 1),
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'), 'paragraph', '', 'يفتخر الشاعر حليم دموس باللغة العربية ويعتبرها أمّ اللغات وأجملها، ويبيّن أنها رابطة روحية تجمع أبناءها مهما تباعدت الديار والمسافات، كما أن الشمس ترسل نورها إلى كل مكان رغم بُعدها.', 2),
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'), 'heading', 'الأفكار الجزئية', '', 3),
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'), 'list', 'أفكار القصيدة بالترتيب', E'أهمية اللغة العربية بالنسبة إلى الشاعر: لولاها لترك الكتابة.\nأثر اللغة العربية على النفوس: بردٌ على الأكباد.\nمكانة اللغة ودورها في توحيد الأمة وربط أبنائها.\nتقارب الأرواح لا يتأثر بتباعد الأجساد.\nتشبيه اللغة بالشمس التي تصل أنوارها إلى كل مكان.\nاجتماع أبناء اللغة العربية على محبتها أينما كانوا.', 4),
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'), 'note', 'قيم نتعلمها', 'القصيدة تعلّمنا: الاعتزاز بلغتنا العربية، والحفاظ عليها لأنها هويتنا وإرثنا، وأن اللغة المشتركة توحّد القلوب وتتجاوز حدود الجغرافيا.', 5),
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'), 'paragraph', 'الشاعر حليم دموس', 'حليم دموس شاعر لبناني (1888–1957) من شعراء المهجر والنهضة العربية، عُرف بحبّه الشديد للغة العربية ودفاعه عنها في أشعاره ومقالاته.', 6);

-- ============ قواعد اللغة: أركان الجملة الفعلية ============
INSERT INTO grammar_sections (lesson_id, title, category, rule_text, steps, notes, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'),
 'أركان الجملة الفعلية: الفعل والفاعل والمفعول به',
 'نحو',
 'تتألف الجملة الفعلية من فعلٍ وفاعلٍ، أو من فعلٍ وفاعلٍ ومفعولٍ به. الفعل هو ما دلّ على حدث مقترن بزمن. والفاعل هو مَن قام بالفعل ويكون مرفوعاً دائماً. والمفعول به هو مَن وقع عليه الفعل ويكون منصوباً دائماً.',
 E'أحدد الجملة الفعلية (التي تبدأ بفعل).\nأبحث عن الفعل: ما الحدث الذي وقع؟\nأسأل: مَن قام بالفعل؟ → هذا هو الفاعل (مرفوع).\nأسأل: ما الذي وقع عليه الفعل؟ → هذا هو المفعول به (منصوب) إن وُجد.',
 'ليست كل جملة فعلية تحتوي على مفعول به؛ فبعض الأفعال لازمة لا تحتاج مفعولاً مثل: «نامَ الطفلُ» (فعل + فاعل فقط). والمفعول به يأتي مع الأفعال المتعدية مثل: «قرأَ التلميذُ الدرسَ».',
 1);

INSERT INTO grammar_examples (grammar_section_id, sentence, analysis, order_index) VALUES
((SELECT id FROM grammar_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') LIMIT 1),
 'تنقلُ اللغةُ آثارَ الشعوبِ.',
 'تنقلُ: فعل مضارع مرفوع وعلامة رفعه الضمة الظاهرة على آخره. اللغةُ: فاعل مرفوع وعلامة رفعه الضمة الظاهرة على آخره. آثارَ: مفعول به منصوب وعلامة نصبه الفتحة الظاهرة على آخره وهو مضاف. الشعوبِ: مضاف إليه مجرور وعلامة جره الكسرة الظاهرة على آخره.', 1),
((SELECT id FROM grammar_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') LIMIT 1),
 'أحبَّ التلاميذُ اللغةَ العربيةَ.',
 'أحبَّ: فعل ماضٍ مبني على الفتحة الظاهرة على آخره. التلاميذُ: فاعل مرفوع وعلامة رفعه الضمة الظاهرة على آخره. اللغةَ: مفعول به منصوب وعلامة نصبه الفتحة الظاهرة على آخره. العربيةَ: نعت منصوب وعلامة نصبه الفتحة الظاهرة على آخره.', 2),
((SELECT id FROM grammar_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') LIMIT 1),
 'يقدّرُ العلماءُ أهميةَ اللغةِ.',
 'يقدّرُ: فعل مضارع مرفوع وعلامة رفعه الضمة الظاهرة على آخره. العلماءُ: فاعل مرفوع وعلامة رفعه الضمة الظاهرة على آخره. أهميةَ: مفعول به منصوب وعلامة نصبه الفتحة الظاهرة على آخره وهو مضاف. اللغةِ: مضاف إليه مجرور وعلامة جره الكسرة الظاهرة على آخره.', 3),
((SELECT id FROM grammar_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') LIMIT 1),
 'تحدّثَ سميرٌ في الإذاعةِ المدرسيةِ.',
 'تحدّثَ: فعل ماضٍ مبني على الفتحة الظاهرة على آخره. سميرٌ: فاعل مرفوع وعلامة رفعه الضمة الظاهرة على آخره (تنوين ضم). في: حرف جر. الإذاعةِ: اسم مجرور بـ«في» وعلامة جره الكسرة الظاهرة على آخره. المدرسيةِ: نعت مجرور وعلامة جره الكسرة الظاهرة على آخره. (الجملة بلا مفعول به لأن الفعل لازم).', 4);

-- ============ الإملاء: همزة الوصل ============
INSERT INTO dictation_sections (lesson_id, title, category, rule_text, notes, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'),
 'همزة الوصل: مواضعها وقاعدتها',
 'إملاء',
 'تقع همزةُ الوصلِ في: (1) أمرِ الفعلِ الثلاثيّ (اكتُبْ، اجلِسْ، اعلَمْ). (2) ماضي الفعل الخماسي والسداسي وأمرهما ومصدرهما (ارتفعَ، ارتفِعْ، ارتفاع / استعمَلَ، استعمِلْ، استعمال). (3) في أسماء مسموعة محددة: ابن، ابنة، امرؤ، امرأة، اثنان، اثنتان، اسم.',
 'همزة الوصل تُكتب ألفاً بلا رسم همزة فوقها أو تحتها، وتُنطق عند الابتداء بها لكنها تسقط في النطق عند الوصل بما قبلها. أما همزة القطع فتبقى ثابتة في كل الأحوال.',
 1);

INSERT INTO dictation_examples (dictation_section_id, label, sentence, explanation, order_index) VALUES
((SELECT id FROM dictation_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') LIMIT 1),
 'أمر الفعل الثلاثي', 'اكتُبْ — اجلِسْ — اعلَمْ — ادرُسْ',
 'أفعال أمر من أفعال ثلاثية (كَتَبَ، جَلَسَ، عَلِمَ، دَرَسَ)، تبدأ بهمزة وصل تسقط عند الوصل.', 1),
((SELECT id FROM dictation_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') LIMIT 1),
 'ماضٍ خماسي وسداسي', 'ارتفعَ — انطلقَ — استعملَ — استخرجَ',
 'أفعال ماضية خماسية وسداسية تبدأ بهمزة وصل، وكذلك أمرها (ارتفِعْ، استعمِلْ) ومصدرها (ارتفاع، استعمال).', 2),
((SELECT id FROM dictation_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') LIMIT 1),
 'أسماء مسموعة', 'ابن — ابنة — امرؤ — امرأة — اثنان — اثنتان — اسم',
 'هذه أسماء محددة مسموعة تبدأ بهمزة وصل، وهي تُحفظ ولا تُقاس عليها.', 3),
((SELECT id FROM dictation_sections WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') LIMIT 1),
 'تطبيق من فقرة الإملاء', 'استمعْ إلى نصائحِ معلّمِكَ استماعاً دقيقاً، وانتبهْ إلى توجيهاتِهِ.',
 'استمعْ: فعل أمر من السداسي (استمعَ)، همزته همزة وصل. استماعاً: مصدر سداسي، همزته همزة وصل. انتبهْ: فعل أمر من الخماسي (انتبهَ)، همزته همزة وصل.', 4);

-- ============ إعراب القصيدة كاملة ============
-- البيت 1
INSERT INTO irab_sentences (lesson_id, verse_id, sentence, source, note, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'),
 (SELECT id FROM verses WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=1),
 'لو لم تكنْ أمُّ اللغاتِ هيَ المُنى لكسَّرْتُ أقلامي وعِفْتُ مِدادي',
 'شعر', 'إعراب البيت الأول كاملاً', 1);

INSERT INTO irab_words (irab_sentence_id, word, irab, order_index) VALUES
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=1),
 'لو', 'حرف شرط غير جازم (حرف امتناع لامتناع) مبني على السكون لا محل له من الإعراب.', 1),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=1),
 'لم', 'حرف نفي وجزم مبني على السكون لا محل له من الإعراب.', 2),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=1),
 'تكنْ', 'فعل مضارع ناقص مجزوم بـ«لم» وعلامة جزمه السكون.', 3),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=1),
 'أمُّ', 'اسم «تكن» مرفوع وعلامة رفعه الضمة الظاهرة على آخره، وهو مضاف.', 4),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=1),
 'اللغاتِ', 'مضاف إليه مجرور وعلامة جره الكسرة الظاهرة على آخره.', 5),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=1),
 'هيَ', 'ضمير فصل (عماد) مبني على الفتح لا محل له من الإعراب.', 6),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=1),
 'المُنى', 'خبر «تكن» منصوب وعلامة نصبه الفتحة المقدرة على الألف المقصورة منع من ظهورها التعذر.', 7),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=1),
 'لكسّرْتُ', 'اللام واقعة في جواب «لو» حرف مبني لا محل له من الإعراب. كسّرْتُ: فعل ماضٍ مبني على السكون لاتصاله بتاء المتكلم، والتاء ضمير متصل مبني في محل رفع فاعل.', 8),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=1),
 'أقلامي', 'مفعول به منصوب وعلامة نصبه الفتحة المقدرة منع من ظهورها اشتغال المحل بحركة المناسبة، وهو مضاف، والياء ضمير متصل مبني في محل جر مضاف إليه.', 9),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=1),
 'وعِفْتُ', 'الواو حرف عطف. عِفْتُ: فعل ماضٍ مبني على السكون لاتصاله بتاء المتكلم، والتاء ضمير متصل مبني في محل رفع فاعل.', 10),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=1),
 'مِدادي', 'مفعول به منصوب وعلامة نصبه الفتحة المقدرة، وهو مضاف، والياء ضمير متصل مبني في محل جر مضاف إليه.', 11);

-- البيت 3
INSERT INTO irab_sentences (lesson_id, verse_id, sentence, source, note, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'),
 (SELECT id FROM verses WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=3),
 'ستظلُّ رابطةً تُؤلِّفُ بيننا فهيَ الرَّجاءُ لناطقٍ بالضّادِ',
 'شعر', 'إعراب البيت الثالث كاملاً', 2);

INSERT INTO irab_words (irab_sentence_id, word, irab, order_index) VALUES
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=2),
 'ستظلُّ', 'السين حرف تنفيس (استقبال) مبني لا محل له من الإعراب. تظلُّ: فعل مضارع ناقص مرفوع وعلامة رفعه الضمة الظاهرة على آخره، واسمه ضمير مستتر تقديره «هي» يعود على اللغة.', 1),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=2),
 'رابطةً', 'خبر «تظلّ» منصوب وعلامة نصبه الفتحة الظاهرة على آخره.', 2),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=2),
 'تؤلِّفُ', 'فعل مضارع مرفوع وعلامة رفعه الضمة الظاهرة على آخره، والفاعل ضمير مستتر تقديره «هي». والجملة الفعلية في محل نصب نعت لـ«رابطة».', 3),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=2),
 'بيننا', 'ظرف مكان منصوب وعلامة نصبه الفتحة الظاهرة على آخره، وهو مضاف، و«نا» ضمير متصل مبني في محل جر مضاف إليه.', 4),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=2),
 'فهيَ', 'الفاء استئنافية حرف مبني لا محل له من الإعراب. هي: ضمير منفصل مبني في محل رفع مبتدأ.', 5),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=2),
 'الرجاءُ', 'خبر مرفوع وعلامة رفعه الضمة الظاهرة على آخره.', 6),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=2),
 'لناطقٍ', 'اللام حرف جر مبني على الكسر. ناطقٍ: اسم مجرور باللام وعلامة جره الكسرة الظاهرة على آخره (تنوين كسر).', 7),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=2),
 'بالضادِ', 'الباء حرف جر مبني على الكسر. الضادِ: اسم مجرور بالباء وعلامة جره الكسرة الظاهرة على آخره.', 8);

-- البيت 6
INSERT INTO irab_sentences (lesson_id, verse_id, sentence, source, note, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'),
 (SELECT id FROM verses WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=6),
 'أنا كيفَ سِرْتُ أرى الأنامَ أحبَّتي والقومَ قومي والبلادَ بلادي',
 'شعر', 'إعراب البيت السادس كاملاً', 3);

INSERT INTO irab_words (irab_sentence_id, word, irab, order_index) VALUES
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=3),
 'أنا', 'ضمير منفصل مبني على السكون في محل رفع مبتدأ.', 1),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=3),
 'كيفَ', 'اسم استفهام مبني على الفتح في محل نصب حال.', 2),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=3),
 'سِرْتُ', 'فعل ماضٍ مبني على السكون لاتصاله بتاء المتكلم، والتاء ضمير متصل مبني في محل رفع فاعل. والجملة الفعلية في محل رفع خبر المبتدأ «أنا».', 3),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=3),
 'أرى', 'فعل مضارع مرفوع وعلامة رفعه الضمة المقدرة على الألف المقصورة منع من ظهورها التعذر، والفاعل ضمير مستتر تقديره «أنا».', 4),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=3),
 'الأنامَ', 'مفعول به أول منصوب وعلامة نصبه الفتحة الظاهرة على آخره.', 5),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=3),
 'أحبَّتي', 'مفعول به ثانٍ منصوب وعلامة نصبه الفتحة المقدرة منع من ظهورها اشتغال المحل بحركة المناسبة، وهو مضاف، والياء ضمير متصل مبني في محل جر مضاف إليه.', 6),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=3),
 'والقومَ', 'الواو حرف عطف. القومَ: مفعول به منصوب وعلامة نصبه الفتحة الظاهرة على آخره (معطوف على الأنام في المعنى).', 7),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=3),
 'قومي', 'خبر لمبتدأ محذوف تقديره «هم» مرفوع وعلامة رفعه الضمة المقدرة، وهو مضاف، والياء ضمير متصل في محل جر مضاف إليه.', 8),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=3),
 'والبلادَ', 'الواو حرف عطف. البلادَ: معطوف على «القوم» منصوب وعلامة نصبه الفتحة الظاهرة على آخره.', 9),
((SELECT id FROM irab_sentences WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=3),
 'بلادي', 'خبر لمبتدأ محذوف مرفوع وعلامة رفعه الضمة المقدرة، وهو مضاف، والياء ضمير متصل في محل جر مضاف إليه.', 10);

-- ============ التمارين ============
-- تمرين 1: الفهم القرائي
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'),
 'الفهم القرائي والاستنتاج', 'قراءة وفهم',
 'أجب عن الأسئلة بالاستعانة بالقصيدة.', 1);

INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=1),
 'أكتب من النص ثلاث كلمات تدل على المكان.',
 'الديار — أنجد — وهاد — البلاد.', 1),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=1),
 'معنى كلّ من: عِفْتُ ............، ناطق بالضاد ...............',
 'عفتُ: امتنعت وتركت. ناطق بالضاد: متحدث باللغة العربية.', 2),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=1),
 'مفرد كلّ من: أسماع ..............، أجساد ...............',
 'أسماع: سَمْع. أجساد: جَسَد.', 3),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=1),
 'أبيّن أثر اللغة في أبنائها مما ورد في البيت الثاني.',
 'اللغة العربية حين تقع على أسماعنا تكون لنا برداً على الأكباد، أي تُريح نفوسنا وتُسكّن قلوبنا وتُشعرنا بالطمأنينة والفخر.', 4),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=1),
 'أستخرج من البيتين الرابع والخامس كلمات متضادة.',
 'تقارب ≠ تباعد. أنجد (مرتفعات) ≠ وهاد (منخفضات). بعيدة ≠ قريبة (مفهومة ضمنياً).', 5),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=1),
 'أكمل المخطط: الفكرة العامة ← فكرة رئيسة 1 ← فكرة رئيسة 2.',
 'الفكرة العامة: الاعتزاز باللغة العربية ودورها في توحيد الأمة. فكرة رئيسة 1: مكانة اللغة ودورها في توحيد الأمة. فكرة رئيسة 2: تقارب الأرواح لا يتأثر بتباعد الأجساد.', 6),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=1),
 'أصل العبارة بما يناسبها: «كانت لنا برداً على الأكباد» — «رأيتَ الشمسَ وهي بعيدةٌ».',
 '«كانت لنا برداً على الأكباد» ← حقيقة (أثر حقيقي للغة على النفس). «رأيتَ الشمسَ وهي بعيدةٌ» ← خيال (تشبيه اللغة بالشمس البعيدة التي يصل نورها).', 7),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=1),
 'شبّه الشاعر اللغة بالرابطة، أشبّهها أنا بـ:',
 'يمكن تشبيهها بالنبع الصافي الذي يروي عطش كل أبنائها، أو بالجسر الذي يربط بين القلوب المتباعدة.', 8);

-- تمرين 2: القواعد — أركان الجملة الفعلية
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'),
 'أركان الجملة الفعلية: تطبيقات', 'قواعد اللغة',
 'استخرج الفعل والفاعل والمفعول به من الجمل الآتية.', 2);

INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=2),
 'أستخرج الجمل الفعلية من الفقرة: «تجمعُ اللغةُ العربيةُ أبناءَها، وتفتحُ لهم أبوابَ الجمالِ بعذوبةِ ألفاظِها».',
 'تجمعُ اللغةُ العربيةُ أبناءَها: الفعل: تجمعُ. الفاعل: اللغةُ. المفعول به: أبناءَها. | تفتحُ لهم أبوابَ الجمالِ: الفعل: تفتحُ. الفاعل: ضمير مستتر «هي». المفعول به: أبوابَ.', 1),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=2),
 'أكمل الجمل الفعلية: تزيّنُ ............ الإنسانَ. يقدّرُ التلميذُ ............ العربيةَ لجمالها. ............ التلميذُ بخطِّ الرُّقعةِ.',
 'تزيّنُ الأخلاقُ الإنسانَ. يقدّرُ التلميذُ اللغةَ العربيةَ لجمالها. كتبَ التلميذُ بخطِّ الرُّقعةِ.', 2),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=2),
 'أكتب فقرة من خمس عشرة كلمة أبيّن فيها فوائد اللغة العربية مستعملاً الجمل الفعلية.',
 'تجمعُ اللغةُ العربيةُ أبناءَها حولَ تراثٍ عريق، وتفتحُ أمامَهم أبوابَ المعرفةِ والجمالِ، ويحفظُ أبناؤها هذا الكنزَ الثمينَ بالممارسةِ والإخلاصِ.', 3);

-- تمرين 3: الإملاء — همزة الوصل
INSERT INTO exercises (lesson_id, title, section, prompt, order_index) VALUES
((SELECT id FROM lessons WHERE slug='grade-5-s1-my-language'),
 'همزة الوصل: تطبيقات', 'إملاء',
 'طبّق قاعدة همزة الوصل على الأمثلة الآتية.', 3);

INSERT INTO exercise_items (exercise_id, question, answer, order_index) VALUES
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=3),
 'أملأ الفراغ: كتبَ: فعل ماضٍ، الأمر منه ............ . يستخرجُ: فعل مضارع، الماضي منه ............ والأمر منه ............ . يندفعُ: فعل مضارع، الماضي منه ............ والأمر منه .............',
 'كتبَ ← اكتُبْ (همزة وصل). يستخرجُ ← استخرجَ / استخرِجْ (همزة وصل). يندفعُ ← اندفعَ / اندفِعْ (همزة وصل).', 1),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=3),
 'أملأ الفراغ بأسماء مبدوءة بهمزة وصل: استقبَلْنا الفائزَ بجائزةِ الفصاحةِ ............ رائعاً. صفّقَ الجمهورُ عندَ ............ المسرحيةِ. رافقَ الأبُ ............ و ............ لحضورِ حفلةٍ موسيقيةٍ.',
 'استقبالاً رائعاً. عند انتهاءِ المسرحية. رافقَ الأبُ ابنَهُ وابنتَهُ لحضور حفلة موسيقية.', 2),
((SELECT id FROM exercises WHERE lesson_id=(SELECT id FROM lessons WHERE slug='grade-5-s1-my-language') AND order_index=3),
 'أقرأ الفقرة ثم أستخرج الكلمات التي تبدأ بهمزة وصل: «استمعْ إلى نصائحِ معلمكَ استماعاً دقيقاً، وانتبهْ إلى توجيهاتِهِ، فمَنِ استمعَ إلى معلميهِ نالَ التفوّقَ والنجاحَ...»',
 'الكلمات التي تبدأ بهمزة وصل: استمعْ (أمر سداسي)، استماعاً (مصدر سداسي)، انتبهْ (أمر خماسي)، استمعَ (ماضٍ سداسي).', 3);

COMMIT;
