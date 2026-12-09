COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_070_prioritet_id IS 'Приоритет / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_071_telefon_reaktivatsii_original IS 'Телефон реактивации / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_071_telefon_reaktivatsii_normalized IS 'Телефон реактивации / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_072_kanal_reaktivatsii IS 'Канал реактивации / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_072_kanal_reaktivatsii_id IS 'Канал реактивации / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_073_tekst_reaktivatsii IS 'Текст реактивации / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_073_tekst_reaktivatsii_id IS 'Текст реактивации / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_074_utm_source IS 'utm_source / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_074_utm_source_id IS 'utm_source / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_075_utm_medium IS 'utm_medium / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_075_utm_medium_id IS 'utm_medium / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_076_utm_campaign IS 'utm_campaign / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_076_utm_campaign_id IS 'utm_campaign / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_077_utm_term IS 'utm_term / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_077_utm_term_id IS 'utm_term / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_078_utm_content IS 'utm_content / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_078_utm_content_id IS 'utm_content / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_079_roistat IS 'Roistat / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_079_roistat_id IS 'Roistat / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_080_osobennosti_obekta IS 'Особенности объекта / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_080_osobennosti_obekta_id IS 'Особенности объекта / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_081_sostav_soglasovannyh_rabot IS 'Состав согласованных работ / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_081_sostav_soglasovannyh_rabot_id IS 'Состав согласованных работ / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_082_dopolnitelnye_dogovorennosti IS 'Дополнительные договорённости / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_03_amocrm_3_polzovatelskie_polya_kartochki_sd.f_082_dopolnitelnye_dogovorennosti_id IS 'Дополнительные договорённости / text; для справочника — ссылка на ID + отображаемое имя';
CREATE TABLE IF NOT EXISTS src_04_amocrm_4_istoriya_izmeneniy_sdelok (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 4 CHECK(section_id=4),
 f_083_id_sobytiya_izmeneniya_sdelki text,
 f_084_id_sdelki text,
 f_085_data_i_vremya_izmeneniya_at timestamptz,
 f_085_data_i_vremya_izmeneniya_date date,
 f_086_id_sotrudnika_sovershivshego_izmen text,
 f_087_predydushchiy_etap text,
 f_087_predydushchiy_etap_id text,
 f_088_novyy_etap text,
 f_088_novyy_etap_id text,
 f_089_predydushchiy_otvetstvennyy text,
 f_089_predydushchiy_otvetstvennyy_id text,
 f_090_novyy_otvetstvennyy text,
 f_090_novyy_otvetstvennyy_id text,
 f_091_predydushchiy_byudzhet numeric(14,2),
 f_092_novyy_byudzhet numeric(14,2),
 f_093_predydushchee_nazvanie_sdelki text,
 f_093_predydushchee_nazvanie_sdelki_id text,
 f_094_novoe_nazvanie_sdelki text,
 f_094_novoe_nazvanie_sdelki_id text,
 f_095_id_izmenennogo_polzovatelskogo_pol text,
 f_096_predydushchee_znachenie_polya text,
 f_096_predydushchee_znachenie_polya_id text,
 f_097_novoe_znachenie_polya text,
 f_097_novoe_znachenie_polya_id text,
 f_098_predydushchaya_voronka text,
 f_098_predydushchaya_voronka_id text,
 f_099_novaya_voronka text,
 f_099_novaya_voronka_id text,
 f_100_dobavlennyy_teg text,
 f_100_dobavlennyy_teg_id text,
 f_101_udalennyy_teg text,
 f_101_udalennyy_teg_id text,
 f_102_privyazannyy_kontakt text,
 f_102_privyazannyy_kontakt_id text,
 f_103_otvyazannyy_kontakt text,
 f_103_otvyazannyy_kontakt_id text,
 f_104_sobytie_sozdaniya_sdelki text,
 f_104_sobytie_sozdaniya_sdelki_id text,
 f_105_sobytie_udaleniya_sdelki boolean,
 f_106_sobytie_vosstanovleniya_sdelki boolean,
 f_107_sobytie_obedineniya_sdelok text,
 f_107_sobytie_obedineniya_sdelok_id text,
 f_108_izmenenie_prichiny_otkaza text,
 f_108_izmenenie_prichiny_otkaza_id text,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE,
CHECK (f_085_data_i_vremya_izmeneniya_at IS NULL OR f_085_data_i_vremya_izmeneniya_date IS NULL)
);
COMMENT ON TABLE src_04_amocrm_4_istoriya_izmeneniy_sdelok IS 'amoCRM — 4. История изменений сделок';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_04_amocrm_4_istoriya_izmeneniy_sdelok;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_04_amocrm_4_istoriya_izmeneniy_sdelok FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_083_id_sobytiya_izmeneniya_sdelki IS 'ID события изменения сделки / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_084_id_sdelki IS 'ID сделки / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_085_data_i_vremya_izmeneniya_at IS 'Дата и время изменения / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_085_data_i_vremya_izmeneniya_date IS 'Дата и время изменения / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_086_id_sotrudnika_sovershivshego_izmen IS 'ID сотрудника, совершившего изменение / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_087_predydushchiy_etap IS 'Предыдущий этап / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_087_predydushchiy_etap_id IS 'Предыдущий этап / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_088_novyy_etap IS 'Новый этап / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_088_novyy_etap_id IS 'Новый этап / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_089_predydushchiy_otvetstvennyy IS 'Предыдущий ответственный / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_089_predydushchiy_otvetstvennyy_id IS 'Предыдущий ответственный / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_090_novyy_otvetstvennyy IS 'Новый ответственный / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_090_novyy_otvetstvennyy_id IS 'Новый ответственный / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_091_predydushchiy_byudzhet IS 'Предыдущий бюджет / numeric(14,2), RUB; если это сумма';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_092_novyy_byudzhet IS 'Новый бюджет / numeric(14,2), RUB; если это сумма';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_093_predydushchee_nazvanie_sdelki IS 'Предыдущее название сделки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_093_predydushchee_nazvanie_sdelki_id IS 'Предыдущее название сделки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_094_novoe_nazvanie_sdelki IS 'Новое название сделки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_094_novoe_nazvanie_sdelki_id IS 'Новое название сделки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_095_id_izmenennogo_polzovatelskogo_pol IS 'ID изменённого пользовательского поля / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_096_predydushchee_znachenie_polya IS 'Предыдущее значение поля / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_096_predydushchee_znachenie_polya_id IS 'Предыдущее значение поля / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_097_novoe_znachenie_polya IS 'Новое значение поля / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_097_novoe_znachenie_polya_id IS 'Новое значение поля / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_098_predydushchaya_voronka IS 'Предыдущая воронка / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_098_predydushchaya_voronka_id IS 'Предыдущая воронка / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_099_novaya_voronka IS 'Новая воронка / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_099_novaya_voronka_id IS 'Новая воронка / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_100_dobavlennyy_teg IS 'Добавленный тег / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_100_dobavlennyy_teg_id IS 'Добавленный тег / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_101_udalennyy_teg IS 'Удалённый тег / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_101_udalennyy_teg_id IS 'Удалённый тег / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_102_privyazannyy_kontakt IS 'Привязанный контакт / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_102_privyazannyy_kontakt_id IS 'Привязанный контакт / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_103_otvyazannyy_kontakt IS 'Отвязанный контакт / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_103_otvyazannyy_kontakt_id IS 'Отвязанный контакт / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_104_sobytie_sozdaniya_sdelki IS 'Событие создания сделки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_104_sobytie_sozdaniya_sdelki_id IS 'Событие создания сделки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_105_sobytie_udaleniya_sdelki IS 'Событие удаления сделки / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_106_sobytie_vosstanovleniya_sdelki IS 'Событие восстановления сделки / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_107_sobytie_obedineniya_sdelok IS 'Событие объединения сделок / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_107_sobytie_obedineniya_sdelok_id IS 'Событие объединения сделок / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_108_izmenenie_prichiny_otkaza IS 'Изменение причины отказа / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_04_amocrm_4_istoriya_izmeneniy_sdelok.f_108_izmenenie_prichiny_otkaza_id IS 'Изменение причины отказа / text; для справочника — ссылка на ID + отображаемое имя';
CREATE OR REPLACE FUNCTION validate_identity_04() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE parent_row source_records%ROWTYPE; matched boolean := false; BEGIN SELECT * INTO parent_row FROM source_records WHERE record_id=NEW.record_id; IF parent_row.identity_origin='source' THEN  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=4 AND source_field_number='83') THEN matched := true; IF NEW.f_083_id_sobytiya_izmeneniya_sdelki IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID события изменения сделки'; END IF; END IF;  IF NOT matched THEN RAISE EXCEPTION 'Source record key field is not registered for this section'; END IF; END IF; RETURN NEW; END; $$;
DROP TRIGGER IF EXISTS trg_validate_identity ON src_04_amocrm_4_istoriya_izmeneniy_sdelok;
CREATE TRIGGER trg_validate_identity BEFORE INSERT OR UPDATE ON src_04_amocrm_4_istoriya_izmeneniy_sdelok FOR EACH ROW EXECUTE FUNCTION validate_identity_04();
CREATE TABLE IF NOT EXISTS src_05_amocrm_5_istoriya_izmeneniy_kontaktov (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 5 CHECK(section_id=5),
 f_109_id_sobytiya text,
 f_110_id_kontakta text,
 f_111_data_i_vremya_sobytiya_at timestamptz,
 f_111_data_i_vremya_sobytiya_date date,
 f_112_id_avtora_izmeneniya text,
 f_113_sobytie_sozdaniya_kontakta text,
 f_113_sobytie_sozdaniya_kontakta_id text,
 f_114_predydushchee_imya_kontakta text,
 f_114_predydushchee_imya_kontakta_id text,
 f_115_novoe_imya_kontakta text,
 f_115_novoe_imya_kontakta_id text,
 f_116_predydushchiy_telefon_original text,
 f_116_predydushchiy_telefon_normalized text,
 f_117_novyy_telefon_original text,
 f_117_novyy_telefon_normalized text,
 f_118_predydushchiy_otvetstvennyy text,
 f_118_predydushchiy_otvetstvennyy_id text,
 f_119_novyy_otvetstvennyy text,
 f_119_novyy_otvetstvennyy_id text,
 f_120_id_izmenennogo_polya text,
 f_121_predydushchee_znachenie_polya text,
 f_121_predydushchee_znachenie_polya_id text,
 f_122_novoe_znachenie_polya text,
 f_122_novoe_znachenie_polya_id text,
 f_123_dobavlennyy_teg text,
 f_123_dobavlennyy_teg_id text,
 f_124_udalennyy_teg text,
 f_124_udalennyy_teg_id text,
 f_125_privyazannaya_sdelka text,
 f_125_privyazannaya_sdelka_id text,
 f_126_otvyazannaya_sdelka text,
 f_126_otvyazannaya_sdelka_id text,
 f_127_sobytie_obedineniya_kontaktov text,
 f_127_sobytie_obedineniya_kontaktov_id text,
 f_128_sobytie_udaleniya_kontakta boolean,
 f_129_sobytie_vosstanovleniya_kontakta boolean,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE,
CHECK (f_111_data_i_vremya_sobytiya_at IS NULL OR f_111_data_i_vremya_sobytiya_date IS NULL)
);
COMMENT ON TABLE src_05_amocrm_5_istoriya_izmeneniy_kontaktov IS 'amoCRM — 5. История изменений контактов';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_05_amocrm_5_istoriya_izmeneniy_kontaktov;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_05_amocrm_5_istoriya_izmeneniy_kontaktov FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_109_id_sobytiya IS 'ID события / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_110_id_kontakta IS 'ID контакта / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_111_data_i_vremya_sobytiya_at IS 'Дата и время события / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_111_data_i_vremya_sobytiya_date IS 'Дата и время события / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_112_id_avtora_izmeneniya IS 'ID автора изменения / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_113_sobytie_sozdaniya_kontakta IS 'Событие создания контакта / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_113_sobytie_sozdaniya_kontakta_id IS 'Событие создания контакта / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_114_predydushchee_imya_kontakta IS 'Предыдущее имя контакта / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_114_predydushchee_imya_kontakta_id IS 'Предыдущее имя контакта / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_115_novoe_imya_kontakta IS 'Новое имя контакта / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_115_novoe_imya_kontakta_id IS 'Новое имя контакта / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_116_predydushchiy_telefon_original IS 'Предыдущий телефон / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_116_predydushchiy_telefon_normalized IS 'Предыдущий телефон / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_117_novyy_telefon_original IS 'Новый телефон / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_117_novyy_telefon_normalized IS 'Новый телефон / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_118_predydushchiy_otvetstvennyy IS 'Предыдущий ответственный / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_118_predydushchiy_otvetstvennyy_id IS 'Предыдущий ответственный / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_119_novyy_otvetstvennyy IS 'Новый ответственный / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_119_novyy_otvetstvennyy_id IS 'Новый ответственный / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_120_id_izmenennogo_polya IS 'ID изменённого поля / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_121_predydushchee_znachenie_polya IS 'Предыдущее значение поля / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_121_predydushchee_znachenie_polya_id IS 'Предыдущее значение поля / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_122_novoe_znachenie_polya IS 'Новое значение поля / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_122_novoe_znachenie_polya_id IS 'Новое значение поля / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_123_dobavlennyy_teg IS 'Добавленный тег / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_123_dobavlennyy_teg_id IS 'Добавленный тег / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_124_udalennyy_teg IS 'Удалённый тег / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_124_udalennyy_teg_id IS 'Удалённый тег / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_125_privyazannaya_sdelka IS 'Привязанная сделка / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_125_privyazannaya_sdelka_id IS 'Привязанная сделка / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_126_otvyazannaya_sdelka IS 'Отвязанная сделка / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_126_otvyazannaya_sdelka_id IS 'Отвязанная сделка / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_127_sobytie_obedineniya_kontaktov IS 'Событие объединения контактов / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_127_sobytie_obedineniya_kontaktov_id IS 'Событие объединения контактов / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_128_sobytie_udaleniya_kontakta IS 'Событие удаления контакта / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_05_amocrm_5_istoriya_izmeneniy_kontaktov.f_129_sobytie_vosstanovleniya_kontakta IS 'Событие восстановления контакта / boolean (true/false/null если неизвестно)';
CREATE OR REPLACE FUNCTION validate_identity_05() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE parent_row source_records%ROWTYPE; matched boolean := false; BEGIN SELECT * INTO parent_row FROM source_records WHERE record_id=NEW.record_id; IF parent_row.identity_origin='source' THEN  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=5 AND source_field_number='109') THEN matched := true; IF NEW.f_109_id_sobytiya IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID события'; END IF; END IF;  IF NOT matched THEN RAISE EXCEPTION 'Source record key field is not registered for this section'; END IF; END IF; RETURN NEW; END; $$;
DROP TRIGGER IF EXISTS trg_validate_identity ON src_05_amocrm_5_istoriya_izmeneniy_kontaktov;
CREATE TRIGGER trg_validate_identity BEFORE INSERT OR UPDATE ON src_05_amocrm_5_istoriya_izmeneniy_kontaktov FOR EACH ROW EXECUTE FUNCTION validate_identity_05();
CREATE TABLE IF NOT EXISTS src_06_amocrm_6_primechaniya (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 6 CHECK(section_id=6),
 f_130_id_primechaniya text,
 f_131_tip_primechaniya text,
 f_131_tip_primechaniya_id text,
 f_132_tekst_primechaniya text,
 f_132_tekst_primechaniya_id text,
 f_133_id_avtora_primechaniya text,
 f_134_id_poslednego_redaktora text,
 f_135_data_i_vremya_sozdaniya_at timestamptz,
 f_135_data_i_vremya_sozdaniya_date date,
 f_136_data_i_vremya_redaktirovaniya_at timestamptz,
 f_136_data_i_vremya_redaktirovaniya_date date,
 f_137_tip_svyazannoy_sushchnosti text,
 f_137_tip_svyazannoy_sushchnosti_id text,
 f_138_id_svyazannogo_kontakta text,
 f_139_id_svyazannoy_sdelki text,
 f_140_id_otvetstvennogo_polzovatelya text,
 f_141_istochnik_sozdaniya_primechaniya text,
 f_141_istochnik_sozdaniya_primechaniya_id text,
 f_142_ssylka_na_vlozhenie text,
 f_142_ssylka_na_vlozhenie_id text,
 f_143_nazvanie_vlozheniya text,
 f_143_nazvanie_vlozheniya_id text,
 f_144_id_vlozheniya text,
 f_145_sobytie_udaleniya_primechaniya boolean,
 f_146_predydushchaya_versiya_teksta_prim text,
 f_146_predydushchaya_versiya_teksta_prim_id text,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE,
CHECK (f_135_data_i_vremya_sozdaniya_at IS NULL OR f_135_data_i_vremya_sozdaniya_date IS NULL),
CHECK (f_136_data_i_vremya_redaktirovaniya_at IS NULL OR f_136_data_i_vremya_redaktirovaniya_date IS NULL)
);
COMMENT ON TABLE src_06_amocrm_6_primechaniya IS 'amoCRM — 6. Примечания';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_06_amocrm_6_primechaniya;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_06_amocrm_6_primechaniya FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_130_id_primechaniya IS 'ID примечания / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_131_tip_primechaniya IS 'Тип примечания / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_131_tip_primechaniya_id IS 'Тип примечания / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_132_tekst_primechaniya IS 'Текст примечания / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_132_tekst_primechaniya_id IS 'Текст примечания / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_133_id_avtora_primechaniya IS 'ID автора примечания / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_134_id_poslednego_redaktora IS 'ID последнего редактора / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_135_data_i_vremya_sozdaniya_at IS 'Дата и время создания / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_135_data_i_vremya_sozdaniya_date IS 'Дата и время создания / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_136_data_i_vremya_redaktirovaniya_at IS 'Дата и время редактирования / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_136_data_i_vremya_redaktirovaniya_date IS 'Дата и время редактирования / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_137_tip_svyazannoy_sushchnosti IS 'Тип связанной сущности / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_137_tip_svyazannoy_sushchnosti_id IS 'Тип связанной сущности / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_138_id_svyazannogo_kontakta IS 'ID связанного контакта / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_139_id_svyazannoy_sdelki IS 'ID связанной сделки / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_140_id_otvetstvennogo_polzovatelya IS 'ID ответственного пользователя / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_141_istochnik_sozdaniya_primechaniya IS 'Источник создания примечания / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_141_istochnik_sozdaniya_primechaniya_id IS 'Источник создания примечания / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_142_ssylka_na_vlozhenie IS 'Ссылка на вложение / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_142_ssylka_na_vlozhenie_id IS 'Ссылка на вложение / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_143_nazvanie_vlozheniya IS 'Название вложения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_143_nazvanie_vlozheniya_id IS 'Название вложения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_144_id_vlozheniya IS 'ID вложения / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_145_sobytie_udaleniya_primechaniya IS 'Событие удаления примечания / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_146_predydushchaya_versiya_teksta_prim IS 'Предыдущая версия текста примечания / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_06_amocrm_6_primechaniya.f_146_predydushchaya_versiya_teksta_prim_id IS 'Предыдущая версия текста примечания / text; для справочника — ссылка на ID + отображаемое имя';
CREATE OR REPLACE FUNCTION validate_identity_06() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE parent_row source_records%ROWTYPE; matched boolean := false; BEGIN SELECT * INTO parent_row FROM source_records WHERE record_id=NEW.record_id; IF parent_row.identity_origin='source' THEN  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=6 AND source_field_number='130') THEN matched := true; IF NEW.f_130_id_primechaniya IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID примечания'; END IF; END IF;  IF NOT matched THEN RAISE EXCEPTION 'Source record key field is not registered for this section'; END IF; END IF; RETURN NEW; END; $$;
DROP TRIGGER IF EXISTS trg_validate_identity ON src_06_amocrm_6_primechaniya;
CREATE TRIGGER trg_validate_identity BEFORE INSERT OR UPDATE ON src_06_amocrm_6_primechaniya FOR EACH ROW EXECUTE FUNCTION validate_identity_06();
CREATE TABLE IF NOT EXISTS src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 7 CHECK(section_id=7),
 f_147_id_primechaniya_zvonka text,
 f_148_uuid_zvonka_telefonii text,
 f_149_napravlenie_zvonka text,
 f_149_napravlenie_zvonka_id text,
 f_150_data_i_vremya_zvonka_at timestamptz,
 f_150_data_i_vremya_zvonka_date date,
 f_151_nomer_telefona_klienta_original text,
 f_151_nomer_telefona_klienta_normalized text,
 f_152_nomer_telefona_sotrudnika_original text,
 f_152_nomer_telefona_sotrudnika_normalized text,
 f_153_dlitelnost_zvonka bigint,
 f_154_status_zvonka text,
 f_154_status_zvonka_id text,
 f_155_rezultat_zvonka text,
 f_155_rezultat_zvonka_id text,
 f_156_id_sotrudnika text,
 f_157_id_kontakta text,
 f_158_id_sdelki text,
 f_159_ssylka_na_audiozapis text,
 f_159_ssylka_na_audiozapis_id text,
 f_160_nazvanie_istochnika_telefonii_original text,
 f_160_nazvanie_istochnika_telefonii_normalized text,
 f_161_id_sobytiya_zvonka text,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE,
CHECK (f_150_data_i_vremya_zvonka_at IS NULL OR f_150_data_i_vremya_zvonka_date IS NULL)
);
COMMENT ON TABLE src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr IS 'amoCRM — 7. Звонки, зарегистрированные в amoCRM';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_147_id_primechaniya_zvonka IS 'ID примечания звонка / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_148_uuid_zvonka_telefonii IS 'UUID звонка телефонии / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_149_napravlenie_zvonka IS 'Направление звонка / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_149_napravlenie_zvonka_id IS 'Направление звонка / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_150_data_i_vremya_zvonka_at IS 'Дата и время звонка / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_150_data_i_vremya_zvonka_date IS 'Дата и время звонка / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_151_nomer_telefona_klienta_original IS 'Номер телефона клиента / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_151_nomer_telefona_klienta_normalized IS 'Номер телефона клиента / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_152_nomer_telefona_sotrudnika_original IS 'Номер телефона сотрудника / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_152_nomer_telefona_sotrudnika_normalized IS 'Номер телефона сотрудника / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_153_dlitelnost_zvonka IS 'Длительность звонка / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_154_status_zvonka IS 'Статус звонка / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_154_status_zvonka_id IS 'Статус звонка / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_155_rezultat_zvonka IS 'Результат звонка / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_155_rezultat_zvonka_id IS 'Результат звонка / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_156_id_sotrudnika IS 'ID сотрудника / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_157_id_kontakta IS 'ID контакта / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_158_id_sdelki IS 'ID сделки / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_159_ssylka_na_audiozapis IS 'Ссылка на аудиозапись / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_159_ssylka_na_audiozapis_id IS 'Ссылка на аудиозапись / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_160_nazvanie_istochnika_telefonii_original IS 'Название источника телефонии / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_160_nazvanie_istochnika_telefonii_normalized IS 'Название источника телефонии / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr.f_161_id_sobytiya_zvonka IS 'ID события звонка / text (внешний ID; сохранять без преобразования)';
CREATE OR REPLACE FUNCTION validate_identity_07() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE parent_row source_records%ROWTYPE; matched boolean := false; BEGIN SELECT * INTO parent_row FROM source_records WHERE record_id=NEW.record_id; IF parent_row.identity_origin='source' THEN  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=7 AND source_field_number='147') THEN matched := true; IF NEW.f_147_id_primechaniya_zvonka IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID примечания звонка'; END IF; END IF;  IF NOT matched THEN RAISE EXCEPTION 'Source record key field is not registered for this section'; END IF; END IF; RETURN NEW; END; $$;
DROP TRIGGER IF EXISTS trg_validate_identity ON src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr;
CREATE TRIGGER trg_validate_identity BEFORE INSERT OR UPDATE ON src_07_amocrm_7_zvonki_zaregistrirovannye_v_amocr FOR EACH ROW EXECUTE FUNCTION validate_identity_07();
CREATE TABLE IF NOT EXISTS src_08_amocrm_8_zadachi (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 8 CHECK(section_id=8),
 f_162_id_zadachi text,
 f_163_tip_zadachi text,
 f_163_tip_zadachi_id text,
 f_164_id_tipa_zadachi text,
 f_165_tekst_zadachi text,
 f_165_tekst_zadachi_id text,
 f_166_id_sozdatelya_zadachi text,
 f_167_id_otvetstvennogo_ispolnitelya text,
 f_168_id_poslednego_redaktora text,
 f_169_data_i_vremya_sozdaniya_at timestamptz,
 f_169_data_i_vremya_sozdaniya_date date,
 f_170_data_i_vremya_poslednego_izmeneniy_at timestamptz,
 f_170_data_i_vremya_poslednego_izmeneniy_date date,
 f_171_planovyy_srok_vypolneniya text,
 f_171_planovyy_srok_vypolneniya_id text,
 f_172_planovaya_dlitelnost_zadachi bigint,
 f_173_priznak_vypolneniya_zadachi boolean,
 f_174_fakticheskaya_data_vypolneniya_at timestamptz,
 f_174_fakticheskaya_data_vypolneniya_date date,
 f_175_tekst_rezultata_vypolneniya text,
 f_175_tekst_rezultata_vypolneniya_id text,
 f_176_id_sotrudnika_vypolnivshego_zadach text,
 f_177_tip_svyazannoy_sushchnosti text,
 f_177_tip_svyazannoy_sushchnosti_id text,
 f_178_id_svyazannogo_kontakta text,
 f_179_id_svyazannoy_sdelki text,
 f_180_id_gruppy_polzovateley text,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE,
CHECK (f_169_data_i_vremya_sozdaniya_at IS NULL OR f_169_data_i_vremya_sozdaniya_date IS NULL),
CHECK (f_170_data_i_vremya_poslednego_izmeneniy_at IS NULL OR f_170_data_i_vremya_poslednego_izmeneniy_date IS NULL),
CHECK (f_174_fakticheskaya_data_vypolneniya_at IS NULL OR f_174_fakticheskaya_data_vypolneniya_date IS NULL)
);
COMMENT ON TABLE src_08_amocrm_8_zadachi IS 'amoCRM — 8. Задачи';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_08_amocrm_8_zadachi;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_08_amocrm_8_zadachi FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_162_id_zadachi IS 'ID задачи / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_163_tip_zadachi IS 'Тип задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_163_tip_zadachi_id IS 'Тип задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_164_id_tipa_zadachi IS 'ID типа задачи / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_165_tekst_zadachi IS 'Текст задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_165_tekst_zadachi_id IS 'Текст задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_166_id_sozdatelya_zadachi IS 'ID создателя задачи / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_167_id_otvetstvennogo_ispolnitelya IS 'ID ответственного исполнителя / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_168_id_poslednego_redaktora IS 'ID последнего редактора / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_169_data_i_vremya_sozdaniya_at IS 'Дата и время создания / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_169_data_i_vremya_sozdaniya_date IS 'Дата и время создания / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_170_data_i_vremya_poslednego_izmeneniy_at IS 'Дата и время последнего изменения / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_170_data_i_vremya_poslednego_izmeneniy_date IS 'Дата и время последнего изменения / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_171_planovyy_srok_vypolneniya IS 'Плановый срок выполнения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_171_planovyy_srok_vypolneniya_id IS 'Плановый срок выполнения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_172_planovaya_dlitelnost_zadachi IS 'Плановая длительность задачи / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_173_priznak_vypolneniya_zadachi IS 'Признак выполнения задачи / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_174_fakticheskaya_data_vypolneniya_at IS 'Фактическая дата выполнения / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_174_fakticheskaya_data_vypolneniya_date IS 'Фактическая дата выполнения / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_175_tekst_rezultata_vypolneniya IS 'Текст результата выполнения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_175_tekst_rezultata_vypolneniya_id IS 'Текст результата выполнения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_176_id_sotrudnika_vypolnivshego_zadach IS 'ID сотрудника, выполнившего задачу / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_177_tip_svyazannoy_sushchnosti IS 'Тип связанной сущности / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_177_tip_svyazannoy_sushchnosti_id IS 'Тип связанной сущности / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_178_id_svyazannogo_kontakta IS 'ID связанного контакта / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_179_id_svyazannoy_sdelki IS 'ID связанной сделки / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_08_amocrm_8_zadachi.f_180_id_gruppy_polzovateley IS 'ID группы пользователей / text (внешний ID; сохранять без преобразования)';
CREATE OR REPLACE FUNCTION validate_identity_08() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE parent_row source_records%ROWTYPE; matched boolean := false; BEGIN SELECT * INTO parent_row FROM source_records WHERE record_id=NEW.record_id; IF parent_row.identity_origin='source' THEN  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=8 AND source_field_number='162') THEN matched := true; IF NEW.f_162_id_zadachi IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID задачи'; END IF; END IF;  IF NOT matched THEN RAISE EXCEPTION 'Source record key field is not registered for this section'; END IF; END IF; RETURN NEW; END; $$;
DROP TRIGGER IF EXISTS trg_validate_identity ON src_08_amocrm_8_zadachi;
CREATE TRIGGER trg_validate_identity BEFORE INSERT OR UPDATE ON src_08_amocrm_8_zadachi FOR EACH ROW EXECUTE FUNCTION validate_identity_08();
CREATE TABLE IF NOT EXISTS src_09_amocrm_9_istoriya_deystviy_s_zadachami (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 9 CHECK(section_id=9),
 f_181_id_sobytiya_zadachi text,
 f_182_id_zadachi text,
 f_183_data_i_vremya_sobytiya_at timestamptz,
 f_183_data_i_vremya_sobytiya_date date,
 f_184_id_avtora_sobytiya text,
 f_185_sobytie_sozdaniya_zadachi text,
 f_185_sobytie_sozdaniya_zadachi_id text,
 f_186_sobytie_vypolneniya_zadachi text,
 f_186_sobytie_vypolneniya_zadachi_id text,
 f_187_sobytie_povtornogo_otkrytiya_zadac text,
 f_187_sobytie_povtornogo_otkrytiya_zadac_id text,
 f_188_sobytie_udaleniya_zadachi boolean,
 f_189_predydushchiy_srok_vypolneniya text,
 f_189_predydushchiy_srok_vypolneniya_id text,
 f_190_novyy_srok_vypolneniya text,
 f_190_novyy_srok_vypolneniya_id text,
 f_191_predydushchiy_ispolnitel text,
 f_191_predydushchiy_ispolnitel_id text,
 f_192_novyy_ispolnitel text,
 f_192_novyy_ispolnitel_id text,
 f_193_predydushchiy_tekst_zadachi text,
 f_193_predydushchiy_tekst_zadachi_id text,
 f_194_novyy_tekst_zadachi text,
 f_194_novyy_tekst_zadachi_id text,
 f_195_predydushchiy_tip_zadachi text,
 f_195_predydushchiy_tip_zadachi_id text,
 f_196_novyy_tip_zadachi text,
 f_196_novyy_tip_zadachi_id text,
 f_197_sobytie_dobavleniya_rezultata text,
 f_197_sobytie_dobavleniya_rezultata_id text,
 f_198_predydushchiy_rezultat_vypolneniya text,
 f_198_predydushchiy_rezultat_vypolneniya_id text,
 f_199_novyy_rezultat_vypolneniya text,
 f_199_novyy_rezultat_vypolneniya_id text,
 f_200_izmenenie_privyazki_zadachi text,
 f_200_izmenenie_privyazki_zadachi_id text,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE,
CHECK (f_183_data_i_vremya_sobytiya_at IS NULL OR f_183_data_i_vremya_sobytiya_date IS NULL)
);
COMMENT ON TABLE src_09_amocrm_9_istoriya_deystviy_s_zadachami IS 'amoCRM — 9. История действий с задачами';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_09_amocrm_9_istoriya_deystviy_s_zadachami;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_09_amocrm_9_istoriya_deystviy_s_zadachami FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_181_id_sobytiya_zadachi IS 'ID события задачи / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_182_id_zadachi IS 'ID задачи / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_183_data_i_vremya_sobytiya_at IS 'Дата и время события / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_183_data_i_vremya_sobytiya_date IS 'Дата и время события / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_184_id_avtora_sobytiya IS 'ID автора события / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_185_sobytie_sozdaniya_zadachi IS 'Событие создания задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_185_sobytie_sozdaniya_zadachi_id IS 'Событие создания задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_186_sobytie_vypolneniya_zadachi IS 'Событие выполнения задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_186_sobytie_vypolneniya_zadachi_id IS 'Событие выполнения задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_187_sobytie_povtornogo_otkrytiya_zadac IS 'Событие повторного открытия задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_187_sobytie_povtornogo_otkrytiya_zadac_id IS 'Событие повторного открытия задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_188_sobytie_udaleniya_zadachi IS 'Событие удаления задачи / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_189_predydushchiy_srok_vypolneniya IS 'Предыдущий срок выполнения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_189_predydushchiy_srok_vypolneniya_id IS 'Предыдущий срок выполнения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_190_novyy_srok_vypolneniya IS 'Новый срок выполнения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_190_novyy_srok_vypolneniya_id IS 'Новый срок выполнения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_191_predydushchiy_ispolnitel IS 'Предыдущий исполнитель / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_191_predydushchiy_ispolnitel_id IS 'Предыдущий исполнитель / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_192_novyy_ispolnitel IS 'Новый исполнитель / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_192_novyy_ispolnitel_id IS 'Новый исполнитель / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_193_predydushchiy_tekst_zadachi IS 'Предыдущий текст задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_193_predydushchiy_tekst_zadachi_id IS 'Предыдущий текст задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_194_novyy_tekst_zadachi IS 'Новый текст задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_194_novyy_tekst_zadachi_id IS 'Новый текст задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_195_predydushchiy_tip_zadachi IS 'Предыдущий тип задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_195_predydushchiy_tip_zadachi_id IS 'Предыдущий тип задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_196_novyy_tip_zadachi IS 'Новый тип задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_196_novyy_tip_zadachi_id IS 'Новый тип задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_197_sobytie_dobavleniya_rezultata IS 'Событие добавления результата / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_197_sobytie_dobavleniya_rezultata_id IS 'Событие добавления результата / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_198_predydushchiy_rezultat_vypolneniya IS 'Предыдущий результат выполнения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_198_predydushchiy_rezultat_vypolneniya_id IS 'Предыдущий результат выполнения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_199_novyy_rezultat_vypolneniya IS 'Новый результат выполнения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_199_novyy_rezultat_vypolneniya_id IS 'Новый результат выполнения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_200_izmenenie_privyazki_zadachi IS 'Изменение привязки задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_09_amocrm_9_istoriya_deystviy_s_zadachami.f_200_izmenenie_privyazki_zadachi_id IS 'Изменение привязки задачи / text; для справочника — ссылка на ID + отображаемое имя';
CREATE OR REPLACE FUNCTION validate_identity_09() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE parent_row source_records%ROWTYPE; matched boolean := false; BEGIN SELECT * INTO parent_row FROM source_records WHERE record_id=NEW.record_id; IF parent_row.identity_origin='source' THEN  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=9 AND source_field_number='181') THEN matched := true; IF NEW.f_181_id_sobytiya_zadachi IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID события задачи'; END IF; END IF;  IF NOT matched THEN RAISE EXCEPTION 'Source record key field is not registered for this section'; END IF; END IF; RETURN NEW; END; $$;
DROP TRIGGER IF EXISTS trg_validate_identity ON src_09_amocrm_9_istoriya_deystviy_s_zadachami;
CREATE TRIGGER trg_validate_identity BEFORE INSERT OR UPDATE ON src_09_amocrm_9_istoriya_deystviy_s_zadachami FOR EACH ROW EXECUTE FUNCTION validate_identity_09();
CREATE TABLE IF NOT EXISTS src_10_amocrm_10_besedy_i_chaty_amocrm (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 10 CHECK(section_id=10),
 f_201_id_besedy_talk_id text,
 f_202_id_chata_chat_id text,
 f_203_id_svyazannogo_kontakta text,
 f_204_id_svyazannoy_sdelki text,
 f_205_tip_svyazannoy_sushchnosti text,
 f_205_tip_svyazannoy_sushchnosti_id text,
 f_206_id_svyazannoy_sushchnosti text,
 f_207_data_i_vremya_sozdaniya_besedy_at timestamptz,
 f_207_data_i_vremya_sozdaniya_besedy_date date,
 f_208_data_i_vremya_zakrytiya_besedy_at timestamptz,
 f_208_data_i_vremya_zakrytiya_besedy_date date,
 f_209_status_besedy text,
 f_209_status_besedy_id text,
 f_210_id_otvetstvennogo_sotrudnika text,
 f_211_id_istochnika_perepiski text,
 f_212_id_kanala_perepiski text,
 f_213_id_soobshcheniya text,
 f_214_id_sobytiya_vhodyashchego_soobshch text,
 f_215_id_sobytiya_ishodyashchego_soobshc text,
 f_216_data_i_vremya_soobshcheniya_at timestamptz,
 f_216_data_i_vremya_soobshcheniya_date date,
 f_217_id_fakticheskogo_avtora_soobshchen text,
 f_218_napravlenie_soobshcheniya text,
 f_218_napravlenie_soobshcheniya_id text,
 f_219_sobytie_sozdaniya_besedy text,
 f_219_sobytie_sozdaniya_besedy_id text,
 f_220_sobytie_zakrytiya_besedy text,
 f_220_sobytie_zakrytiya_besedy_id text,
 f_221_sobytie_povtornogo_otkrytiya_besed text,
 f_221_sobytie_povtornogo_otkrytiya_besed_id text,
 f_222_svyaz_id_chata_s_id_kontakta text,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE,
CHECK (f_207_data_i_vremya_sozdaniya_besedy_at IS NULL OR f_207_data_i_vremya_sozdaniya_besedy_date IS NULL),
CHECK (f_208_data_i_vremya_zakrytiya_besedy_at IS NULL OR f_208_data_i_vremya_zakrytiya_besedy_date IS NULL),
CHECK (f_216_data_i_vremya_soobshcheniya_at IS NULL OR f_216_data_i_vremya_soobshcheniya_date IS NULL)
);
COMMENT ON TABLE src_10_amocrm_10_besedy_i_chaty_amocrm IS 'amoCRM — 10. Беседы и чаты amoCRM';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_10_amocrm_10_besedy_i_chaty_amocrm;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_10_amocrm_10_besedy_i_chaty_amocrm FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_201_id_besedy_talk_id IS 'ID беседы — talk_id / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_202_id_chata_chat_id IS 'ID чата — chat_id / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_203_id_svyazannogo_kontakta IS 'ID связанного контакта / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_204_id_svyazannoy_sdelki IS 'ID связанной сделки / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_205_tip_svyazannoy_sushchnosti IS 'Тип связанной сущности / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_205_tip_svyazannoy_sushchnosti_id IS 'Тип связанной сущности / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_206_id_svyazannoy_sushchnosti IS 'ID связанной сущности / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_207_data_i_vremya_sozdaniya_besedy_at IS 'Дата и время создания беседы / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_207_data_i_vremya_sozdaniya_besedy_date IS 'Дата и время создания беседы / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_208_data_i_vremya_zakrytiya_besedy_at IS 'Дата и время закрытия беседы / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_208_data_i_vremya_zakrytiya_besedy_date IS 'Дата и время закрытия беседы / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_209_status_besedy IS 'Статус беседы / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_209_status_besedy_id IS 'Статус беседы / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_210_id_otvetstvennogo_sotrudnika IS 'ID ответственного сотрудника / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_211_id_istochnika_perepiski IS 'ID источника переписки / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_212_id_kanala_perepiski IS 'ID канала переписки / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_213_id_soobshcheniya IS 'ID сообщения / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_214_id_sobytiya_vhodyashchego_soobshch IS 'ID события входящего сообщения / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_215_id_sobytiya_ishodyashchego_soobshc IS 'ID события исходящего сообщения / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_216_data_i_vremya_soobshcheniya_at IS 'Дата и время сообщения / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_216_data_i_vremya_soobshcheniya_date IS 'Дата и время сообщения / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_217_id_fakticheskogo_avtora_soobshchen IS 'ID фактического автора сообщения / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_218_napravlenie_soobshcheniya IS 'Направление сообщения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_218_napravlenie_soobshcheniya_id IS 'Направление сообщения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_219_sobytie_sozdaniya_besedy IS 'Событие создания беседы / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_219_sobytie_sozdaniya_besedy_id IS 'Событие создания беседы / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_220_sobytie_zakrytiya_besedy IS 'Событие закрытия беседы / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_220_sobytie_zakrytiya_besedy_id IS 'Событие закрытия беседы / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_221_sobytie_povtornogo_otkrytiya_besed IS 'Событие повторного открытия беседы / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_221_sobytie_povtornogo_otkrytiya_besed_id IS 'Событие повторного открытия беседы / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_10_amocrm_10_besedy_i_chaty_amocrm.f_222_svyaz_id_chata_s_id_kontakta IS 'Связь ID чата с ID контакта / text (внешний ID; сохранять без преобразования)';
CREATE OR REPLACE FUNCTION validate_identity_10() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE parent_row source_records%ROWTYPE; matched boolean := false; BEGIN SELECT * INTO parent_row FROM source_records WHERE record_id=NEW.record_id; IF parent_row.identity_origin='source' THEN  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=10 AND source_field_number='201') THEN matched := true; IF NEW.f_201_id_besedy_talk_id IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID беседы — talk_id'; END IF; END IF;  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=10 AND source_field_number='202') THEN matched := true; IF NEW.f_202_id_chata_chat_id IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID чата — chat_id'; END IF; END IF;  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=10 AND source_field_number='213') THEN matched := true; IF NEW.f_213_id_soobshcheniya IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID сообщения'; END IF; END IF;  IF NOT matched THEN RAISE EXCEPTION 'Source record key field is not registered for this section'; END IF; END IF; RETURN NEW; END; $$;
DROP TRIGGER IF EXISTS trg_validate_identity ON src_10_amocrm_10_besedy_i_chaty_amocrm;
CREATE TRIGGER trg_validate_identity BEFORE INSERT OR UPDATE ON src_10_amocrm_10_besedy_i_chaty_amocrm FOR EACH ROW EXECUTE FUNCTION validate_identity_10();
CREATE TABLE IF NOT EXISTS src_11_amocrm_11_spravochnik_sotrudnikov (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 11 CHECK(section_id=11),
 f_223_id_polzovatelya text,
 f_224_imya_i_familiya_polzovatelya text,
 f_224_imya_i_familiya_polzovatelya_id text,
 f_225_priznak_aktivnogo_polzovatelya boolean,
 f_226_id_gruppy_polzovatelya text,
 f_227_nazvanie_gruppy_polzovatelya text,
 f_227_nazvanie_gruppy_polzovatelya_id text,
 f_228_id_roli_polzovatelya text,
 f_229_nazvanie_roli_polzovatelya text,
 f_229_nazvanie_roli_polzovatelya_id text,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE
);
COMMENT ON TABLE src_11_amocrm_11_spravochnik_sotrudnikov IS 'amoCRM — 11. Справочник сотрудников';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_11_amocrm_11_spravochnik_sotrudnikov;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_11_amocrm_11_spravochnik_sotrudnikov FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_11_amocrm_11_spravochnik_sotrudnikov.f_223_id_polzovatelya IS 'ID пользователя / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_11_amocrm_11_spravochnik_sotrudnikov.f_224_imya_i_familiya_polzovatelya IS 'Имя и фамилия пользователя / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_11_amocrm_11_spravochnik_sotrudnikov.f_224_imya_i_familiya_polzovatelya_id IS 'Имя и фамилия пользователя / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_11_amocrm_11_spravochnik_sotrudnikov.f_225_priznak_aktivnogo_polzovatelya IS 'Признак активного пользователя / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_11_amocrm_11_spravochnik_sotrudnikov.f_226_id_gruppy_polzovatelya IS 'ID группы пользователя / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_11_amocrm_11_spravochnik_sotrudnikov.f_227_nazvanie_gruppy_polzovatelya IS 'Название группы пользователя / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_11_amocrm_11_spravochnik_sotrudnikov.f_227_nazvanie_gruppy_polzovatelya_id IS 'Название группы пользователя / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_11_amocrm_11_spravochnik_sotrudnikov.f_228_id_roli_polzovatelya IS 'ID роли пользователя / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_11_amocrm_11_spravochnik_sotrudnikov.f_229_nazvanie_roli_polzovatelya IS 'Название роли пользователя / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_11_amocrm_11_spravochnik_sotrudnikov.f_229_nazvanie_roli_polzovatelya_id IS 'Название роли пользователя / text; для справочника — ссылка на ID + отображаемое имя';
CREATE OR REPLACE FUNCTION validate_identity_11() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE parent_row source_records%ROWTYPE; matched boolean := false; BEGIN SELECT * INTO parent_row FROM source_records WHERE record_id=NEW.record_id; IF parent_row.identity_origin='source' THEN  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=11 AND source_field_number='223') THEN matched := true; IF NEW.f_223_id_polzovatelya IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID пользователя'; END IF; END IF;  IF NOT matched THEN RAISE EXCEPTION 'Source record key field is not registered for this section'; END IF; END IF; RETURN NEW; END; $$;
DROP TRIGGER IF EXISTS trg_validate_identity ON src_11_amocrm_11_spravochnik_sotrudnikov;
CREATE TRIGGER trg_validate_identity BEFORE INSERT OR UPDATE ON src_11_amocrm_11_spravochnik_sotrudnikov FOR EACH ROW EXECUTE FUNCTION validate_identity_11();
CREATE TABLE IF NOT EXISTS src_12_amocrm_12_spravochnik_voronki_i_etapov (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 12 CHECK(section_id=12),
 f_230_id_voronki_fiz_otdel text,
 f_231_nazvanie_voronki text,
 f_231_nazvanie_voronki_id text,
 f_232_id_etapa text,
 f_233_nazvanie_etapa text,
 f_233_nazvanie_etapa_id text,
 f_234_poryadkovyy_nomer_etapa bigint,
 f_235_tip_etapa text,
 f_235_tip_etapa_id text,
 f_236_priznak_sistemnogo_etapa boolean,
 f_237_priznak_vozmozhnosti_redaktirovani boolean,
 f_238_tsvet_etapa text,
 f_238_tsvet_etapa_id text,
 f_239_id_prichiny_otkaza text,
 f_240_nazvanie_prichiny_otkaza text,
 f_240_nazvanie_prichiny_otkaza_id text,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE
);
COMMENT ON TABLE src_12_amocrm_12_spravochnik_voronki_i_etapov IS 'amoCRM — 12. Справочник воронки и этапов';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_12_amocrm_12_spravochnik_voronki_i_etapov;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_12_amocrm_12_spravochnik_voronki_i_etapov FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_12_amocrm_12_spravochnik_voronki_i_etapov.f_230_id_voronki_fiz_otdel IS 'ID воронки «Физ. отдел» / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_12_amocrm_12_spravochnik_voronki_i_etapov.f_231_nazvanie_voronki IS 'Название воронки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_12_amocrm_12_spravochnik_voronki_i_etapov.f_231_nazvanie_voronki_id IS 'Название воронки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_12_amocrm_12_spravochnik_voronki_i_etapov.f_232_id_etapa IS 'ID этапа / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_12_amocrm_12_spravochnik_voronki_i_etapov.f_233_nazvanie_etapa IS 'Название этапа / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_12_amocrm_12_spravochnik_voronki_i_etapov.f_233_nazvanie_etapa_id IS 'Название этапа / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_12_amocrm_12_spravochnik_voronki_i_etapov.f_234_poryadkovyy_nomer_etapa IS 'Порядковый номер этапа / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_12_amocrm_12_spravochnik_voronki_i_etapov.f_235_tip_etapa IS 'Тип этапа / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_12_amocrm_12_spravochnik_voronki_i_etapov.f_235_tip_etapa_id IS 'Тип этапа / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_12_amocrm_12_spravochnik_voronki_i_etapov.f_236_priznak_sistemnogo_etapa IS 'Признак системного этапа / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_12_amocrm_12_spravochnik_voronki_i_etapov.f_237_priznak_vozmozhnosti_redaktirovani IS 'Признак возможности редактирования / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_12_amocrm_12_spravochnik_voronki_i_etapov.f_238_tsvet_etapa IS 'Цвет этапа / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_12_amocrm_12_spravochnik_voronki_i_etapov.f_238_tsvet_etapa_id IS 'Цвет этапа / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_12_amocrm_12_spravochnik_voronki_i_etapov.f_239_id_prichiny_otkaza IS 'ID причины отказа / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_12_amocrm_12_spravochnik_voronki_i_etapov.f_240_nazvanie_prichiny_otkaza IS 'Название причины отказа / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_12_amocrm_12_spravochnik_voronki_i_etapov.f_240_nazvanie_prichiny_otkaza_id IS 'Название причины отказа / text; для справочника — ссылка на ID + отображаемое имя';
CREATE OR REPLACE FUNCTION validate_identity_12() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE parent_row source_records%ROWTYPE; matched boolean := false; BEGIN SELECT * INTO parent_row FROM source_records WHERE record_id=NEW.record_id; IF parent_row.identity_origin='source' THEN  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=12 AND source_field_number='230') THEN matched := true; IF NEW.f_230_id_voronki_fiz_otdel IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID воронки «Физ. отдел»'; END IF; END IF;  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=12 AND source_field_number='232') THEN matched := true; IF NEW.f_232_id_etapa IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID этапа'; END IF; END IF;  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=12 AND source_field_number='239') THEN matched := true; IF NEW.f_239_id_prichiny_otkaza IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID причины отказа'; END IF; END IF;  IF NOT matched THEN RAISE EXCEPTION 'Source record key field is not registered for this section'; END IF; END IF; RETURN NEW; END; $$;
DROP TRIGGER IF EXISTS trg_validate_identity ON src_12_amocrm_12_spravochnik_voronki_i_etapov;
CREATE TRIGGER trg_validate_identity BEFORE INSERT OR UPDATE ON src_12_amocrm_12_spravochnik_voronki_i_etapov FOR EACH ROW EXECUTE FUNCTION validate_identity_12();
CREATE TABLE IF NOT EXISTS src_13_amocrm_13_spravochnik_polzovatelskih_poley (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 13 CHECK(section_id=13),
 f_241_id_polya text,
 f_242_nazvanie_polya text,
 f_242_nazvanie_polya_id text,
 f_243_kod_polya text,
 f_243_kod_polya_id text,
 f_244_tip_polya text,
 f_244_tip_polya_id text,
 f_245_tip_sushchnosti_polya text,
 f_245_tip_sushchnosti_polya_id text,
 f_246_id_gruppy_poley text,
 f_247_nazvanie_gruppy_poley text,
 f_247_nazvanie_gruppy_poley_id text,
 f_248_poryadok_otobrazheniya_polya text,
 f_248_poryadok_otobrazheniya_polya_id text,
 f_249_id_dopustimogo_znacheniya_polya text,
 f_250_nazvanie_dopustimogo_znacheniya text,
 f_250_nazvanie_dopustimogo_znacheniya_id text,
 f_251_priznak_sistemnogo_polya boolean,
 f_252_priznak_obyazatelnosti_polya_v_crm boolean,
 f_253_id_etapov_na_kotoryh_pole_obyazate text,
 f_254_priznak_dostupnosti_redaktirovaniy boolean,
 f_255_priznak_mnozhestvennogo_znacheniya boolean,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE
);
COMMENT ON TABLE src_13_amocrm_13_spravochnik_polzovatelskih_poley IS 'amoCRM — 13. Справочник пользовательских полей';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_13_amocrm_13_spravochnik_polzovatelskih_poley;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_13_amocrm_13_spravochnik_polzovatelskih_poley FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_13_amocrm_13_spravochnik_polzovatelskih_poley.f_241_id_polya IS 'ID поля / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_13_amocrm_13_spravochnik_polzovatelskih_poley.f_242_nazvanie_polya IS 'Название поля / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_13_amocrm_13_spravochnik_polzovatelskih_poley.f_242_nazvanie_polya_id IS 'Название поля / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_13_amocrm_13_spravochnik_polzovatelskih_poley.f_243_kod_polya IS 'Код поля / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_13_amocrm_13_spravochnik_polzovatelskih_poley.f_243_kod_polya_id IS 'Код поля / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_13_amocrm_13_spravochnik_polzovatelskih_poley.f_244_tip_polya IS 'Тип поля / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_13_amocrm_13_spravochnik_polzovatelskih_poley.f_244_tip_polya_id IS 'Тип поля / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_13_amocrm_13_spravochnik_polzovatelskih_poley.f_245_tip_sushchnosti_polya IS 'Тип сущности поля / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_13_amocrm_13_spravochnik_polzovatelskih_poley.f_245_tip_sushchnosti_polya_id IS 'Тип сущности поля / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_13_amocrm_13_spravochnik_polzovatelskih_poley.f_246_id_gruppy_poley IS 'ID группы полей / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_13_amocrm_13_spravochnik_polzovatelskih_poley.f_247_nazvanie_gruppy_poley IS 'Название группы полей / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_13_amocrm_13_spravochnik_polzovatelskih_poley.f_247_nazvanie_gruppy_poley_id IS 'Название группы полей / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_13_amocrm_13_spravochnik_polzovatelskih_poley.f_248_poryadok_otobrazheniya_polya IS 'Порядок отображения поля / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_13_amocrm_13_spravochnik_polzovatelskih_poley.f_248_poryadok_otobrazheniya_polya_id IS 'Порядок отображения поля / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_13_amocrm_13_spravochnik_polzovatelskih_poley.f_249_id_dopustimogo_znacheniya_polya IS 'ID допустимого значения поля / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_13_amocrm_13_spravochnik_polzovatelskih_poley.f_250_nazvanie_dopustimogo_znacheniya IS 'Название допустимого значения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_13_amocrm_13_spravochnik_polzovatelskih_poley.f_250_nazvanie_dopustimogo_znacheniya_id IS 'Название допустимого значения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_13_amocrm_13_spravochnik_polzovatelskih_poley.f_251_priznak_sistemnogo_polya IS 'Признак системного поля / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_13_amocrm_13_spravochnik_polzovatelskih_poley.f_252_priznak_obyazatelnosti_polya_v_crm IS 'Признак обязательности поля в CRM / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_13_amocrm_13_spravochnik_polzovatelskih_poley.f_253_id_etapov_na_kotoryh_pole_obyazate IS 'ID этапов, на которых поле обязательно / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_13_amocrm_13_spravochnik_polzovatelskih_poley.f_254_priznak_dostupnosti_redaktirovaniy IS 'Признак доступности редактирования / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_13_amocrm_13_spravochnik_polzovatelskih_poley.f_255_priznak_mnozhestvennogo_znacheniya IS 'Признак множественного значения / boolean (true/false/null если неизвестно)';
CREATE OR REPLACE FUNCTION validate_identity_13() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE parent_row source_records%ROWTYPE; matched boolean := false; BEGIN SELECT * INTO parent_row FROM source_records WHERE record_id=NEW.record_id; IF parent_row.identity_origin='source' THEN  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=13 AND source_field_number='241') THEN matched := true; IF NEW.f_241_id_polya IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID поля'; END IF; END IF;  IF NOT matched THEN RAISE EXCEPTION 'Source record key field is not registered for this section'; END IF; END IF; RETURN NEW; END; $$;
DROP TRIGGER IF EXISTS trg_validate_identity ON src_13_amocrm_13_spravochnik_polzovatelskih_poley;
CREATE TRIGGER trg_validate_identity BEFORE INSERT OR UPDATE ON src_13_amocrm_13_spravochnik_polzovatelskih_poley FOR EACH ROW EXECUTE FUNCTION validate_identity_13();
CREATE TABLE IF NOT EXISTS src_14_amocrm_14_spravochnik_tipov_zadach_i_sobyt (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 14 CHECK(section_id=14),
 f_256_id_tipa_zadachi text,
 f_257_nazvanie_tipa_zadachi text,
 f_257_nazvanie_tipa_zadachi_id text,
 f_258_id_ili_sistemnyy_klyuch_tipa_sobyt text,
 f_259_nazvanie_tipa_sobytiya text,
 f_259_nazvanie_tipa_sobytiya_id text,
 f_260_tip_sushchnosti_k_kotoroy_otnosits text,
 f_260_tip_sushchnosti_k_kotoroy_otnosits_id text,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE
);
COMMENT ON TABLE src_14_amocrm_14_spravochnik_tipov_zadach_i_sobyt IS 'amoCRM — 14. Справочник типов задач и событий';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_14_amocrm_14_spravochnik_tipov_zadach_i_sobyt;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_14_amocrm_14_spravochnik_tipov_zadach_i_sobyt FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_14_amocrm_14_spravochnik_tipov_zadach_i_sobyt.f_256_id_tipa_zadachi IS 'ID типа задачи / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_14_amocrm_14_spravochnik_tipov_zadach_i_sobyt.f_257_nazvanie_tipa_zadachi IS 'Название типа задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_14_amocrm_14_spravochnik_tipov_zadach_i_sobyt.f_257_nazvanie_tipa_zadachi_id IS 'Название типа задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_14_amocrm_14_spravochnik_tipov_zadach_i_sobyt.f_258_id_ili_sistemnyy_klyuch_tipa_sobyt IS 'ID или системный ключ типа события / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_14_amocrm_14_spravochnik_tipov_zadach_i_sobyt.f_259_nazvanie_tipa_sobytiya IS 'Название типа события / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_14_amocrm_14_spravochnik_tipov_zadach_i_sobyt.f_259_nazvanie_tipa_sobytiya_id IS 'Название типа события / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_14_amocrm_14_spravochnik_tipov_zadach_i_sobyt.f_260_tip_sushchnosti_k_kotoroy_otnosits IS 'Тип сущности, к которой относится событие / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_14_amocrm_14_spravochnik_tipov_zadach_i_sobyt.f_260_tip_sushchnosti_k_kotoroy_otnosits_id IS 'Тип сущности, к которой относится событие / text; для справочника — ссылка на ID + отображаемое имя';
CREATE OR REPLACE FUNCTION validate_identity_14() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE parent_row source_records%ROWTYPE; matched boolean := false; BEGIN SELECT * INTO parent_row FROM source_records WHERE record_id=NEW.record_id; IF parent_row.identity_origin='source' THEN  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=14 AND source_field_number='256') THEN matched := true; IF NEW.f_256_id_tipa_zadachi IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID типа задачи'; END IF; END IF;  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=14 AND source_field_number='258') THEN matched := true; IF NEW.f_258_id_ili_sistemnyy_klyuch_tipa_sobyt IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID или системный ключ типа события'; END IF; END IF;  IF NOT matched THEN RAISE EXCEPTION 'Source record key field is not registered for this section'; END IF; END IF; RETURN NEW; END; $$;
DROP TRIGGER IF EXISTS trg_validate_identity ON src_14_amocrm_14_spravochnik_tipov_zadach_i_sobyt;
CREATE TRIGGER trg_validate_identity BEFORE INSERT OR UPDATE ON src_14_amocrm_14_spravochnik_tipov_zadach_i_sobyt FOR EACH ROW EXECUTE FUNCTION validate_identity_14();
CREATE TABLE IF NOT EXISTS src_15_amocrm_15_kakie_dannye_formiruem_sami (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 15 CHECK(section_id=15),
 f_261_normalizovannyy_nomer_telefona_kli_original text,
 f_261_normalizovannyy_nomer_telefona_kli_normalized text,
 f_262_edinyy_identifikator_klienta_v_nas text,
 f_263_priznak_aktivnogo_klienta boolean,
 f_264_priznak_klienta_v_ottoke boolean,
 f_265_data_pervoy_uspeshnoy_sdelki_at timestamptz,
 f_265_data_pervoy_uspeshnoy_sdelki_date date,
 f_266_data_posledney_uspeshnoy_sdelki_at timestamptz,
 f_266_data_posledney_uspeshnoy_sdelki_date date,
 f_267_kolichestvo_uspeshnyh_sdelok_klien text,
 f_267_kolichestvo_uspeshnyh_sdelok_klien_id text,
 f_268_kolichestvo_otkrytyh_sdelok_klient text,
 f_268_kolichestvo_otkrytyh_sdelok_klient_id text,
 f_269_kolichestvo_proigrannyh_sdelok_kli text,
 f_269_kolichestvo_proigrannyh_sdelok_kli_id text,
 f_270_summa_byudzhetov_uspeshnyh_sdelok numeric(14,2),
 f_271_sredniy_chek_klienta numeric(14,2),
 f_272_sredniy_interval_mezhdu_zakazami bigint,
 f_273_kolichestvo_dney_s_posledney_pokup bigint,
 f_274_data_poslednego_vzaimodeystviya_at timestamptz,
 f_274_data_poslednego_vzaimodeystviya_date date,
 f_275_nalichie_otkrytoy_sdelki_na_moment boolean,
 f_276_nalichie_uspeshnoy_sdelki_za_predy boolean,
 f_277_fakticheskoe_dostizhenie_etapa text,
 f_277_fakticheskoe_dostizhenie_etapa_id text,
 f_278_raschetnoe_dostizhenie_propushchen text,
 f_278_raschetnoe_dostizhenie_propushchen_id text,
 f_279_data_fakticheskogo_dostizheniya_et_at timestamptz,
 f_279_data_fakticheskogo_dostizheniya_et_date date,
 f_280_otvetstvennyy_na_moment_dostizheni text,
 f_280_otvetstvennyy_na_moment_dostizheni_id text,
 f_281_osnovanie_zacheta_raschetnogo_etap text,
 f_281_osnovanie_zacheta_raschetnogo_etap_id text,
 f_282_priznak_primenimosti_reglamenta_et boolean,
 f_283_prodolzhitelnost_nahozhdeniya_na_e bigint,
 f_284_prodolzhitelnost_tsikla_sdelki bigint,
 f_285_kolichestvo_perehodov_mezhdu_etapa text,
 f_285_kolichestvo_perehodov_mezhdu_etapa_id text,
 f_286_kolichestvo_smen_otvetstvennogo text,
 f_286_kolichestvo_smen_otvetstvennogo_id text,
 f_287_kolichestvo_perenosov_zadachi text,
 f_287_kolichestvo_perenosov_zadachi_id text,
 f_288_priznak_prosrochki_zadachi boolean,
 f_289_prodolzhitelnost_prosrochki bigint,
 f_290_tip_primechaniya_ruchnoe_sistemnoe text,
 f_290_tip_primechaniya_ruchnoe_sistemnoe_id text,
 f_291_dostovernost_privyazki_k_kontaktu numeric,
 f_292_dostovernost_privyazki_k_sdelke numeric,
 f_293_metod_ustanovleniya_svyazi text,
 f_293_metod_ustanovleniya_svyazi_id text,
 f_294_kontrolnaya_summa_ishodnoy_zapisi numeric(14,2),
 f_295_kontrolnaya_summa_znachimyh_biznes numeric(14,2),
 f_296_nomer_soderzhatelnoy_versii_zapisi text,
 f_296_nomer_soderzhatelnoy_versii_zapisi_id text,
 f_297_data_nachala_deystviya_versii_at timestamptz,
 f_297_data_nachala_deystviya_versii_date date,
 f_298_data_okonchaniya_deystviya_versii_at timestamptz,
 f_298_data_okonchaniya_deystviya_versii_date date,
 f_299_priznak_obyazatelnosti_polya_po_re boolean,
 f_300_edinaya_hronologiya_sobytiy_klient text,
 f_300_edinaya_hronologiya_sobytiy_klient_id text,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE,
CHECK (f_265_data_pervoy_uspeshnoy_sdelki_at IS NULL OR f_265_data_pervoy_uspeshnoy_sdelki_date IS NULL),
CHECK (f_266_data_posledney_uspeshnoy_sdelki_at IS NULL OR f_266_data_posledney_uspeshnoy_sdelki_date IS NULL),
CHECK (f_274_data_poslednego_vzaimodeystviya_at IS NULL OR f_274_data_poslednego_vzaimodeystviya_date IS NULL),
CHECK (f_279_data_fakticheskogo_dostizheniya_et_at IS NULL OR f_279_data_fakticheskogo_dostizheniya_et_date IS NULL),
CHECK (f_297_data_nachala_deystviya_versii_at IS NULL OR f_297_data_nachala_deystviya_versii_date IS NULL),
CHECK (f_298_data_okonchaniya_deystviya_versii_at IS NULL OR f_298_data_okonchaniya_deystviya_versii_date IS NULL)
);
COMMENT ON TABLE src_15_amocrm_15_kakie_dannye_formiruem_sami IS 'amoCRM — 15. Какие данные формируем сами';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_15_amocrm_15_kakie_dannye_formiruem_sami;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_15_amocrm_15_kakie_dannye_formiruem_sami FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_261_normalizovannyy_nomer_telefona_kli_original IS 'Нормализованный номер телефона клиента / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_261_normalizovannyy_nomer_telefona_kli_normalized IS 'Нормализованный номер телефона клиента / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_262_edinyy_identifikator_klienta_v_nas IS 'Единый идентификатор клиента в нашей системе / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_263_priznak_aktivnogo_klienta IS 'Признак активного клиента / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_264_priznak_klienta_v_ottoke IS 'Признак клиента в оттоке / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_265_data_pervoy_uspeshnoy_sdelki_at IS 'Дата первой успешной сделки / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_265_data_pervoy_uspeshnoy_sdelki_date IS 'Дата первой успешной сделки / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_266_data_posledney_uspeshnoy_sdelki_at IS 'Дата последней успешной сделки / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_266_data_posledney_uspeshnoy_sdelki_date IS 'Дата последней успешной сделки / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_267_kolichestvo_uspeshnyh_sdelok_klien IS 'Количество успешных сделок клиента / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_267_kolichestvo_uspeshnyh_sdelok_klien_id IS 'Количество успешных сделок клиента / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_268_kolichestvo_otkrytyh_sdelok_klient IS 'Количество открытых сделок клиента / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_268_kolichestvo_otkrytyh_sdelok_klient_id IS 'Количество открытых сделок клиента / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_269_kolichestvo_proigrannyh_sdelok_kli IS 'Количество проигранных сделок клиента / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_269_kolichestvo_proigrannyh_sdelok_kli_id IS 'Количество проигранных сделок клиента / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_270_summa_byudzhetov_uspeshnyh_sdelok IS 'Сумма бюджетов успешных сделок клиента / numeric(14,2), RUB; если это сумма';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_271_sredniy_chek_klienta IS 'Средний чек клиента / numeric(14,2), RUB; если это сумма';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_272_sredniy_interval_mezhdu_zakazami IS 'Средний интервал между заказами / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_273_kolichestvo_dney_s_posledney_pokup IS 'Количество дней с последней покупки / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_274_data_poslednego_vzaimodeystviya_at IS 'Дата последнего взаимодействия / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_274_data_poslednego_vzaimodeystviya_date IS 'Дата последнего взаимодействия / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_275_nalichie_otkrytoy_sdelki_na_moment IS 'Наличие открытой сделки на момент взаимодействия / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_276_nalichie_uspeshnoy_sdelki_za_predy IS 'Наличие успешной сделки за предыдущие 350 дней на момент взаимодействия / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_277_fakticheskoe_dostizhenie_etapa IS 'Фактическое достижение этапа / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_277_fakticheskoe_dostizhenie_etapa_id IS 'Фактическое достижение этапа / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_278_raschetnoe_dostizhenie_propushchen IS 'Расчётное достижение пропущенного этапа / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_278_raschetnoe_dostizhenie_propushchen_id IS 'Расчётное достижение пропущенного этапа / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_279_data_fakticheskogo_dostizheniya_et_at IS 'Дата фактического достижения этапа / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_279_data_fakticheskogo_dostizheniya_et_date IS 'Дата фактического достижения этапа / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_280_otvetstvennyy_na_moment_dostizheni IS 'Ответственный на момент достижения этапа / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_280_otvetstvennyy_na_moment_dostizheni_id IS 'Ответственный на момент достижения этапа / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_281_osnovanie_zacheta_raschetnogo_etap IS 'Основание зачёта расчётного этапа / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_281_osnovanie_zacheta_raschetnogo_etap_id IS 'Основание зачёта расчётного этапа / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_282_priznak_primenimosti_reglamenta_et IS 'Признак применимости регламента этапа / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_283_prodolzhitelnost_nahozhdeniya_na_e IS 'Продолжительность нахождения на этапе / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_284_prodolzhitelnost_tsikla_sdelki IS 'Продолжительность цикла сделки / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_285_kolichestvo_perehodov_mezhdu_etapa IS 'Количество переходов между этапами / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_285_kolichestvo_perehodov_mezhdu_etapa_id IS 'Количество переходов между этапами / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_286_kolichestvo_smen_otvetstvennogo IS 'Количество смен ответственного / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_286_kolichestvo_smen_otvetstvennogo_id IS 'Количество смен ответственного / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_287_kolichestvo_perenosov_zadachi IS 'Количество переносов задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_287_kolichestvo_perenosov_zadachi_id IS 'Количество переносов задачи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_288_priznak_prosrochki_zadachi IS 'Признак просрочки задачи / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_289_prodolzhitelnost_prosrochki IS 'Продолжительность просрочки / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_290_tip_primechaniya_ruchnoe_sistemnoe IS 'Тип примечания — ручное, системное, интеграционное / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_290_tip_primechaniya_ruchnoe_sistemnoe_id IS 'Тип примечания — ручное, системное, интеграционное / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_291_dostovernost_privyazki_k_kontaktu IS 'Достоверность привязки к контакту / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_292_dostovernost_privyazki_k_sdelke IS 'Достоверность привязки к сделке / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_293_metod_ustanovleniya_svyazi IS 'Метод установления связи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_293_metod_ustanovleniya_svyazi_id IS 'Метод установления связи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_294_kontrolnaya_summa_ishodnoy_zapisi IS 'Контрольная сумма исходной записи / numeric(14,2), RUB; если это сумма';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_295_kontrolnaya_summa_znachimyh_biznes IS 'Контрольная сумма значимых бизнес-данных / numeric(14,2), RUB; если это сумма';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_296_nomer_soderzhatelnoy_versii_zapisi IS 'Номер содержательной версии записи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_296_nomer_soderzhatelnoy_versii_zapisi_id IS 'Номер содержательной версии записи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_297_data_nachala_deystviya_versii_at IS 'Дата начала действия версии / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_297_data_nachala_deystviya_versii_date IS 'Дата начала действия версии / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_298_data_okonchaniya_deystviya_versii_at IS 'Дата окончания действия версии / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_298_data_okonchaniya_deystviya_versii_date IS 'Дата окончания действия версии / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_299_priznak_obyazatelnosti_polya_po_re IS 'Признак обязательности поля по регламенту компании / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_300_edinaya_hronologiya_sobytiy_klient IS 'Единая хронология событий клиента / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_15_amocrm_15_kakie_dannye_formiruem_sami.f_300_edinaya_hronologiya_sobytiy_klient_id IS 'Единая хронология событий клиента / text; для справочника — ссылка на ID + отображаемое имя';
CREATE TABLE IF NOT EXISTS src_16_amocrm_16_kakie_pokazateli_rasschityvaem (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 16 CHECK(section_id=16),
 f_301_kolichestvo_novyh_kontaktov text,
 f_301_kolichestvo_novyh_kontaktov_id text,
 f_302_kolichestvo_novyh_sdelok text,
 f_302_kolichestvo_novyh_sdelok_id text,
 f_303_kolichestvo_tselevyh_sdelok text,
 f_303_kolichestvo_tselevyh_sdelok_id text,
 f_304_kolichestvo_netselevyh_sdelok text,
 f_304_kolichestvo_netselevyh_sdelok_id text,
 f_305_kolichestvo_sdelok_v_rabote bigint,
 f_306_kolichestvo_kvalifitsirovannyh_sde text,
 f_306_kolichestvo_kvalifitsirovannyh_sde_id text,
 f_307_kolichestvo_zapisannyh_uborok text,
 f_307_kolichestvo_zapisannyh_uborok_id text,
 f_308_kolichestvo_podtverzhdennyh_uborok text,
 f_308_kolichestvo_podtverzhdennyh_uborok_id text,
 f_309_kolichestvo_sostoyavshihsya_uborok text,
 f_309_kolichestvo_sostoyavshihsya_uborok_id text,
 f_310_kolichestvo_uspeshno_realizovannyh text,
 f_310_kolichestvo_uspeshno_realizovannyh_id text,
 f_311_kolichestvo_proigrannyh_sdelok text,
 f_311_kolichestvo_proigrannyh_sdelok_id text,
 f_312_kolichestvo_otmenennyh_uborok text,
 f_312_kolichestvo_otmenennyh_uborok_id text,
 f_313_konversiya_mezhdu_etapami numeric,
 f_314_obshchaya_konversiya_sdelok numeric,
 f_315_kogortnaya_konversiya numeric,
 f_316_konversiya_po_menedzheram numeric,
 f_317_konversiya_po_istochnikam numeric,
 f_318_konversiya_po_vidam_uslug numeric,
 f_319_summa_byudzhetov_novyh_sdelok numeric(14,2),
 f_320_summa_byudzhetov_zapisannyh_uborok numeric(14,2),
 f_321_summa_byudzhetov_sostoyavshihsya_u numeric(14,2),
 f_322_summa_byudzhetov_uspeshno_realizov numeric(14,2),
 f_323_summa_byudzhetov_proigrannyh_sdelo numeric(14,2),
 f_324_sredniy_chek numeric(14,2),
 f_325_srednyaya_prodolzhitelnost_tsikla bigint,
 f_326_srednyaya_prodolzhitelnost_nahozhd bigint,
 f_327_kolichestvo_povtornyh_zakazov text,
 f_327_kolichestvo_povtornyh_zakazov_id text,
 f_328_dolya_povtornyh_zakazov numeric,
 f_329_kolichestvo_vernuvshihsya_klientov text,
 f_329_kolichestvo_vernuvshihsya_klientov_id text,
 f_330_kolichestvo_aktivnyh_klientov text,
 f_330_kolichestvo_aktivnyh_klientov_id text,
 f_331_kolichestvo_klientov_v_ottoke bigint,
 f_332_razmer_zakreplennoy_klientskoy_baz text,
 f_332_razmer_zakreplennoy_klientskoy_baz_id text,
 f_333_kolichestvo_sozdannyh_zadach text,
 f_333_kolichestvo_sozdannyh_zadach_id text,
 f_334_kolichestvo_vypolnennyh_zadach text,
 f_334_kolichestvo_vypolnennyh_zadach_id text,
 f_335_kolichestvo_nevypolnennyh_zadach text,
 f_335_kolichestvo_nevypolnennyh_zadach_id text,
 f_336_kolichestvo_prosrochennyh_zadach text,
 f_336_kolichestvo_prosrochennyh_zadach_id text,
 f_337_dolya_zadach_vypolnennyh_vovremya numeric,
 f_338_kolichestvo_perenesennyh_zadach text,
 f_338_kolichestvo_perenesennyh_zadach_id text,
 f_339_kolichestvo_sdelok_bez_sleduyushch bigint,
 f_340_kolichestvo_sdelok_bez_dvizheniya bigint,
 f_341_kolichestvo_ruchnyh_primechaniy_me text,
 f_341_kolichestvo_ruchnyh_primechaniy_me_id text,
 f_342_kolichestvo_vhodyashchih_zvonkov_v text,
 f_342_kolichestvo_vhodyashchih_zvonkov_v_id text,
 f_343_kolichestvo_ishodyashchih_zvonkov text,
 f_343_kolichestvo_ishodyashchih_zvonkov_id text,
 f_344_kolichestvo_otvechennyh_zvonkov_v text,
 f_344_kolichestvo_otvechennyh_zvonkov_v_id text,
 f_345_kolichestvo_propushchennyh_zvonkov text,
 f_345_kolichestvo_propushchennyh_zvonkov_id text,
 f_346_prodolzhitelnost_razgovorov_po_dan bigint,
 f_347_raspredelenie_sdelok_po_prichinam text,
 f_347_raspredelenie_sdelok_po_prichinam_id text,
 f_348_kolichestvo_prodannyh_dopolnitelny text,
 f_348_kolichestvo_prodannyh_dopolnitelny_id text,
 f_349_kolichestvo_prodazh_himchistki text,
 f_349_kolichestvo_prodazh_himchistki_id text,
 f_350_kolichestvo_peredach_sdelok_mezhdu text,
 f_350_kolichestvo_peredach_sdelok_mezhdu_id text,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE
);
COMMENT ON TABLE src_16_amocrm_16_kakie_pokazateli_rasschityvaem IS 'amoCRM — 16. Какие показатели рассчитываем';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_16_amocrm_16_kakie_pokazateli_rasschityvaem;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_16_amocrm_16_kakie_pokazateli_rasschityvaem FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_301_kolichestvo_novyh_kontaktov IS 'Количество новых контактов / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_301_kolichestvo_novyh_kontaktov_id IS 'Количество новых контактов / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_302_kolichestvo_novyh_sdelok IS 'Количество новых сделок / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_302_kolichestvo_novyh_sdelok_id IS 'Количество новых сделок / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_303_kolichestvo_tselevyh_sdelok IS 'Количество целевых сделок / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_303_kolichestvo_tselevyh_sdelok_id IS 'Количество целевых сделок / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_304_kolichestvo_netselevyh_sdelok IS 'Количество нецелевых сделок / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_304_kolichestvo_netselevyh_sdelok_id IS 'Количество нецелевых сделок / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_305_kolichestvo_sdelok_v_rabote IS 'Количество сделок в работе / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_306_kolichestvo_kvalifitsirovannyh_sde IS 'Количество квалифицированных сделок / КП / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_306_kolichestvo_kvalifitsirovannyh_sde_id IS 'Количество квалифицированных сделок / КП / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_307_kolichestvo_zapisannyh_uborok IS 'Количество записанных уборок / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_307_kolichestvo_zapisannyh_uborok_id IS 'Количество записанных уборок / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_308_kolichestvo_podtverzhdennyh_uborok IS 'Количество подтверждённых уборок / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_308_kolichestvo_podtverzhdennyh_uborok_id IS 'Количество подтверждённых уборок / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_309_kolichestvo_sostoyavshihsya_uborok IS 'Количество состоявшихся уборок / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_309_kolichestvo_sostoyavshihsya_uborok_id IS 'Количество состоявшихся уборок / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_310_kolichestvo_uspeshno_realizovannyh IS 'Количество успешно реализованных сделок / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_310_kolichestvo_uspeshno_realizovannyh_id IS 'Количество успешно реализованных сделок / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_311_kolichestvo_proigrannyh_sdelok IS 'Количество проигранных сделок / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_311_kolichestvo_proigrannyh_sdelok_id IS 'Количество проигранных сделок / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_312_kolichestvo_otmenennyh_uborok IS 'Количество отменённых уборок / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_312_kolichestvo_otmenennyh_uborok_id IS 'Количество отменённых уборок / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_313_konversiya_mezhdu_etapami IS 'Конверсия между этапами / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_314_obshchaya_konversiya_sdelok IS 'Общая конверсия сделок / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_315_kogortnaya_konversiya IS 'Когортная конверсия / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_316_konversiya_po_menedzheram IS 'Конверсия по менеджерам / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_317_konversiya_po_istochnikam IS 'Конверсия по источникам / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_318_konversiya_po_vidam_uslug IS 'Конверсия по видам услуг / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_319_summa_byudzhetov_novyh_sdelok IS 'Сумма бюджетов новых сделок / numeric(14,2), RUB; если это сумма';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_320_summa_byudzhetov_zapisannyh_uborok IS 'Сумма бюджетов записанных уборок / numeric(14,2), RUB; если это сумма';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_321_summa_byudzhetov_sostoyavshihsya_u IS 'Сумма бюджетов состоявшихся уборок / numeric(14,2), RUB; если это сумма';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_322_summa_byudzhetov_uspeshno_realizov IS 'Сумма бюджетов успешно реализованных сделок / numeric(14,2), RUB; если это сумма';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_323_summa_byudzhetov_proigrannyh_sdelo IS 'Сумма бюджетов проигранных сделок / numeric(14,2), RUB; если это сумма';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_324_sredniy_chek IS 'Средний чек / numeric(14,2), RUB; если это сумма';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_325_srednyaya_prodolzhitelnost_tsikla IS 'Средняя продолжительность цикла продажи / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_326_srednyaya_prodolzhitelnost_nahozhd IS 'Средняя продолжительность нахождения на этапе / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_327_kolichestvo_povtornyh_zakazov IS 'Количество повторных заказов / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_327_kolichestvo_povtornyh_zakazov_id IS 'Количество повторных заказов / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_328_dolya_povtornyh_zakazov IS 'Доля повторных заказов / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_329_kolichestvo_vernuvshihsya_klientov IS 'Количество вернувшихся клиентов / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_329_kolichestvo_vernuvshihsya_klientov_id IS 'Количество вернувшихся клиентов / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_330_kolichestvo_aktivnyh_klientov IS 'Количество активных клиентов / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_330_kolichestvo_aktivnyh_klientov_id IS 'Количество активных клиентов / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_331_kolichestvo_klientov_v_ottoke IS 'Количество клиентов в оттоке / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_332_razmer_zakreplennoy_klientskoy_baz IS 'Размер закреплённой клиентской базы / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_332_razmer_zakreplennoy_klientskoy_baz_id IS 'Размер закреплённой клиентской базы / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_333_kolichestvo_sozdannyh_zadach IS 'Количество созданных задач / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_333_kolichestvo_sozdannyh_zadach_id IS 'Количество созданных задач / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_334_kolichestvo_vypolnennyh_zadach IS 'Количество выполненных задач / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_334_kolichestvo_vypolnennyh_zadach_id IS 'Количество выполненных задач / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_335_kolichestvo_nevypolnennyh_zadach IS 'Количество невыполненных задач / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_335_kolichestvo_nevypolnennyh_zadach_id IS 'Количество невыполненных задач / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_336_kolichestvo_prosrochennyh_zadach IS 'Количество просроченных задач / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_336_kolichestvo_prosrochennyh_zadach_id IS 'Количество просроченных задач / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_337_dolya_zadach_vypolnennyh_vovremya IS 'Доля задач, выполненных вовремя / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_338_kolichestvo_perenesennyh_zadach IS 'Количество перенесённых задач / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_338_kolichestvo_perenesennyh_zadach_id IS 'Количество перенесённых задач / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_339_kolichestvo_sdelok_bez_sleduyushch IS 'Количество сделок без следующей задачи / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_340_kolichestvo_sdelok_bez_dvizheniya IS 'Количество сделок без движения / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_341_kolichestvo_ruchnyh_primechaniy_me IS 'Количество ручных примечаний менеджеров / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_341_kolichestvo_ruchnyh_primechaniy_me_id IS 'Количество ручных примечаний менеджеров / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_342_kolichestvo_vhodyashchih_zvonkov_v IS 'Количество входящих звонков в CRM / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_342_kolichestvo_vhodyashchih_zvonkov_v_id IS 'Количество входящих звонков в CRM / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_343_kolichestvo_ishodyashchih_zvonkov IS 'Количество исходящих звонков в CRM / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_343_kolichestvo_ishodyashchih_zvonkov_id IS 'Количество исходящих звонков в CRM / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_344_kolichestvo_otvechennyh_zvonkov_v IS 'Количество отвеченных звонков в CRM / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_344_kolichestvo_otvechennyh_zvonkov_v_id IS 'Количество отвеченных звонков в CRM / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_345_kolichestvo_propushchennyh_zvonkov IS 'Количество пропущенных звонков в CRM / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_345_kolichestvo_propushchennyh_zvonkov_id IS 'Количество пропущенных звонков в CRM / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_346_prodolzhitelnost_razgovorov_po_dan IS 'Продолжительность разговоров по данным CRM / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_347_raspredelenie_sdelok_po_prichinam IS 'Распределение сделок по причинам отказа / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_347_raspredelenie_sdelok_po_prichinam_id IS 'Распределение сделок по причинам отказа / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_348_kolichestvo_prodannyh_dopolnitelny IS 'Количество проданных дополнительных услуг / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_348_kolichestvo_prodannyh_dopolnitelny_id IS 'Количество проданных дополнительных услуг / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_349_kolichestvo_prodazh_himchistki IS 'Количество продаж химчистки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_349_kolichestvo_prodazh_himchistki_id IS 'Количество продаж химчистки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_350_kolichestvo_peredach_sdelok_mezhdu IS 'Количество передач сделок между менеджерами / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_16_amocrm_16_kakie_pokazateli_rasschityvaem.f_350_kolichestvo_peredach_sdelok_mezhdu_id IS 'Количество передач сделок между менеджерами / text; для справочника — ссылка на ID + отображаемое имя';
CREATE TABLE IF NOT EXISTS src_17_radist_1_dannye_soobshcheniya_radist (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 17 CHECK(section_id=17),
 f_001_id_soobshcheniya_radist text,
 f_002_id_soobshcheniya_v_messendzhere text,
 f_003_id_soobshcheniya_amocrm text,
 f_004_id_chata_radist text,
 f_005_id_chata_v_messendzhere text,
 f_006_id_kanala_radist text,
 f_007_nazvanie_kanala text,
 f_007_nazvanie_kanala_id text,
 f_008_messendzher_max_telegram text,
 f_008_messendzher_max_telegram_id text,
 f_009_data_otpravki_at timestamptz,
 f_009_data_otpravki_date date,
 f_010_vremya_otpravki text,
 f_010_vremya_otpravki_id text,
 f_011_napravlenie_soobshcheniya text,
 f_011_napravlenie_soobshcheniya_id text,
 f_012_tekst_soobshcheniya text,
 f_012_tekst_soobshcheniya_id text,
 f_013_tip_soobshcheniya text,
 f_013_tip_soobshcheniya_id text,
 f_014_data_i_vremya_dostavki_at timestamptz,
 f_014_data_i_vremya_dostavki_date date,
 f_015_data_i_vremya_prochteniya_at timestamptz,
 f_015_data_i_vremya_prochteniya_date date,
 f_016_id_soobshcheniya_na_kotoroe_otvech text,
 f_017_nalichie_izobrazheniya boolean,
 f_018_nalichie_dokumenta boolean,
 f_019_nalichie_video boolean,
 f_020_nalichie_golosovogo_soobshcheniya boolean,
 f_021_nazvanie_vlozhennogo_fayla text,
 f_021_nazvanie_vlozhennogo_fayla_id text,
 f_022_razmer_vlozhennogo_fayla text,
 f_022_razmer_vlozhennogo_fayla_id text,
 f_023_podpis_k_vlozheniyu text,
 f_023_podpis_k_vlozheniyu_id text,
 f_024_ssylka_na_vlozhenie text,
 f_024_ssylka_na_vlozhenie_id text,
 f_025_oshibka_otpravki_soobshcheniya text,
 f_025_oshibka_otpravki_soobshcheniya_id text,
 f_026_priznak_avtomaticheskogo_soobshche boolean,
 f_027_priznak_massovoy_rassylki boolean,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE,
CHECK (f_009_data_otpravki_at IS NULL OR f_009_data_otpravki_date IS NULL),
CHECK (f_014_data_i_vremya_dostavki_at IS NULL OR f_014_data_i_vremya_dostavki_date IS NULL),
CHECK (f_015_data_i_vremya_prochteniya_at IS NULL OR f_015_data_i_vremya_prochteniya_date IS NULL)
);
COMMENT ON TABLE src_17_radist_1_dannye_soobshcheniya_radist IS 'Radist — 1. Данные сообщения Radist';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_17_radist_1_dannye_soobshcheniya_radist;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_17_radist_1_dannye_soobshcheniya_radist FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_001_id_soobshcheniya_radist IS 'ID сообщения Radist / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_002_id_soobshcheniya_v_messendzhere IS 'ID сообщения в мессенджере / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_003_id_soobshcheniya_amocrm IS 'ID сообщения amoCRM / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_004_id_chata_radist IS 'ID чата Radist / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_005_id_chata_v_messendzhere IS 'ID чата в мессенджере / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_006_id_kanala_radist IS 'ID канала Radist / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_007_nazvanie_kanala IS 'Название канала / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_007_nazvanie_kanala_id IS 'Название канала / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_008_messendzher_max_telegram IS 'Мессенджер (MAX / Telegram) / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_008_messendzher_max_telegram_id IS 'Мессенджер (MAX / Telegram) / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_009_data_otpravki_at IS 'Дата отправки / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_009_data_otpravki_date IS 'Дата отправки / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_010_vremya_otpravki IS 'Время отправки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_010_vremya_otpravki_id IS 'Время отправки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_011_napravlenie_soobshcheniya IS 'Направление сообщения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_011_napravlenie_soobshcheniya_id IS 'Направление сообщения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_012_tekst_soobshcheniya IS 'Текст сообщения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_012_tekst_soobshcheniya_id IS 'Текст сообщения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_013_tip_soobshcheniya IS 'Тип сообщения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_013_tip_soobshcheniya_id IS 'Тип сообщения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_014_data_i_vremya_dostavki_at IS 'Дата и время доставки / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_014_data_i_vremya_dostavki_date IS 'Дата и время доставки / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_015_data_i_vremya_prochteniya_at IS 'Дата и время прочтения / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_015_data_i_vremya_prochteniya_date IS 'Дата и время прочтения / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_016_id_soobshcheniya_na_kotoroe_otvech IS 'ID сообщения, на которое отвечают / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_017_nalichie_izobrazheniya IS 'Наличие изображения / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_018_nalichie_dokumenta IS 'Наличие документа / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_019_nalichie_video IS 'Наличие видео / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_020_nalichie_golosovogo_soobshcheniya IS 'Наличие голосового сообщения / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_021_nazvanie_vlozhennogo_fayla IS 'Название вложенного файла / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_021_nazvanie_vlozhennogo_fayla_id IS 'Название вложенного файла / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_022_razmer_vlozhennogo_fayla IS 'Размер вложенного файла / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_022_razmer_vlozhennogo_fayla_id IS 'Размер вложенного файла / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_023_podpis_k_vlozheniyu IS 'Подпись к вложению / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_023_podpis_k_vlozheniyu_id IS 'Подпись к вложению / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_024_ssylka_na_vlozhenie IS 'Ссылка на вложение / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_024_ssylka_na_vlozhenie_id IS 'Ссылка на вложение / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_025_oshibka_otpravki_soobshcheniya IS 'Ошибка отправки сообщения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_025_oshibka_otpravki_soobshcheniya_id IS 'Ошибка отправки сообщения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_026_priznak_avtomaticheskogo_soobshche IS 'Признак автоматического сообщения / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_17_radist_1_dannye_soobshcheniya_radist.f_027_priznak_massovoy_rassylki IS 'Признак массовой рассылки / boolean (true/false/null если неизвестно)';
CREATE OR REPLACE FUNCTION validate_identity_17() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE parent_row source_records%ROWTYPE; matched boolean := false; BEGIN SELECT * INTO parent_row FROM source_records WHERE record_id=NEW.record_id; IF parent_row.identity_origin='source' THEN  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=17 AND source_field_number='1') THEN matched := true; IF NEW.f_001_id_soobshcheniya_radist IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID сообщения Radist'; END IF; END IF;  IF NOT matched THEN RAISE EXCEPTION 'Source record key field is not registered for this section'; END IF; END IF; RETURN NEW; END; $$;
DROP TRIGGER IF EXISTS trg_validate_identity ON src_17_radist_1_dannye_soobshcheniya_radist;
CREATE TRIGGER trg_validate_identity BEFORE INSERT OR UPDATE ON src_17_radist_1_dannye_soobshcheniya_radist FOR EACH ROW EXECUTE FUNCTION validate_identity_17();
CREATE TABLE IF NOT EXISTS src_18_radist_2_dannye_klienta (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 18 CHECK(section_id=18),
 f_028_id_kontakta_radist text,
 f_029_imya_kontakta_radist text,
 f_029_imya_kontakta_radist_id text,
 f_030_telefon_kontakta_radist_original text,
 f_030_telefon_kontakta_radist_normalized text,
 f_031_telefon_iz_chata_radist_original text,
 f_031_telefon_iz_chata_radist_normalized text,
 f_032_telegram_user_id text,
 f_033_telegram_username text,
 f_033_telegram_username_id text,
 f_034_max_user_id text,
 f_035_ssylka_na_sotsialnyy_profil text,
 f_035_ssylka_na_sotsialnyy_profil_id text,
 f_036_spisok_chatov_klienta jsonb,
 f_037_id_kontakta_amocrm text,
 f_038_imya_kontakta_amocrm text,
 f_038_imya_kontakta_amocrm_id text,
 f_039_telefony_kontakta_amocrm_original text,
 f_039_telefony_kontakta_amocrm_normalized text,
 f_040_telegram_id_iz_kartochki_amocrm text,
 f_041_telegram_username_iz_kartochki_amo text,
 f_041_telegram_username_iz_kartochki_amo_id text,
 f_042_normalizovannyy_nomer_telefona_original text,
 f_042_normalizovannyy_nomer_telefona_normalized text,
 f_043_sposob_sopostavleniya_kontakta text,
 f_043_sposob_sopostavleniya_kontakta_id text,
 f_044_dostovernost_sopostavleniya_kontak numeric,
 f_045_alternativnye_kontakty_kandidaty text,
 f_045_alternativnye_kontakty_kandidaty_id text,
 f_046_prichina_otsutstviya_svyazi_s_kont text,
 f_046_prichina_otsutstviya_svyazi_s_kont_id text,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE
);
COMMENT ON TABLE src_18_radist_2_dannye_klienta IS 'Radist — 2. Данные клиента';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_18_radist_2_dannye_klienta;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_18_radist_2_dannye_klienta FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_028_id_kontakta_radist IS 'ID контакта Radist / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_029_imya_kontakta_radist IS 'Имя контакта Radist / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_029_imya_kontakta_radist_id IS 'Имя контакта Radist / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_030_telefon_kontakta_radist_original IS 'Телефон контакта Radist / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_030_telefon_kontakta_radist_normalized IS 'Телефон контакта Radist / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_031_telefon_iz_chata_radist_original IS 'Телефон из чата Radist / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_031_telefon_iz_chata_radist_normalized IS 'Телефон из чата Radist / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_032_telegram_user_id IS 'Telegram User ID / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_033_telegram_username IS 'Telegram username / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_033_telegram_username_id IS 'Telegram username / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_034_max_user_id IS 'MAX User ID / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_035_ssylka_na_sotsialnyy_profil IS 'Ссылка на социальный профиль / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_035_ssylka_na_sotsialnyy_profil_id IS 'Ссылка на социальный профиль / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_036_spisok_chatov_klienta IS 'Список чатов клиента / jsonb / массив объектов; исходную структуру не терять';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_037_id_kontakta_amocrm IS 'ID контакта amoCRM / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_038_imya_kontakta_amocrm IS 'Имя контакта amoCRM / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_038_imya_kontakta_amocrm_id IS 'Имя контакта amoCRM / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_039_telefony_kontakta_amocrm_original IS 'Телефоны контакта amoCRM / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_039_telefony_kontakta_amocrm_normalized IS 'Телефоны контакта amoCRM / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_040_telegram_id_iz_kartochki_amocrm IS 'Telegram ID из карточки amoCRM / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_041_telegram_username_iz_kartochki_amo IS 'Telegram username из карточки amoCRM / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_041_telegram_username_iz_kartochki_amo_id IS 'Telegram username из карточки amoCRM / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_042_normalizovannyy_nomer_telefona_original IS 'Нормализованный номер телефона / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_042_normalizovannyy_nomer_telefona_normalized IS 'Нормализованный номер телефона / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_043_sposob_sopostavleniya_kontakta IS 'Способ сопоставления контакта / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_043_sposob_sopostavleniya_kontakta_id IS 'Способ сопоставления контакта / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_044_dostovernost_sopostavleniya_kontak IS 'Достоверность сопоставления контакта / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_045_alternativnye_kontakty_kandidaty IS 'Альтернативные контакты-кандидаты / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_045_alternativnye_kontakty_kandidaty_id IS 'Альтернативные контакты-кандидаты / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_046_prichina_otsutstviya_svyazi_s_kont IS 'Причина отсутствия связи с контактом / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_18_radist_2_dannye_klienta.f_046_prichina_otsutstviya_svyazi_s_kont_id IS 'Причина отсутствия связи с контактом / text; для справочника — ссылка на ID + отображаемое имя';
CREATE OR REPLACE FUNCTION validate_identity_18() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE parent_row source_records%ROWTYPE; matched boolean := false; BEGIN SELECT * INTO parent_row FROM source_records WHERE record_id=NEW.record_id; IF parent_row.identity_origin='source' THEN  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=18 AND source_field_number='28') THEN matched := true; IF NEW.f_028_id_kontakta_radist IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID контакта Radist'; END IF; END IF;  IF NOT matched THEN RAISE EXCEPTION 'Source record key field is not registered for this section'; END IF; END IF; RETURN NEW; END; $$;
DROP TRIGGER IF EXISTS trg_validate_identity ON src_18_radist_2_dannye_klienta;
CREATE TRIGGER trg_validate_identity BEFORE INSERT OR UPDATE ON src_18_radist_2_dannye_klienta FOR EACH ROW EXECUTE FUNCTION validate_identity_18();
CREATE TABLE IF NOT EXISTS src_19_radist_3_dannye_menedzhera (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 19 CHECK(section_id=19),
 f_047_id_avtora_soobshcheniya_radist text,
 f_048_vneshniy_id_avtora_radist text,
 f_049_imya_avtora_soobshcheniya text,
 f_049_imya_avtora_soobshcheniya_id text,
 f_050_user_id_avtora_radist text,
 f_051_id_polzovatelya_sozdavshego_sobyti text,
 f_052_id_fakticheskogo_menedzhera_amocrm text,
 f_053_fio_fakticheskogo_menedzhera text,
 f_053_fio_fakticheskogo_menedzhera_id text,
 f_054_id_otvetstvennogo_za_sdelku text,
 f_055_fio_otvetstvennogo_za_sdelku text,
 f_055_fio_otvetstvennogo_za_sdelku_id text,
 f_056_id_otvetstvennogo_za_kontakt text,
 f_057_sposob_opredeleniya_fakticheskogo text,
 f_057_sposob_opredeleniya_fakticheskogo_id text,
 f_058_dostovernost_opredeleniya_avtora numeric,
 f_059_prichina_otsutstviya_avtora text,
 f_059_prichina_otsutstviya_avtora_id text,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE
);
COMMENT ON TABLE src_19_radist_3_dannye_menedzhera IS 'Radist — 3. Данные менеджера';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_19_radist_3_dannye_menedzhera;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_19_radist_3_dannye_menedzhera FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_19_radist_3_dannye_menedzhera.f_047_id_avtora_soobshcheniya_radist IS 'ID автора сообщения Radist / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_19_radist_3_dannye_menedzhera.f_048_vneshniy_id_avtora_radist IS 'Внешний ID автора Radist / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_19_radist_3_dannye_menedzhera.f_049_imya_avtora_soobshcheniya IS 'Имя автора сообщения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_19_radist_3_dannye_menedzhera.f_049_imya_avtora_soobshcheniya_id IS 'Имя автора сообщения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_19_radist_3_dannye_menedzhera.f_050_user_id_avtora_radist IS 'User ID автора Radist / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_19_radist_3_dannye_menedzhera.f_051_id_polzovatelya_sozdavshego_sobyti IS 'ID пользователя, создавшего событие amoCRM / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_19_radist_3_dannye_menedzhera.f_052_id_fakticheskogo_menedzhera_amocrm IS 'ID фактического менеджера amoCRM / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_19_radist_3_dannye_menedzhera.f_053_fio_fakticheskogo_menedzhera IS 'ФИО фактического менеджера / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_19_radist_3_dannye_menedzhera.f_053_fio_fakticheskogo_menedzhera_id IS 'ФИО фактического менеджера / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_19_radist_3_dannye_menedzhera.f_054_id_otvetstvennogo_za_sdelku IS 'ID ответственного за сделку / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_19_radist_3_dannye_menedzhera.f_055_fio_otvetstvennogo_za_sdelku IS 'ФИО ответственного за сделку / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_19_radist_3_dannye_menedzhera.f_055_fio_otvetstvennogo_za_sdelku_id IS 'ФИО ответственного за сделку / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_19_radist_3_dannye_menedzhera.f_056_id_otvetstvennogo_za_kontakt IS 'ID ответственного за контакт / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_19_radist_3_dannye_menedzhera.f_057_sposob_opredeleniya_fakticheskogo IS 'Способ определения фактического автора / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_19_radist_3_dannye_menedzhera.f_057_sposob_opredeleniya_fakticheskogo_id IS 'Способ определения фактического автора / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_19_radist_3_dannye_menedzhera.f_058_dostovernost_opredeleniya_avtora IS 'Достоверность определения автора / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_19_radist_3_dannye_menedzhera.f_059_prichina_otsutstviya_avtora IS 'Причина отсутствия автора / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_19_radist_3_dannye_menedzhera.f_059_prichina_otsutstviya_avtora_id IS 'Причина отсутствия автора / text; для справочника — ссылка на ID + отображаемое имя';
CREATE OR REPLACE FUNCTION validate_identity_19() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE parent_row source_records%ROWTYPE; matched boolean := false; BEGIN SELECT * INTO parent_row FROM source_records WHERE record_id=NEW.record_id; IF parent_row.identity_origin='source' THEN  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=19 AND source_field_number='47') THEN matched := true; IF NEW.f_047_id_avtora_soobshcheniya_radist IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID автора сообщения Radist'; END IF; END IF;  IF NOT matched THEN RAISE EXCEPTION 'Source record key field is not registered for this section'; END IF; END IF; RETURN NEW; END; $$;
DROP TRIGGER IF EXISTS trg_validate_identity ON src_19_radist_3_dannye_menedzhera;
CREATE TRIGGER trg_validate_identity BEFORE INSERT OR UPDATE ON src_19_radist_3_dannye_menedzhera FOR EACH ROW EXECUTE FUNCTION validate_identity_19();
CREATE TABLE IF NOT EXISTS src_20_radist_4_dannye_besedy_amocrm (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 20 CHECK(section_id=20),
 f_060_id_besedy_amocrm_talk_id text,
 f_061_id_chata_amocrm text,
 f_062_id_kontakta_svyazannogo_s_besedoy text,
 f_063_id_sdelki_svyazannoy_s_besedoy text,
 f_064_data_i_vremya_sozdaniya_besedy_at timestamptz,
 f_064_data_i_vremya_sozdaniya_besedy_date date,
 f_065_data_i_vremya_poslednego_izmeneniy_at timestamptz,
 f_065_data_i_vremya_poslednego_izmeneniy_date date,
 f_066_data_i_vremya_zakrytiya_besedy_at timestamptz,
 f_066_data_i_vremya_zakrytiya_besedy_date date,
 f_067_status_besedy text,
 f_067_status_besedy_id text,
 f_068_istochnik_besedy text,
 f_068_istochnik_besedy_id text,
 f_069_id_sobytiya_vhodyashchego_soobshch text,
 f_070_id_sobytiya_ishodyashchego_soobshc text,
 f_071_sposob_sopostavleniya_soobshcheniy text,
 f_071_sposob_sopostavleniya_soobshcheniy_id text,
 f_072_dostovernost_svyazi_soobshcheniya numeric,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE,
CHECK (f_064_data_i_vremya_sozdaniya_besedy_at IS NULL OR f_064_data_i_vremya_sozdaniya_besedy_date IS NULL),
CHECK (f_065_data_i_vremya_poslednego_izmeneniy_at IS NULL OR f_065_data_i_vremya_poslednego_izmeneniy_date IS NULL),
CHECK (f_066_data_i_vremya_zakrytiya_besedy_at IS NULL OR f_066_data_i_vremya_zakrytiya_besedy_date IS NULL)
);
COMMENT ON TABLE src_20_radist_4_dannye_besedy_amocrm IS 'Radist — 4. Данные беседы amoCRM';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_20_radist_4_dannye_besedy_amocrm;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_20_radist_4_dannye_besedy_amocrm FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_20_radist_4_dannye_besedy_amocrm.f_060_id_besedy_amocrm_talk_id IS 'ID беседы amoCRM (`talk_id`) / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_20_radist_4_dannye_besedy_amocrm.f_061_id_chata_amocrm IS 'ID чата amoCRM / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_20_radist_4_dannye_besedy_amocrm.f_062_id_kontakta_svyazannogo_s_besedoy IS 'ID контакта, связанного с беседой / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_20_radist_4_dannye_besedy_amocrm.f_063_id_sdelki_svyazannoy_s_besedoy IS 'ID сделки, связанной с беседой / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_20_radist_4_dannye_besedy_amocrm.f_064_data_i_vremya_sozdaniya_besedy_at IS 'Дата и время создания беседы / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_20_radist_4_dannye_besedy_amocrm.f_064_data_i_vremya_sozdaniya_besedy_date IS 'Дата и время создания беседы / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_20_radist_4_dannye_besedy_amocrm.f_065_data_i_vremya_poslednego_izmeneniy_at IS 'Дата и время последнего изменения беседы / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_20_radist_4_dannye_besedy_amocrm.f_065_data_i_vremya_poslednego_izmeneniy_date IS 'Дата и время последнего изменения беседы / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_20_radist_4_dannye_besedy_amocrm.f_066_data_i_vremya_zakrytiya_besedy_at IS 'Дата и время закрытия беседы / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_20_radist_4_dannye_besedy_amocrm.f_066_data_i_vremya_zakrytiya_besedy_date IS 'Дата и время закрытия беседы / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_20_radist_4_dannye_besedy_amocrm.f_067_status_besedy IS 'Статус беседы / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_20_radist_4_dannye_besedy_amocrm.f_067_status_besedy_id IS 'Статус беседы / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_20_radist_4_dannye_besedy_amocrm.f_068_istochnik_besedy IS 'Источник беседы / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_20_radist_4_dannye_besedy_amocrm.f_068_istochnik_besedy_id IS 'Источник беседы / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_20_radist_4_dannye_besedy_amocrm.f_069_id_sobytiya_vhodyashchego_soobshch IS 'ID события входящего сообщения / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_20_radist_4_dannye_besedy_amocrm.f_070_id_sobytiya_ishodyashchego_soobshc IS 'ID события исходящего сообщения / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_20_radist_4_dannye_besedy_amocrm.f_071_sposob_sopostavleniya_soobshcheniy IS 'Способ сопоставления сообщения с беседой / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_20_radist_4_dannye_besedy_amocrm.f_071_sposob_sopostavleniya_soobshcheniy_id IS 'Способ сопоставления сообщения с беседой / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_20_radist_4_dannye_besedy_amocrm.f_072_dostovernost_svyazi_soobshcheniya IS 'Достоверность связи сообщения с беседой / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
CREATE OR REPLACE FUNCTION validate_identity_20() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE parent_row source_records%ROWTYPE; matched boolean := false; BEGIN SELECT * INTO parent_row FROM source_records WHERE record_id=NEW.record_id; IF parent_row.identity_origin='source' THEN  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=20 AND source_field_number='60') THEN matched := true; IF NEW.f_060_id_besedy_amocrm_talk_id IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID беседы amoCRM (`talk_id`)'; END IF; END IF;  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=20 AND source_field_number='61') THEN matched := true; IF NEW.f_061_id_chata_amocrm IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID чата amoCRM'; END IF; END IF;  IF NOT matched THEN RAISE EXCEPTION 'Source record key field is not registered for this section'; END IF; END IF; RETURN NEW; END; $$;
DROP TRIGGER IF EXISTS trg_validate_identity ON src_20_radist_4_dannye_besedy_amocrm;
CREATE TRIGGER trg_validate_identity BEFORE INSERT OR UPDATE ON src_20_radist_4_dannye_besedy_amocrm FOR EACH ROW EXECUTE FUNCTION validate_identity_20();
CREATE TABLE IF NOT EXISTS src_21_radist_5_dannye_sdelki_amocrm (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 21 CHECK(section_id=21),
 f_073_id_sdelki text,
 f_074_nazvanie_sdelki text,
 f_074_nazvanie_sdelki_id text,
 f_075_id_voronki text,
 f_076_nazvanie_voronki text,
 f_076_nazvanie_voronki_id text,
 f_077_data_i_vremya_sozdaniya_sdelki_at timestamptz,
 f_077_data_i_vremya_sozdaniya_sdelki_date date,
 f_078_data_i_vremya_zakrytiya_sdelki_at timestamptz,
 f_078_data_i_vremya_zakrytiya_sdelki_date date,
 f_079_tekushchiy_etap_sdelki text,
 f_079_tekushchiy_etap_sdelki_id text,
 f_080_etap_sdelki_na_moment_soobshcheniy text,
 f_080_etap_sdelki_na_moment_soobshcheniy_id text,
 f_081_data_i_vremya_perehoda_na_etap_at timestamptz,
 f_081_data_i_vremya_perehoda_na_etap_date date,
 f_082_byudzhet_sdelki numeric(14,2),
 f_083_vid_uborki text,
 f_083_vid_uborki_id text,
 f_084_ploshchad_pomeshcheniya text,
 f_084_ploshchad_pomeshcheniya_id text,
 f_085_data_uborki_at timestamptz,
 f_085_data_uborki_date date,
 f_086_vremya_uborki text,
 f_086_vremya_uborki_id text,
 f_087_prichina_zakrytiya_sdelki text,
 f_087_prichina_zakrytiya_sdelki_id text,
 f_088_rezultat_sdelki text,
 f_088_rezultat_sdelki_id text,
 f_089_nalichie_otkrytoy_sdelki_na_moment boolean,
 f_090_kolichestvo_otkrytyh_sdelok_na_mom text,
 f_090_kolichestvo_otkrytyh_sdelok_na_mom_id text,
 f_091_kolichestvo_uspeshnyh_sdelok_za_pr text,
 f_091_kolichestvo_uspeshnyh_sdelok_za_pr_id text,
 f_092_id_posledney_uspeshnoy_sdelki text,
 f_093_data_posledney_uspeshnoy_sdelki_at timestamptz,
 f_093_data_posledney_uspeshnoy_sdelki_date date,
 f_094_id_posledney_zakrytoy_sdelki text,
 f_095_kolichestvo_dney_s_posledney_uspes bigint,
 f_096_kolichestvo_dney_do_uborki bigint,
 f_097_kolichestvo_dney_posle_uborki bigint,
 f_098_ishodnyy_id_sdelki_svyazannoy_s_so text,
 f_099_itogovyy_id_sdelki_vybrannoy_algor text,
 f_100_sposob_sopostavleniya_so_sdelkoy text,
 f_100_sposob_sopostavleniya_so_sdelkoy_id text,
 f_101_dostovernost_sopostavleniya_so_sde numeric,
 f_102_alternativnye_sdelki_kandidaty text,
 f_102_alternativnye_sdelki_kandidaty_id text,
 f_103_prichina_otsutstviya_svyazi_so_sde text,
 f_103_prichina_otsutstviya_svyazi_so_sde_id text,
 f_104_prinadlezhnost_soobshcheniya_voron text,
 f_104_prinadlezhnost_soobshcheniya_voron_id text,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE,
CHECK (f_077_data_i_vremya_sozdaniya_sdelki_at IS NULL OR f_077_data_i_vremya_sozdaniya_sdelki_date IS NULL),
CHECK (f_078_data_i_vremya_zakrytiya_sdelki_at IS NULL OR f_078_data_i_vremya_zakrytiya_sdelki_date IS NULL),
CHECK (f_081_data_i_vremya_perehoda_na_etap_at IS NULL OR f_081_data_i_vremya_perehoda_na_etap_date IS NULL),
CHECK (f_085_data_uborki_at IS NULL OR f_085_data_uborki_date IS NULL),
CHECK (f_093_data_posledney_uspeshnoy_sdelki_at IS NULL OR f_093_data_posledney_uspeshnoy_sdelki_date IS NULL)
);
COMMENT ON TABLE src_21_radist_5_dannye_sdelki_amocrm IS 'Radist — 5. Данные сделки amoCRM';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_21_radist_5_dannye_sdelki_amocrm;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_21_radist_5_dannye_sdelki_amocrm FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_073_id_sdelki IS 'ID сделки / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_074_nazvanie_sdelki IS 'Название сделки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_074_nazvanie_sdelki_id IS 'Название сделки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_075_id_voronki IS 'ID воронки / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_076_nazvanie_voronki IS 'Название воронки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_076_nazvanie_voronki_id IS 'Название воронки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_077_data_i_vremya_sozdaniya_sdelki_at IS 'Дата и время создания сделки / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_077_data_i_vremya_sozdaniya_sdelki_date IS 'Дата и время создания сделки / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_078_data_i_vremya_zakrytiya_sdelki_at IS 'Дата и время закрытия сделки / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_078_data_i_vremya_zakrytiya_sdelki_date IS 'Дата и время закрытия сделки / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_079_tekushchiy_etap_sdelki IS 'Текущий этап сделки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_079_tekushchiy_etap_sdelki_id IS 'Текущий этап сделки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_080_etap_sdelki_na_moment_soobshcheniy IS 'Этап сделки на момент сообщения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_080_etap_sdelki_na_moment_soobshcheniy_id IS 'Этап сделки на момент сообщения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_081_data_i_vremya_perehoda_na_etap_at IS 'Дата и время перехода на этап / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_081_data_i_vremya_perehoda_na_etap_date IS 'Дата и время перехода на этап / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_082_byudzhet_sdelki IS 'Бюджет сделки / numeric(14,2), RUB; если это сумма';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_083_vid_uborki IS 'Вид уборки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_083_vid_uborki_id IS 'Вид уборки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_084_ploshchad_pomeshcheniya IS 'Площадь помещения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_084_ploshchad_pomeshcheniya_id IS 'Площадь помещения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_085_data_uborki_at IS 'Дата уборки / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_085_data_uborki_date IS 'Дата уборки / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_086_vremya_uborki IS 'Время уборки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_086_vremya_uborki_id IS 'Время уборки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_087_prichina_zakrytiya_sdelki IS 'Причина закрытия сделки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_087_prichina_zakrytiya_sdelki_id IS 'Причина закрытия сделки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_088_rezultat_sdelki IS 'Результат сделки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_088_rezultat_sdelki_id IS 'Результат сделки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_089_nalichie_otkrytoy_sdelki_na_moment IS 'Наличие открытой сделки на момент сообщения / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_090_kolichestvo_otkrytyh_sdelok_na_mom IS 'Количество открытых сделок на момент сообщения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_090_kolichestvo_otkrytyh_sdelok_na_mom_id IS 'Количество открытых сделок на момент сообщения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_091_kolichestvo_uspeshnyh_sdelok_za_pr IS 'Количество успешных сделок за предыдущие 350 дней / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_091_kolichestvo_uspeshnyh_sdelok_za_pr_id IS 'Количество успешных сделок за предыдущие 350 дней / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_092_id_posledney_uspeshnoy_sdelki IS 'ID последней успешной сделки / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_093_data_posledney_uspeshnoy_sdelki_at IS 'Дата последней успешной сделки / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_093_data_posledney_uspeshnoy_sdelki_date IS 'Дата последней успешной сделки / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_094_id_posledney_zakrytoy_sdelki IS 'ID последней закрытой сделки / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_095_kolichestvo_dney_s_posledney_uspes IS 'Количество дней с последней успешной сделки / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_096_kolichestvo_dney_do_uborki IS 'Количество дней до уборки / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_097_kolichestvo_dney_posle_uborki IS 'Количество дней после уборки / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_098_ishodnyy_id_sdelki_svyazannoy_s_so IS 'Исходный ID сделки, связанной с сообщением / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_099_itogovyy_id_sdelki_vybrannoy_algor IS 'Итоговый ID сделки, выбранной алгоритмом / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_100_sposob_sopostavleniya_so_sdelkoy IS 'Способ сопоставления со сделкой / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_100_sposob_sopostavleniya_so_sdelkoy_id IS 'Способ сопоставления со сделкой / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_101_dostovernost_sopostavleniya_so_sde IS 'Достоверность сопоставления со сделкой / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_102_alternativnye_sdelki_kandidaty IS 'Альтернативные сделки-кандидаты / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_102_alternativnye_sdelki_kandidaty_id IS 'Альтернативные сделки-кандидаты / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_103_prichina_otsutstviya_svyazi_so_sde IS 'Причина отсутствия связи со сделкой / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_103_prichina_otsutstviya_svyazi_so_sde_id IS 'Причина отсутствия связи со сделкой / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_104_prinadlezhnost_soobshcheniya_voron IS 'Принадлежность сообщения воронке «Физ. отдел» / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_21_radist_5_dannye_sdelki_amocrm.f_104_prinadlezhnost_soobshcheniya_voron_id IS 'Принадлежность сообщения воронке «Физ. отдел» / text; для справочника — ссылка на ID + отображаемое имя';
CREATE OR REPLACE FUNCTION validate_identity_21() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE parent_row source_records%ROWTYPE; matched boolean := false; BEGIN SELECT * INTO parent_row FROM source_records WHERE record_id=NEW.record_id; IF parent_row.identity_origin='source' THEN  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=21 AND source_field_number='73') THEN matched := true; IF NEW.f_073_id_sdelki IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID сделки'; END IF; END IF;  IF NOT matched THEN RAISE EXCEPTION 'Source record key field is not registered for this section'; END IF; END IF; RETURN NEW; END; $$;
DROP TRIGGER IF EXISTS trg_validate_identity ON src_21_radist_5_dannye_sdelki_amocrm;
CREATE TRIGGER trg_validate_identity BEFORE INSERT OR UPDATE ON src_21_radist_5_dannye_sdelki_amocrm FOR EACH ROW EXECUTE FUNCTION validate_identity_21();
CREATE TABLE IF NOT EXISTS src_22_radist_6_dannye_dlya_formirovaniya_smyslov (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 22 CHECK(section_id=22),
 f_105_interval_posle_predydushchego_soob bigint,
 f_106_interval_posle_predydushchego_zvon bigint,
 f_107_interval_do_sleduyushchego_soobshc bigint,
 f_108_interval_do_sleduyushchego_zvonka bigint,
 f_109_napravlenie_predydushchey_kommunik text,
 f_109_napravlenie_predydushchey_kommunik_id text,
 f_110_smena_menedzhera text,
 f_110_smena_menedzhera_id text,
 f_111_smena_messendzhera text,
 f_111_smena_messendzhera_id text,
 f_112_smena_sdelki text,
 f_112_smena_sdelki_id text,
 f_113_smena_etapa_sdelki text,
 f_113_smena_etapa_sdelki_id text,
 f_114_priznak_povtornogo_privetstviya boolean,
 f_115_priznak_zaversheniya_obshcheniya boolean,
 f_116_priznak_otveta_na_ranee_zadannyy_v boolean,
 f_117_priznak_ispolzovaniya_shablona boolean,
 f_118_tip_ispolzovannogo_shablona text,
 f_118_tip_ispolzovannogo_shablona_id text,
 f_119_priznak_prodolzheniya_predydushche boolean,
 f_120_priznak_poyavleniya_novoy_tseli boolean,
 f_121_priznak_vozobnovleniya_starogo_dia boolean,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE
);
COMMENT ON TABLE src_22_radist_6_dannye_dlya_formirovaniya_smyslov IS 'Radist — 6. Данные для формирования смысловых диалогов';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_22_radist_6_dannye_dlya_formirovaniya_smyslov;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_22_radist_6_dannye_dlya_formirovaniya_smyslov FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_105_interval_posle_predydushchego_soob IS 'Интервал после предыдущего сообщения / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_106_interval_posle_predydushchego_zvon IS 'Интервал после предыдущего звонка / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_107_interval_do_sleduyushchego_soobshc IS 'Интервал до следующего сообщения / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_108_interval_do_sleduyushchego_zvonka IS 'Интервал до следующего звонка / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_109_napravlenie_predydushchey_kommunik IS 'Направление предыдущей коммуникации / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_109_napravlenie_predydushchey_kommunik_id IS 'Направление предыдущей коммуникации / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_110_smena_menedzhera IS 'Смена менеджера / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_110_smena_menedzhera_id IS 'Смена менеджера / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_111_smena_messendzhera IS 'Смена мессенджера / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_111_smena_messendzhera_id IS 'Смена мессенджера / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_112_smena_sdelki IS 'Смена сделки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_112_smena_sdelki_id IS 'Смена сделки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_113_smena_etapa_sdelki IS 'Смена этапа сделки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_113_smena_etapa_sdelki_id IS 'Смена этапа сделки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_114_priznak_povtornogo_privetstviya IS 'Признак повторного приветствия / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_115_priznak_zaversheniya_obshcheniya IS 'Признак завершения общения / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_116_priznak_otveta_na_ranee_zadannyy_v IS 'Признак ответа на ранее заданный вопрос / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_117_priznak_ispolzovaniya_shablona IS 'Признак использования шаблона / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_118_tip_ispolzovannogo_shablona IS 'Тип использованного шаблона / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_118_tip_ispolzovannogo_shablona_id IS 'Тип использованного шаблона / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_119_priznak_prodolzheniya_predydushche IS 'Признак продолжения предыдущей цели / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_120_priznak_poyavleniya_novoy_tseli IS 'Признак появления новой цели / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_22_radist_6_dannye_dlya_formirovaniya_smyslov.f_121_priznak_vozobnovleniya_starogo_dia IS 'Признак возобновления старого диалога / boolean (true/false/null если неизвестно)';
CREATE TABLE IF NOT EXISTS src_23_radist_7_dannye_smyslovogo_dialoga_do_osno (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 23 CHECK(section_id=23),
 f_122_unikalnyy_id_smyslovogo_dialoga text,
 f_123_poryadkovyy_nomer_dialoga bigint,
 f_124_tip_dialoga text,
 f_124_tip_dialoga_id text,
 f_125_osnovnaya_tsel_dialoga text,
 f_125_osnovnaya_tsel_dialoga_id text,
 f_126_dopolnitelnye_tseli_dialoga jsonb,
 f_127_initsiator_dialoga text,
 f_127_initsiator_dialoga_id text,
 f_128_data_i_vremya_nachala_dialoga_at timestamptz,
 f_128_data_i_vremya_nachala_dialoga_date date,
 f_129_data_i_vremya_okonchaniya_dialoga_at timestamptz,
 f_129_data_i_vremya_okonchaniya_dialoga_date date,
 f_130_id_pervoy_kommunikatsii_dialoga text,
 f_131_id_posledney_kommunikatsii_dialoga text,
 f_132_id_kontakta_dialoga text,
 f_133_id_sdelki_dialoga text,
 f_134_spisok_uchastnikov_dialoga jsonb,
 f_135_spisok_menedzherov_dialoga jsonb,
 f_136_spisok_kanalov_obshcheniya jsonb,
 f_137_spisok_tehnicheskih_besed_amocrm jsonb,
 f_138_spisok_soobshcheniy_radist jsonb,
 f_139_spisok_telefonnyh_zvonkov jsonb,
 f_140_kolichestvo_vhodyashchih_soobshche text,
 f_140_kolichestvo_vhodyashchih_soobshche_id text,
 f_141_kolichestvo_ishodyashchih_soobshch text,
 f_141_kolichestvo_ishodyashchih_soobshch_id text,
 f_142_kolichestvo_vhodyashchih_zvonkov text,
 f_142_kolichestvo_vhodyashchih_zvonkov_id text,
 f_143_kolichestvo_ishodyashchih_zvonkov text,
 f_143_kolichestvo_ishodyashchih_zvonkov_id text,
 f_144_prodolzhitelnost_dialoga bigint,
 f_145_status_dialoga text,
 f_145_status_dialoga_id text,
 f_146_rezultat_dialoga text,
 f_146_rezultat_dialoga_id text,
 f_147_ozhidaemoe_sleduyushchee_deystvie text,
 f_147_ozhidaemoe_sleduyushchee_deystvie_id text,
 f_148_dostignuta_li_tsel_dialoga text,
 f_148_dostignuta_li_tsel_dialoga_id text,
 f_149_obosnovanie_nachala_dialoga text,
 f_149_obosnovanie_nachala_dialoga_id text,
 f_150_obosnovanie_okonchaniya_dialoga text,
 f_150_obosnovanie_okonchaniya_dialoga_id text,
 f_151_obosnovanie_vybora_tseli text,
 f_151_obosnovanie_vybora_tseli_id text,
 f_152_dostovernost_opredeleniya_granits numeric,
 f_153_dostovernost_opredeleniya_tseli numeric,
 f_154_metod_klassifikatsii_dialoga text,
 f_154_metod_klassifikatsii_dialoga_id text,
 f_155_kratkoe_sostoyanie_dialoga_dlya_ez text,
 f_155_kratkoe_sostoyanie_dialoga_dlya_ez_id text,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE,
CHECK (f_128_data_i_vremya_nachala_dialoga_at IS NULL OR f_128_data_i_vremya_nachala_dialoga_date IS NULL),
CHECK (f_129_data_i_vremya_okonchaniya_dialoga_at IS NULL OR f_129_data_i_vremya_okonchaniya_dialoga_date IS NULL)
);
COMMENT ON TABLE src_23_radist_7_dannye_smyslovogo_dialoga_do_osno IS 'Radist — 7. Данные смыслового диалога — до основного аудита';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_23_radist_7_dannye_smyslovogo_dialoga_do_osno;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_23_radist_7_dannye_smyslovogo_dialoga_do_osno FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_122_unikalnyy_id_smyslovogo_dialoga IS 'Уникальный ID смыслового диалога / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_123_poryadkovyy_nomer_dialoga IS 'Порядковый номер диалога / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_124_tip_dialoga IS 'Тип диалога / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_124_tip_dialoga_id IS 'Тип диалога / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_125_osnovnaya_tsel_dialoga IS 'Основная цель диалога / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_125_osnovnaya_tsel_dialoga_id IS 'Основная цель диалога / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_126_dopolnitelnye_tseli_dialoga IS 'Дополнительные цели диалога / jsonb / массив объектов; исходную структуру не терять';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_127_initsiator_dialoga IS 'Инициатор диалога / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_127_initsiator_dialoga_id IS 'Инициатор диалога / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_128_data_i_vremya_nachala_dialoga_at IS 'Дата и время начала диалога / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_128_data_i_vremya_nachala_dialoga_date IS 'Дата и время начала диалога / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_129_data_i_vremya_okonchaniya_dialoga_at IS 'Дата и время окончания диалога / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_129_data_i_vremya_okonchaniya_dialoga_date IS 'Дата и время окончания диалога / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_130_id_pervoy_kommunikatsii_dialoga IS 'ID первой коммуникации диалога / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_131_id_posledney_kommunikatsii_dialoga IS 'ID последней коммуникации диалога / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_132_id_kontakta_dialoga IS 'ID контакта диалога / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_133_id_sdelki_dialoga IS 'ID сделки диалога / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_134_spisok_uchastnikov_dialoga IS 'Список участников диалога / jsonb / массив объектов; исходную структуру не терять';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_135_spisok_menedzherov_dialoga IS 'Список менеджеров диалога / jsonb / массив объектов; исходную структуру не терять';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_136_spisok_kanalov_obshcheniya IS 'Список каналов общения / jsonb / массив объектов; исходную структуру не терять';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_137_spisok_tehnicheskih_besed_amocrm IS 'Список технических бесед amoCRM / jsonb / массив объектов; исходную структуру не терять';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_138_spisok_soobshcheniy_radist IS 'Список сообщений Radist / jsonb / массив объектов; исходную структуру не терять';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_139_spisok_telefonnyh_zvonkov IS 'Список телефонных звонков / jsonb / массив объектов; исходную структуру не терять';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_140_kolichestvo_vhodyashchih_soobshche IS 'Количество входящих сообщений / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_140_kolichestvo_vhodyashchih_soobshche_id IS 'Количество входящих сообщений / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_141_kolichestvo_ishodyashchih_soobshch IS 'Количество исходящих сообщений / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_141_kolichestvo_ishodyashchih_soobshch_id IS 'Количество исходящих сообщений / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_142_kolichestvo_vhodyashchih_zvonkov IS 'Количество входящих звонков / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_142_kolichestvo_vhodyashchih_zvonkov_id IS 'Количество входящих звонков / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_143_kolichestvo_ishodyashchih_zvonkov IS 'Количество исходящих звонков / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_143_kolichestvo_ishodyashchih_zvonkov_id IS 'Количество исходящих звонков / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_144_prodolzhitelnost_dialoga IS 'Продолжительность диалога / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_145_status_dialoga IS 'Статус диалога / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_145_status_dialoga_id IS 'Статус диалога / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_146_rezultat_dialoga IS 'Результат диалога / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_146_rezultat_dialoga_id IS 'Результат диалога / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_147_ozhidaemoe_sleduyushchee_deystvie IS 'Ожидаемое следующее действие / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_147_ozhidaemoe_sleduyushchee_deystvie_id IS 'Ожидаемое следующее действие / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_148_dostignuta_li_tsel_dialoga IS 'Достигнута ли цель диалога / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_148_dostignuta_li_tsel_dialoga_id IS 'Достигнута ли цель диалога / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_149_obosnovanie_nachala_dialoga IS 'Обоснование начала диалога / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_149_obosnovanie_nachala_dialoga_id IS 'Обоснование начала диалога / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_150_obosnovanie_okonchaniya_dialoga IS 'Обоснование окончания диалога / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_150_obosnovanie_okonchaniya_dialoga_id IS 'Обоснование окончания диалога / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_151_obosnovanie_vybora_tseli IS 'Обоснование выбора цели / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_151_obosnovanie_vybora_tseli_id IS 'Обоснование выбора цели / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_152_dostovernost_opredeleniya_granits IS 'Достоверность определения границ / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_153_dostovernost_opredeleniya_tseli IS 'Достоверность определения цели / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_154_metod_klassifikatsii_dialoga IS 'Метод классификации диалога / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_154_metod_klassifikatsii_dialoga_id IS 'Метод классификации диалога / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_155_kratkoe_sostoyanie_dialoga_dlya_ez IS 'Краткое состояние диалога для ежедневного обновления / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_23_radist_7_dannye_smyslovogo_dialoga_do_osno.f_155_kratkoe_sostoyanie_dialoga_dlya_ez_id IS 'Краткое состояние диалога для ежедневного обновления / text; для справочника — ссылка на ID + отображаемое имя';
CREATE OR REPLACE FUNCTION validate_identity_23() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE parent_row source_records%ROWTYPE; matched boolean := false; BEGIN SELECT * INTO parent_row FROM source_records WHERE record_id=NEW.record_id; IF parent_row.identity_origin='source' THEN  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=23 AND source_field_number='122') THEN matched := true; IF NEW.f_122_unikalnyy_id_smyslovogo_dialoga IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field Уникальный ID смыслового диалога'; END IF; END IF;  IF NOT matched THEN RAISE EXCEPTION 'Source record key field is not registered for this section'; END IF; END IF; RETURN NEW; END; $$;
DROP TRIGGER IF EXISTS trg_validate_identity ON src_23_radist_7_dannye_smyslovogo_dialoga_do_osno;
CREATE TRIGGER trg_validate_identity BEFORE INSERT OR UPDATE ON src_23_radist_7_dannye_smyslovogo_dialoga_do_osno FOR EACH ROW EXECUTE FUNCTION validate_identity_23();
CREATE TABLE IF NOT EXISTS src_24_radist_8_dannye_osnovnogo_audita_dialoga (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 24 CHECK(section_id=24),
 f_156_vremya_reaktsii_na_obrashchenie_kl text,
 f_156_vremya_reaktsii_na_obrashchenie_kl_id text,
 f_157_soblyudenie_sla_reaktsii boolean,
 f_158_nalichie_otveta_na_obrashchenie boolean,
 f_159_nalichie_privetstviya boolean,
 f_160_nalichie_predstavleniya_menedzhera boolean,
 f_161_vyyavlenie_potrebnosti_klienta text,
 f_161_vyyavlenie_potrebnosti_klienta_id text,
 f_162_kvalifikatsiya_klienta text,
 f_162_kvalifikatsiya_klienta_id text,
 f_163_utochnenie_vida_uborki text,
 f_163_utochnenie_vida_uborki_id text,
 f_164_utochnenie_ploshchadi text,
 f_164_utochnenie_ploshchadi_id text,
 f_165_utochnenie_srokov_uborki text,
 f_165_utochnenie_srokov_uborki_id text,
 f_166_utochnenie_sostoyaniya_pomeshcheni text,
 f_166_utochnenie_sostoyaniya_pomeshcheni_id text,
 f_167_utochnenie_byudzheta_klienta numeric(14,2),
 f_168_prezentatsiya_uslugi text,
 f_168_prezentatsiya_uslugi_id text,
 f_169_obosnovanie_stoimosti text,
 f_169_obosnovanie_stoimosti_id text,
 f_170_otpravka_kommercheskogo_predlozhen text,
 f_170_otpravka_kommercheskogo_predlozhen_id text,
 f_171_dublirovanie_ustnogo_kp_tekstom text,
 f_171_dublirovanie_ustnogo_kp_tekstom_id text,
 f_172_vyyavlenie_vozrazheniy text,
 f_172_vyyavlenie_vozrazheniy_id text,
 f_173_rabota_s_vozrazheniyami text,
 f_173_rabota_s_vozrazheniyami_id text,
 f_174_predlozhenie_himchistki text,
 f_174_predlozhenie_himchistki_id text,
 f_175_predlozhenie_drugih_dopolnitelnyh text,
 f_175_predlozhenie_drugih_dopolnitelnyh_id text,
 f_176_soglasovanie_daty_uborki text,
 f_176_soglasovanie_daty_uborki_id text,
 f_177_zapis_na_uborku text,
 f_177_zapis_na_uborku_id text,
 f_178_podtverzhdenie_uborki_za_dva_dnya text,
 f_178_podtverzhdenie_uborki_za_dva_dnya_id text,
 f_179_predlozhenie_himchistki_pri_podtve text,
 f_179_predlozhenie_himchistki_pri_podtve_id text,
 f_180_soglasovanie_vremeni_priezda text,
 f_180_soglasovanie_vremeni_priezda_id text,
 f_181_povtornaya_popytka_svyazatsya_s_kl text,
 f_181_povtornaya_popytka_svyazatsya_s_kl_id text,
 f_182_kolichestvo_popytok_svyazatsya_s_k bigint,
 f_183_zapros_obratnoy_svyazi text,
 f_183_zapros_obratnoy_svyazi_id text,
 f_184_poluchenie_obratnoy_svyazi text,
 f_184_poluchenie_obratnoy_svyazi_id text,
 f_185_vyyavlenie_reklamatsii text,
 f_185_vyyavlenie_reklamatsii_id text,
 f_186_rabota_s_reklamatsiey text,
 f_186_rabota_s_reklamatsiey_id text,
 f_187_predlozhenie_povtornoy_uborki text,
 f_187_predlozhenie_povtornoy_uborki_id text,
 f_188_soglasovanie_sleduyushchego_deystv text,
 f_188_soglasovanie_sleduyushchego_deystv_id text,
 f_189_korrektnost_vedeniya_kommunikatsii text,
 f_189_korrektnost_vedeniya_kommunikatsii_id text,
 f_190_korrektnost_zapolneniya_amocrm text,
 f_190_korrektnost_zapolneniya_amocrm_id text,
 f_191_soblyudenie_primenimogo_reglamenta boolean,
 f_192_konkretnoe_narushenie_reglamenta text,
 f_192_konkretnoe_narushenie_reglamenta_id text,
 f_193_id_menedzhera_dopustivshego_narush text,
 f_194_id_kommunikatsii_s_narusheniem text,
 f_195_tsitata_podtverzhdayushchaya_narus text,
 f_195_tsitata_podtverzhdayushchaya_narus_id text,
 f_196_prichina_nevypolneniya_kriteriya text,
 f_196_prichina_nevypolneniya_kriteriya_id text,
 f_197_otsenka_kachestva_dialoga numeric,
 f_198_risk_poteri_klienta text,
 f_198_risk_poteri_klienta_id text,
 f_199_rekomendatsiya_rukovoditelyu text,
 f_199_rekomendatsiya_rukovoditelyu_id text,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE
);
COMMENT ON TABLE src_24_radist_8_dannye_osnovnogo_audita_dialoga IS 'Radist — 8. Данные основного аудита диалога';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_24_radist_8_dannye_osnovnogo_audita_dialoga;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_24_radist_8_dannye_osnovnogo_audita_dialoga FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_156_vremya_reaktsii_na_obrashchenie_kl IS 'Время реакции на обращение клиента / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_156_vremya_reaktsii_na_obrashchenie_kl_id IS 'Время реакции на обращение клиента / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_157_soblyudenie_sla_reaktsii IS 'Соблюдение SLA реакции / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_158_nalichie_otveta_na_obrashchenie IS 'Наличие ответа на обращение / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_159_nalichie_privetstviya IS 'Наличие приветствия / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_160_nalichie_predstavleniya_menedzhera IS 'Наличие представления менеджера / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_161_vyyavlenie_potrebnosti_klienta IS 'Выявление потребности клиента / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_161_vyyavlenie_potrebnosti_klienta_id IS 'Выявление потребности клиента / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_162_kvalifikatsiya_klienta IS 'Квалификация клиента / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_162_kvalifikatsiya_klienta_id IS 'Квалификация клиента / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_163_utochnenie_vida_uborki IS 'Уточнение вида уборки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_163_utochnenie_vida_uborki_id IS 'Уточнение вида уборки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_164_utochnenie_ploshchadi IS 'Уточнение площади / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_164_utochnenie_ploshchadi_id IS 'Уточнение площади / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_165_utochnenie_srokov_uborki IS 'Уточнение сроков уборки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_165_utochnenie_srokov_uborki_id IS 'Уточнение сроков уборки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_166_utochnenie_sostoyaniya_pomeshcheni IS 'Уточнение состояния помещения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_166_utochnenie_sostoyaniya_pomeshcheni_id IS 'Уточнение состояния помещения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_167_utochnenie_byudzheta_klienta IS 'Уточнение бюджета клиента / numeric(14,2), RUB; если это сумма';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_168_prezentatsiya_uslugi IS 'Презентация услуги / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_168_prezentatsiya_uslugi_id IS 'Презентация услуги / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_169_obosnovanie_stoimosti IS 'Обоснование стоимости / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_169_obosnovanie_stoimosti_id IS 'Обоснование стоимости / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_170_otpravka_kommercheskogo_predlozhen IS 'Отправка коммерческого предложения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_170_otpravka_kommercheskogo_predlozhen_id IS 'Отправка коммерческого предложения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_171_dublirovanie_ustnogo_kp_tekstom IS 'Дублирование устного КП текстом / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_171_dublirovanie_ustnogo_kp_tekstom_id IS 'Дублирование устного КП текстом / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_172_vyyavlenie_vozrazheniy IS 'Выявление возражений / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_172_vyyavlenie_vozrazheniy_id IS 'Выявление возражений / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_173_rabota_s_vozrazheniyami IS 'Работа с возражениями / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_173_rabota_s_vozrazheniyami_id IS 'Работа с возражениями / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_174_predlozhenie_himchistki IS 'Предложение химчистки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_174_predlozhenie_himchistki_id IS 'Предложение химчистки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_175_predlozhenie_drugih_dopolnitelnyh IS 'Предложение других дополнительных услуг / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_175_predlozhenie_drugih_dopolnitelnyh_id IS 'Предложение других дополнительных услуг / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_176_soglasovanie_daty_uborki IS 'Согласование даты уборки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_176_soglasovanie_daty_uborki_id IS 'Согласование даты уборки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_177_zapis_na_uborku IS 'Запись на уборку / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_177_zapis_na_uborku_id IS 'Запись на уборку / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_178_podtverzhdenie_uborki_za_dva_dnya IS 'Подтверждение уборки за два дня / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_178_podtverzhdenie_uborki_za_dva_dnya_id IS 'Подтверждение уборки за два дня / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_179_predlozhenie_himchistki_pri_podtve IS 'Предложение химчистки при подтверждении / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_179_predlozhenie_himchistki_pri_podtve_id IS 'Предложение химчистки при подтверждении / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_180_soglasovanie_vremeni_priezda IS 'Согласование времени приезда / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_180_soglasovanie_vremeni_priezda_id IS 'Согласование времени приезда / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_181_povtornaya_popytka_svyazatsya_s_kl IS 'Повторная попытка связаться с клиентом / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_181_povtornaya_popytka_svyazatsya_s_kl_id IS 'Повторная попытка связаться с клиентом / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_182_kolichestvo_popytok_svyazatsya_s_k IS 'Количество попыток связаться с клиентом / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_183_zapros_obratnoy_svyazi IS 'Запрос обратной связи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_183_zapros_obratnoy_svyazi_id IS 'Запрос обратной связи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_184_poluchenie_obratnoy_svyazi IS 'Получение обратной связи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_184_poluchenie_obratnoy_svyazi_id IS 'Получение обратной связи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_185_vyyavlenie_reklamatsii IS 'Выявление рекламации / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_185_vyyavlenie_reklamatsii_id IS 'Выявление рекламации / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_186_rabota_s_reklamatsiey IS 'Работа с рекламацией / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_186_rabota_s_reklamatsiey_id IS 'Работа с рекламацией / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_187_predlozhenie_povtornoy_uborki IS 'Предложение повторной уборки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_187_predlozhenie_povtornoy_uborki_id IS 'Предложение повторной уборки / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_188_soglasovanie_sleduyushchego_deystv IS 'Согласование следующего действия / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_188_soglasovanie_sleduyushchego_deystv_id IS 'Согласование следующего действия / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_189_korrektnost_vedeniya_kommunikatsii IS 'Корректность ведения коммуникации / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_189_korrektnost_vedeniya_kommunikatsii_id IS 'Корректность ведения коммуникации / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_190_korrektnost_zapolneniya_amocrm IS 'Корректность заполнения amoCRM / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_190_korrektnost_zapolneniya_amocrm_id IS 'Корректность заполнения amoCRM / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_191_soblyudenie_primenimogo_reglamenta IS 'Соблюдение применимого регламента / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_192_konkretnoe_narushenie_reglamenta IS 'Конкретное нарушение регламента / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_192_konkretnoe_narushenie_reglamenta_id IS 'Конкретное нарушение регламента / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_193_id_menedzhera_dopustivshego_narush IS 'ID менеджера, допустившего нарушение / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_194_id_kommunikatsii_s_narusheniem IS 'ID коммуникации с нарушением / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_195_tsitata_podtverzhdayushchaya_narus IS 'Цитата, подтверждающая нарушение / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_195_tsitata_podtverzhdayushchaya_narus_id IS 'Цитата, подтверждающая нарушение / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_196_prichina_nevypolneniya_kriteriya IS 'Причина невыполнения критерия / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_196_prichina_nevypolneniya_kriteriya_id IS 'Причина невыполнения критерия / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_197_otsenka_kachestva_dialoga IS 'Оценка качества диалога / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_198_risk_poteri_klienta IS 'Риск потери клиента / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_198_risk_poteri_klienta_id IS 'Риск потери клиента / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_199_rekomendatsiya_rukovoditelyu IS 'Рекомендация руководителю / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_24_radist_8_dannye_osnovnogo_audita_dialoga.f_199_rekomendatsiya_rukovoditelyu_id IS 'Рекомендация руководителю / text; для справочника — ссылка на ID + отображаемое имя';
CREATE TABLE IF NOT EXISTS src_25_radist_9_tehnicheskie_dannye_dlya_kontroly (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 25 CHECK(section_id=25),
 f_200_data_i_vremya_polucheniya_soobshch_at timestamptz,
 f_200_data_i_vremya_polucheniya_soobshch_date date,
 f_201_id_zapuska_sborshchika text,
 f_202_versiya_ishodnoy_zapisi text,
 f_202_versiya_ishodnoy_zapisi_id text,
 f_203_kontrolnaya_summa_ishodnoy_zapisi numeric(14,2),
 f_204_data_poslednego_sopostavleniya_at timestamptz,
 f_204_data_poslednego_sopostavleniya_date date,
 f_205_versiya_algoritma_sopostavleniya text,
 f_205_versiya_algoritma_sopostavleniya_id text,
 f_206_data_posledney_klassifikatsii_dial_at timestamptz,
 f_206_data_posledney_klassifikatsii_dial_date date,
 f_207_versiya_algoritma_klassifikatsii text,
 f_207_versiya_algoritma_klassifikatsii_id text,
 f_208_model_ii text,
 f_208_model_ii_id text,
 f_209_kolichestvo_vhodnyh_tokenov bigint,
 f_210_kolichestvo_keshirovannyh_tokenov bigint,
 f_211_kolichestvo_vyhodnyh_tokenov bigint,
 f_212_stoimost_klassifikatsii numeric(14,2),
 f_213_prodolzhitelnost_klassifikatsii bigint,
 f_214_priznak_neobhodimosti_povtornoy_kl boolean,
 f_215_prichina_povtornoy_klassifikatsii text,
 f_215_prichina_povtornoy_klassifikatsii_id text,
 f_216_status_obrabotki_soobshcheniya text,
 f_216_status_obrabotki_soobshcheniya_id text,
 f_217_status_peredachi_v_osnovnoy_audit text,
 f_217_status_peredachi_v_osnovnoy_audit_id text,
 f_218_prichina_isklyucheniya_iz_audita text,
 f_218_prichina_isklyucheniya_iz_audita_id text,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE,
CHECK (f_200_data_i_vremya_polucheniya_soobshch_at IS NULL OR f_200_data_i_vremya_polucheniya_soobshch_date IS NULL),
CHECK (f_204_data_poslednego_sopostavleniya_at IS NULL OR f_204_data_poslednego_sopostavleniya_date IS NULL),
CHECK (f_206_data_posledney_klassifikatsii_dial_at IS NULL OR f_206_data_posledney_klassifikatsii_dial_date IS NULL)
);
COMMENT ON TABLE src_25_radist_9_tehnicheskie_dannye_dlya_kontroly IS 'Radist — 9. Технические данные для контроля и экономии';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_25_radist_9_tehnicheskie_dannye_dlya_kontroly;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_25_radist_9_tehnicheskie_dannye_dlya_kontroly FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_200_data_i_vremya_polucheniya_soobshch_at IS 'Дата и время получения сообщения / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_200_data_i_vremya_polucheniya_soobshch_date IS 'Дата и время получения сообщения / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_201_id_zapuska_sborshchika IS 'ID запуска сборщика / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_202_versiya_ishodnoy_zapisi IS 'Версия исходной записи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_202_versiya_ishodnoy_zapisi_id IS 'Версия исходной записи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_203_kontrolnaya_summa_ishodnoy_zapisi IS 'Контрольная сумма исходной записи / numeric(14,2), RUB; если это сумма';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_204_data_poslednego_sopostavleniya_at IS 'Дата последнего сопоставления / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_204_data_poslednego_sopostavleniya_date IS 'Дата последнего сопоставления / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_205_versiya_algoritma_sopostavleniya IS 'Версия алгоритма сопоставления / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_205_versiya_algoritma_sopostavleniya_id IS 'Версия алгоритма сопоставления / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_206_data_posledney_klassifikatsii_dial_at IS 'Дата последней классификации диалога / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_206_data_posledney_klassifikatsii_dial_date IS 'Дата последней классификации диалога / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_207_versiya_algoritma_klassifikatsii IS 'Версия алгоритма классификации / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_207_versiya_algoritma_klassifikatsii_id IS 'Версия алгоритма классификации / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_208_model_ii IS 'Модель ИИ / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_208_model_ii_id IS 'Модель ИИ / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_209_kolichestvo_vhodnyh_tokenov IS 'Количество входных токенов / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_210_kolichestvo_keshirovannyh_tokenov IS 'Количество кэшированных токенов / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_211_kolichestvo_vyhodnyh_tokenov IS 'Количество выходных токенов / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_212_stoimost_klassifikatsii IS 'Стоимость классификации / numeric(14,2), RUB; если это сумма';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_213_prodolzhitelnost_klassifikatsii IS 'Продолжительность классификации / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_214_priznak_neobhodimosti_povtornoy_kl IS 'Признак необходимости повторной классификации / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_215_prichina_povtornoy_klassifikatsii IS 'Причина повторной классификации / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_215_prichina_povtornoy_klassifikatsii_id IS 'Причина повторной классификации / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_216_status_obrabotki_soobshcheniya IS 'Статус обработки сообщения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_216_status_obrabotki_soobshcheniya_id IS 'Статус обработки сообщения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_217_status_peredachi_v_osnovnoy_audit IS 'Статус передачи в основной аудит / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_217_status_peredachi_v_osnovnoy_audit_id IS 'Статус передачи в основной аудит / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_218_prichina_isklyucheniya_iz_audita IS 'Причина исключения из аудита / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_25_radist_9_tehnicheskie_dannye_dlya_kontroly.f_218_prichina_isklyucheniya_iz_audita_id IS 'Причина исключения из аудита / text; для справочника — ссылка на ID + отображаемое имя';
CREATE TABLE IF NOT EXISTS src_26_summari_1_poluchaem_neposredstvenno_iz_sum (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 26 CHECK(section_id=26),
 f_001_call_id text,
 f_002_note_id text,
 f_003_entity_id text,
 f_004_entity_type text,
 f_004_entity_type_id text,
 f_005_call_at_at timestamptz,
 f_005_call_at_date date,
 f_006_duration_sec bigint,
 f_007_audio_url text,
 f_007_audio_url_id text,
 f_008_call_summary text,
 f_008_call_summary_id text,
 f_009_transcript_text text,
 f_009_transcript_text_id text,
 f_010_source_url text,
 f_010_source_url_id text,
 f_011_raw_payload jsonb,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE,
CHECK (f_005_call_at_at IS NULL OR f_005_call_at_date IS NULL)
);
COMMENT ON TABLE src_26_summari_1_poluchaem_neposredstvenno_iz_sum IS 'Summari — 1. Получаем непосредственно из Summari';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_26_summari_1_poluchaem_neposredstvenno_iz_sum;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_26_summari_1_poluchaem_neposredstvenno_iz_sum FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_26_summari_1_poluchaem_neposredstvenno_iz_sum.f_001_call_id IS '`call_id` / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_26_summari_1_poluchaem_neposredstvenno_iz_sum.f_002_note_id IS '`note_id` / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_26_summari_1_poluchaem_neposredstvenno_iz_sum.f_003_entity_id IS '`entity_id` / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_26_summari_1_poluchaem_neposredstvenno_iz_sum.f_004_entity_type IS '`entity_type` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_26_summari_1_poluchaem_neposredstvenno_iz_sum.f_004_entity_type_id IS '`entity_type` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_26_summari_1_poluchaem_neposredstvenno_iz_sum.f_005_call_at_at IS '`call_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_26_summari_1_poluchaem_neposredstvenno_iz_sum.f_005_call_at_date IS '`call_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_26_summari_1_poluchaem_neposredstvenno_iz_sum.f_006_duration_sec IS '`duration_sec` / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_26_summari_1_poluchaem_neposredstvenno_iz_sum.f_007_audio_url IS '`audio_url` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_26_summari_1_poluchaem_neposredstvenno_iz_sum.f_007_audio_url_id IS '`audio_url` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_26_summari_1_poluchaem_neposredstvenno_iz_sum.f_008_call_summary IS '`call_summary` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_26_summari_1_poluchaem_neposredstvenno_iz_sum.f_008_call_summary_id IS '`call_summary` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_26_summari_1_poluchaem_neposredstvenno_iz_sum.f_009_transcript_text IS '`transcript_text` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_26_summari_1_poluchaem_neposredstvenno_iz_sum.f_009_transcript_text_id IS '`transcript_text` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_26_summari_1_poluchaem_neposredstvenno_iz_sum.f_010_source_url IS '`source_url` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_26_summari_1_poluchaem_neposredstvenno_iz_sum.f_010_source_url_id IS '`source_url` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_26_summari_1_poluchaem_neposredstvenno_iz_sum.f_011_raw_payload IS '`raw_payload` / jsonb / массив объектов; исходную структуру не терять';
CREATE OR REPLACE FUNCTION validate_identity_26() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE parent_row source_records%ROWTYPE; matched boolean := false; BEGIN SELECT * INTO parent_row FROM source_records WHERE record_id=NEW.record_id; IF parent_row.identity_origin='source' THEN  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=26 AND source_field_number='1') THEN matched := true; IF NEW.f_001_call_id IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field `call_id`'; END IF; END IF;  IF NOT matched THEN RAISE EXCEPTION 'Source record key field is not registered for this section'; END IF; END IF; RETURN NEW; END; $$;
DROP TRIGGER IF EXISTS trg_validate_identity ON src_26_summari_1_poluchaem_neposredstvenno_iz_sum;
CREATE TRIGGER trg_validate_identity BEFORE INSERT OR UPDATE ON src_26_summari_1_poluchaem_neposredstvenno_iz_sum FOR EACH ROW EXECUTE FUNCTION validate_identity_26();
CREATE TABLE IF NOT EXISTS src_27_summari_2_poluchaem_iz_amocrm (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 27 CHECK(section_id=27),
 f_012_client_phone_original text,
 f_012_client_phone_normalized text,
 f_013_normalized_phone_original text,
 f_013_normalized_phone_normalized text,
 f_014_contact_id text,
 f_015_contact_name text,
 f_015_contact_name_id text,
 f_016_pbx_uuid text,
 f_017_deal_id text,
 f_018_deal_name text,
 f_018_deal_name_id text,
 f_019_deal_url text,
 f_019_deal_url_id text,
 f_020_pipeline_id text,
 f_021_pipeline_name text,
 f_021_pipeline_name_id text,
 f_022_deal_created_at_at timestamptz,
 f_022_deal_created_at_date date,
 f_023_deal_closed_at_at timestamptz,
 f_023_deal_closed_at_date date,
 f_024_stage_id_at_call text,
 f_025_stage_name_at_call text,
 f_025_stage_name_at_call_id text,
 f_026_cleaning_date_at_call_at timestamptz,
 f_026_cleaning_date_at_call_date date,
 f_027_cleaning_time_at_call text,
 f_027_cleaning_time_at_call_id text,
 f_028_deal_budget numeric(14,2),
 f_029_deal_responsible_id text,
 f_030_deal_responsible_name text,
 f_030_deal_responsible_name_id text,
 f_031_open_deal_ids text,
 f_032_last_successful_deal_id text,
 f_033_last_successful_deal_at_at timestamptz,
 f_033_last_successful_deal_at_date date,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE,
CHECK (f_022_deal_created_at_at IS NULL OR f_022_deal_created_at_date IS NULL),
CHECK (f_023_deal_closed_at_at IS NULL OR f_023_deal_closed_at_date IS NULL),
CHECK (f_026_cleaning_date_at_call_at IS NULL OR f_026_cleaning_date_at_call_date IS NULL),
CHECK (f_033_last_successful_deal_at_at IS NULL OR f_033_last_successful_deal_at_date IS NULL)
);
COMMENT ON TABLE src_27_summari_2_poluchaem_iz_amocrm IS 'Summari — 2. Получаем из amoCRM';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_27_summari_2_poluchaem_iz_amocrm;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_27_summari_2_poluchaem_iz_amocrm FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_012_client_phone_original IS '`client_phone` / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_012_client_phone_normalized IS '`client_phone` / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_013_normalized_phone_original IS '`normalized_phone` / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_013_normalized_phone_normalized IS '`normalized_phone` / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_014_contact_id IS '`contact_id` / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_015_contact_name IS '`contact_name` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_015_contact_name_id IS '`contact_name` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_016_pbx_uuid IS '`pbx_uuid` / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_017_deal_id IS '`deal_id` / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_018_deal_name IS '`deal_name` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_018_deal_name_id IS '`deal_name` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_019_deal_url IS '`deal_url` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_019_deal_url_id IS '`deal_url` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_020_pipeline_id IS '`pipeline_id` / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_021_pipeline_name IS '`pipeline_name` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_021_pipeline_name_id IS '`pipeline_name` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_022_deal_created_at_at IS '`deal_created_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_022_deal_created_at_date IS '`deal_created_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_023_deal_closed_at_at IS '`deal_closed_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_023_deal_closed_at_date IS '`deal_closed_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_024_stage_id_at_call IS '`stage_id_at_call` / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_025_stage_name_at_call IS '`stage_name_at_call` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_025_stage_name_at_call_id IS '`stage_name_at_call` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_026_cleaning_date_at_call_at IS '`cleaning_date_at_call` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_026_cleaning_date_at_call_date IS '`cleaning_date_at_call` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_027_cleaning_time_at_call IS '`cleaning_time_at_call` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_027_cleaning_time_at_call_id IS '`cleaning_time_at_call` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_028_deal_budget IS '`deal_budget` / numeric(14,2), RUB; если это сумма';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_029_deal_responsible_id IS '`deal_responsible_id` / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_030_deal_responsible_name IS '`deal_responsible_name` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_030_deal_responsible_name_id IS '`deal_responsible_name` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_031_open_deal_ids IS '`open_deal_ids` / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_032_last_successful_deal_id IS '`last_successful_deal_id` / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_033_last_successful_deal_at_at IS '`last_successful_deal_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_27_summari_2_poluchaem_iz_amocrm.f_033_last_successful_deal_at_date IS '`last_successful_deal_at` / timestamptz (момент) либо date (календарная дата)';
CREATE TABLE IF NOT EXISTS src_28_summari_3_poluchaem_iz_onlinepbx (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 28 CHECK(section_id=28),
 f_034_direction text,
 f_034_direction_id text,
 f_035_caller text,
 f_035_caller_id text,
 f_036_callee text,
 f_036_callee_id text,
 f_037_is_missed boolean,
 f_038_call_state text,
 f_038_call_state_id text,
 f_039_start_at_at timestamptz,
 f_039_start_at_date date,
 f_040_end_at_at timestamptz,
 f_040_end_at_date date,
 f_041_talk_time bigint,
 f_042_answered_at_at timestamptz,
 f_042_answered_at_date date,
 f_043_hangup_cause text,
 f_043_hangup_cause_id text,
 f_044_manager_extension text,
 f_044_manager_extension_id text,
 f_045_manager_id text,
 f_046_manager_name text,
 f_046_manager_name_id text,
 f_047_pbx_events jsonb,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE,
CHECK (f_039_start_at_at IS NULL OR f_039_start_at_date IS NULL),
CHECK (f_040_end_at_at IS NULL OR f_040_end_at_date IS NULL),
CHECK (f_042_answered_at_at IS NULL OR f_042_answered_at_date IS NULL)
);
COMMENT ON TABLE src_28_summari_3_poluchaem_iz_onlinepbx IS 'Summari — 3. Получаем из onlinePBX';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_28_summari_3_poluchaem_iz_onlinepbx;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_28_summari_3_poluchaem_iz_onlinepbx FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_034_direction IS '`direction` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_034_direction_id IS '`direction` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_035_caller IS '`caller` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_035_caller_id IS '`caller` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_036_callee IS '`callee` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_036_callee_id IS '`callee` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_037_is_missed IS '`is_missed` / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_038_call_state IS '`call_state` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_038_call_state_id IS '`call_state` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_039_start_at_at IS '`start_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_039_start_at_date IS '`start_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_040_end_at_at IS '`end_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_040_end_at_date IS '`end_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_041_talk_time IS '`talk_time` / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_042_answered_at_at IS '`answered_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_042_answered_at_date IS '`answered_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_043_hangup_cause IS '`hangup_cause` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_043_hangup_cause_id IS '`hangup_cause` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_044_manager_extension IS '`manager_extension` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_044_manager_extension_id IS '`manager_extension` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_045_manager_id IS '`manager_id` / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_046_manager_name IS '`manager_name` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_046_manager_name_id IS '`manager_name` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_28_summari_3_poluchaem_iz_onlinepbx.f_047_pbx_events IS '`pbx_events` / jsonb / массив объектов; исходную структуру не терять';
CREATE TABLE IF NOT EXISTS src_29_summari_4_rasschityvaem_avtomaticheski_bez (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 29 CHECK(section_id=29),
 f_048_match_method text,
 f_048_match_method_id text,
 f_049_match_confidence numeric,
 f_050_has_summary boolean,
 f_051_has_transcript boolean,
 f_052_has_content boolean,
 f_053_is_live_dialogue boolean,
 f_054_is_target_manager boolean,
 f_055_has_open_deal boolean,
 f_056_open_deals_count text,
 f_056_open_deals_count_id text,
 f_057_has_successful_deal_350d boolean,
 f_058_successful_deals_count_350d text,
 f_058_successful_deals_count_350d_id text,
 f_059_days_since_last_success bigint,
 f_060_days_until_cleaning bigint,
 f_061_client_history_complete text,
 f_061_client_history_complete_id text,
 f_062_call_type text,
 f_062_call_type_id text,
 f_063_call_subtype text,
 f_063_call_subtype_id text,
 f_064_classification_method text,
 f_064_classification_method_id text,
 f_065_classification_confidence numeric,
 f_066_needs_ai_classification text,
 f_066_needs_ai_classification_id text,
 f_067_audit_eligible boolean,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE
);
COMMENT ON TABLE src_29_summari_4_rasschityvaem_avtomaticheski_bez IS 'Summari — 4. Рассчитываем автоматически без ИИ';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_29_summari_4_rasschityvaem_avtomaticheski_bez;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_29_summari_4_rasschityvaem_avtomaticheski_bez FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_048_match_method IS '`match_method` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_048_match_method_id IS '`match_method` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_049_match_confidence IS '`match_confidence` / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_050_has_summary IS '`has_summary` / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_051_has_transcript IS '`has_transcript` / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_052_has_content IS '`has_content` / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_053_is_live_dialogue IS '`is_live_dialogue` / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_054_is_target_manager IS '`is_target_manager` / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_055_has_open_deal IS '`has_open_deal` / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_056_open_deals_count IS '`open_deals_count` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_056_open_deals_count_id IS '`open_deals_count` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_057_has_successful_deal_350d IS '`has_successful_deal_350d` / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_058_successful_deals_count_350d IS '`successful_deals_count_350d` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_058_successful_deals_count_350d_id IS '`successful_deals_count_350d` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_059_days_since_last_success IS '`days_since_last_success` / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_060_days_until_cleaning IS '`days_until_cleaning` / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_061_client_history_complete IS '`client_history_complete` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_061_client_history_complete_id IS '`client_history_complete` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_062_call_type IS '`call_type` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_062_call_type_id IS '`call_type` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_063_call_subtype IS '`call_subtype` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_063_call_subtype_id IS '`call_subtype` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_064_classification_method IS '`classification_method` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_064_classification_method_id IS '`classification_method` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_065_classification_confidence IS '`classification_confidence` / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_066_needs_ai_classification IS '`needs_ai_classification` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_066_needs_ai_classification_id IS '`needs_ai_classification` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_29_summari_4_rasschityvaem_avtomaticheski_bez.f_067_audit_eligible IS '`audit_eligible` / boolean (true/false/null если неизвестно)';
CREATE TABLE IF NOT EXISTS src_30_summari_5_poluchaem_na_etape_ii_klassifika (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 30 CHECK(section_id=30),
 f_068_ai_is_live_dialogue boolean,
 f_069_ai_call_type text,
 f_069_ai_call_type_id text,
 f_070_ai_call_subtype text,
 f_070_ai_call_subtype_id text,
 f_071_call_purpose text,
 f_071_call_purpose_id text,
 f_072_additional_purposes jsonb,
 f_073_classification_reason text,
 f_073_classification_reason_id text,
 f_074_ai_classification_confidence numeric,
 f_075_classifier_version text,
 f_075_classifier_version_id text,
 f_076_classified_at_at timestamptz,
 f_076_classified_at_date date,
 f_077_classification_input_tokens bigint,
 f_078_classification_output_tokens bigint,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE,
CHECK (f_076_classified_at_at IS NULL OR f_076_classified_at_date IS NULL)
);
COMMENT ON TABLE src_30_summari_5_poluchaem_na_etape_ii_klassifika IS 'Summari — 5. Получаем на этапе «ИИ-классификация данных»';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_30_summari_5_poluchaem_na_etape_ii_klassifika;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_30_summari_5_poluchaem_na_etape_ii_klassifika FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_30_summari_5_poluchaem_na_etape_ii_klassifika.f_068_ai_is_live_dialogue IS '`ai_is_live_dialogue` / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_30_summari_5_poluchaem_na_etape_ii_klassifika.f_069_ai_call_type IS '`ai_call_type` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_30_summari_5_poluchaem_na_etape_ii_klassifika.f_069_ai_call_type_id IS '`ai_call_type` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_30_summari_5_poluchaem_na_etape_ii_klassifika.f_070_ai_call_subtype IS '`ai_call_subtype` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_30_summari_5_poluchaem_na_etape_ii_klassifika.f_070_ai_call_subtype_id IS '`ai_call_subtype` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_30_summari_5_poluchaem_na_etape_ii_klassifika.f_071_call_purpose IS '`call_purpose` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_30_summari_5_poluchaem_na_etape_ii_klassifika.f_071_call_purpose_id IS '`call_purpose` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_30_summari_5_poluchaem_na_etape_ii_klassifika.f_072_additional_purposes IS '`additional_purposes` / jsonb / массив объектов; исходную структуру не терять';
COMMENT ON COLUMN src_30_summari_5_poluchaem_na_etape_ii_klassifika.f_073_classification_reason IS '`classification_reason` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_30_summari_5_poluchaem_na_etape_ii_klassifika.f_073_classification_reason_id IS '`classification_reason` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_30_summari_5_poluchaem_na_etape_ii_klassifika.f_074_ai_classification_confidence IS '`ai_classification_confidence` / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_30_summari_5_poluchaem_na_etape_ii_klassifika.f_075_classifier_version IS '`classifier_version` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_30_summari_5_poluchaem_na_etape_ii_klassifika.f_075_classifier_version_id IS '`classifier_version` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_30_summari_5_poluchaem_na_etape_ii_klassifika.f_076_classified_at_at IS '`classified_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_30_summari_5_poluchaem_na_etape_ii_klassifika.f_076_classified_at_date IS '`classified_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_30_summari_5_poluchaem_na_etape_ii_klassifika.f_077_classification_input_tokens IS '`classification_input_tokens` / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_30_summari_5_poluchaem_na_etape_ii_klassifika.f_078_classification_output_tokens IS '`classification_output_tokens` / integer/decimal; длительность в секундах, счётчик целый';
CREATE TABLE IF NOT EXISTS src_31_summari_6_poluchaem_v_rezultate_osnovnogo (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 31 CHECK(section_id=31),
 f_079_greeting_score numeric,
 f_080_qualification_score numeric,
 f_081_decision_maker_identified boolean,
 f_082_client_needs_identified text,
 f_082_client_needs_identified_id text,
 f_083_budget_discussed numeric(14,2),
 f_084_deadlines_discussed text,
 f_084_deadlines_discussed_id text,
 f_085_service_presented text,
 f_085_service_presented_id text,
 f_086_objections_detected text,
 f_086_objections_detected_id text,
 f_087_objections_handled text,
 f_087_objections_handled_id text,
 f_088_next_step_agreed text,
 f_088_next_step_agreed_id text,
 f_089_next_step_description text,
 f_089_next_step_description_id text,
 f_090_cleaning_confirmed text,
 f_090_cleaning_confirmed_id text,
 f_091_dry_cleaning_offered text,
 f_091_dry_cleaning_offered_id text,
 f_092_dry_cleaning_accepted text,
 f_092_dry_cleaning_accepted_id text,
 f_093_additional_service_offered text,
 f_093_additional_service_offered_id text,
 f_094_additional_service_accepted text,
 f_094_additional_service_accepted_id text,
 f_095_cancellation_reason text,
 f_095_cancellation_reason_id text,
 f_096_reschedule_offered_at timestamptz,
 f_096_reschedule_offered_date date,
 f_097_client_feedback text,
 f_097_client_feedback_id text,
 f_098_complaint_detected boolean,
 f_099_complaint_description text,
 f_099_complaint_description_id text,
 f_100_complaint_solution_offered text,
 f_100_complaint_solution_offered_id text,
 f_101_communication_score numeric,
 f_102_call_quality_score numeric,
 f_103_regulation_violations jsonb,
 f_104_risk_level text,
 f_104_risk_level_id text,
 f_105_risk_description text,
 f_105_risk_description_id text,
 f_106_evidence_quotes text,
 f_106_evidence_quotes_id text,
 f_107_manager_recommendations text,
 f_107_manager_recommendations_id text,
 f_108_audit_summary text,
 f_108_audit_summary_id text,
 f_109_audit_prompt_version text,
 f_109_audit_prompt_version_id text,
 f_110_audited_at_at timestamptz,
 f_110_audited_at_date date,
 f_111_audit_input_tokens bigint,
 f_112_audit_output_tokens bigint,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE,
CHECK (f_096_reschedule_offered_at IS NULL OR f_096_reschedule_offered_date IS NULL),
CHECK (f_110_audited_at_at IS NULL OR f_110_audited_at_date IS NULL)
);
COMMENT ON TABLE src_31_summari_6_poluchaem_v_rezultate_osnovnogo IS 'Summari — 6. Получаем в результате основного ИИ-аудита';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_31_summari_6_poluchaem_v_rezultate_osnovnogo;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_31_summari_6_poluchaem_v_rezultate_osnovnogo FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_079_greeting_score IS '`greeting_score` / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_080_qualification_score IS '`qualification_score` / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_081_decision_maker_identified IS '`decision_maker_identified` / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_082_client_needs_identified IS '`client_needs_identified` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_082_client_needs_identified_id IS '`client_needs_identified` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_083_budget_discussed IS '`budget_discussed` / numeric(14,2), RUB; если это сумма';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_084_deadlines_discussed IS '`deadlines_discussed` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_084_deadlines_discussed_id IS '`deadlines_discussed` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_085_service_presented IS '`service_presented` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_085_service_presented_id IS '`service_presented` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_086_objections_detected IS '`objections_detected` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_086_objections_detected_id IS '`objections_detected` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_087_objections_handled IS '`objections_handled` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_087_objections_handled_id IS '`objections_handled` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_088_next_step_agreed IS '`next_step_agreed` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_088_next_step_agreed_id IS '`next_step_agreed` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_089_next_step_description IS '`next_step_description` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_089_next_step_description_id IS '`next_step_description` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_090_cleaning_confirmed IS '`cleaning_confirmed` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_090_cleaning_confirmed_id IS '`cleaning_confirmed` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_091_dry_cleaning_offered IS '`dry_cleaning_offered` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_091_dry_cleaning_offered_id IS '`dry_cleaning_offered` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_092_dry_cleaning_accepted IS '`dry_cleaning_accepted` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_092_dry_cleaning_accepted_id IS '`dry_cleaning_accepted` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_093_additional_service_offered IS '`additional_service_offered` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_093_additional_service_offered_id IS '`additional_service_offered` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_094_additional_service_accepted IS '`additional_service_accepted` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_094_additional_service_accepted_id IS '`additional_service_accepted` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_095_cancellation_reason IS '`cancellation_reason` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_095_cancellation_reason_id IS '`cancellation_reason` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_096_reschedule_offered_at IS '`reschedule_offered` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_096_reschedule_offered_date IS '`reschedule_offered` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_097_client_feedback IS '`client_feedback` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_097_client_feedback_id IS '`client_feedback` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_098_complaint_detected IS '`complaint_detected` / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_099_complaint_description IS '`complaint_description` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_099_complaint_description_id IS '`complaint_description` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_100_complaint_solution_offered IS '`complaint_solution_offered` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_100_complaint_solution_offered_id IS '`complaint_solution_offered` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_101_communication_score IS '`communication_score` / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_102_call_quality_score IS '`call_quality_score` / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_103_regulation_violations IS '`regulation_violations` / jsonb / массив объектов; исходную структуру не терять';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_104_risk_level IS '`risk_level` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_104_risk_level_id IS '`risk_level` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_105_risk_description IS '`risk_description` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_105_risk_description_id IS '`risk_description` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_106_evidence_quotes IS '`evidence_quotes` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_106_evidence_quotes_id IS '`evidence_quotes` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_107_manager_recommendations IS '`manager_recommendations` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_107_manager_recommendations_id IS '`manager_recommendations` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_108_audit_summary IS '`audit_summary` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_108_audit_summary_id IS '`audit_summary` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_109_audit_prompt_version IS '`audit_prompt_version` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_109_audit_prompt_version_id IS '`audit_prompt_version` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_110_audited_at_at IS '`audited_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_110_audited_at_date IS '`audited_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_111_audit_input_tokens IS '`audit_input_tokens` / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_31_summari_6_poluchaem_v_rezultate_osnovnogo.f_112_audit_output_tokens IS '`audit_output_tokens` / integer/decimal; длительность в секундах, счётчик целый';
CREATE TABLE IF NOT EXISTS src_32_summari_7_sluzhebnye_dannye (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 32 CHECK(section_id=32),
 f_113_collected_at_at timestamptz,
 f_113_collected_at_date date,
 f_114_updated_at_at timestamptz,
 f_114_updated_at_date date,
 f_115_enriched_at_at timestamptz,
 f_115_enriched_at_date date,
 f_116_content_hash text,
 f_116_content_hash_id text,
 f_117_classification_hash text,
 f_117_classification_hash_id text,
 f_118_audit_hash text,
 f_118_audit_hash_id text,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE,
CHECK (f_113_collected_at_at IS NULL OR f_113_collected_at_date IS NULL),
CHECK (f_114_updated_at_at IS NULL OR f_114_updated_at_date IS NULL),
CHECK (f_115_enriched_at_at IS NULL OR f_115_enriched_at_date IS NULL)
);
COMMENT ON TABLE src_32_summari_7_sluzhebnye_dannye IS 'Summari — 7. Служебные данные';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_32_summari_7_sluzhebnye_dannye;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_32_summari_7_sluzhebnye_dannye FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_32_summari_7_sluzhebnye_dannye.f_113_collected_at_at IS '`collected_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_32_summari_7_sluzhebnye_dannye.f_113_collected_at_date IS '`collected_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_32_summari_7_sluzhebnye_dannye.f_114_updated_at_at IS '`updated_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_32_summari_7_sluzhebnye_dannye.f_114_updated_at_date IS '`updated_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_32_summari_7_sluzhebnye_dannye.f_115_enriched_at_at IS '`enriched_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_32_summari_7_sluzhebnye_dannye.f_115_enriched_at_date IS '`enriched_at` / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_32_summari_7_sluzhebnye_dannye.f_116_content_hash IS '`content_hash` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_32_summari_7_sluzhebnye_dannye.f_116_content_hash_id IS '`content_hash` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_32_summari_7_sluzhebnye_dannye.f_117_classification_hash IS '`classification_hash` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_32_summari_7_sluzhebnye_dannye.f_117_classification_hash_id IS '`classification_hash` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_32_summari_7_sluzhebnye_dannye.f_118_audit_hash IS '`audit_hash` / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_32_summari_7_sluzhebnye_dannye.f_118_audit_hash_id IS '`audit_hash` / text; для справочника — ссылка на ID + отображаемое имя';
CREATE TABLE IF NOT EXISTS src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 33 CHECK(section_id=33),
 f_001_unikalnyy_identifikator_zvonka text,
 f_002_data_i_vremya_nachala_zvonka_at timestamptz,
 f_002_data_i_vremya_nachala_zvonka_date date,
 f_003_data_i_vremya_okonchaniya_zvonka_at timestamptz,
 f_003_data_i_vremya_okonchaniya_zvonka_date date,
 f_004_napravlenie_zvonka text,
 f_004_napravlenie_zvonka_id text,
 f_005_nomer_zvonyashchego text,
 f_005_nomer_zvonyashchego_id text,
 f_006_imya_ili_vnutrenniy_nomer_zvonyash text,
 f_006_imya_ili_vnutrenniy_nomer_zvonyash_id text,
 f_007_nomer_poluchatelya text,
 f_007_nomer_poluchatelya_id text,
 f_008_telefonnaya_liniya_original text,
 f_008_telefonnaya_liniya_normalized text,
 f_009_obshchaya_prodolzhitelnost_vyzova bigint,
 f_010_prodolzhitelnost_razgovora bigint,
 f_011_prichina_zaversheniya_zvonka text,
 f_011_prichina_zaversheniya_zvonka_id text,
 f_012_priznak_contacted boolean,
 f_013_otsenka_kachestva_telefonnoy_svyaz numeric,
 f_014_domen_otpravitelya text,
 f_014_domen_otpravitelya_id text,
 f_015_domen_poluchatelya text,
 f_015_domen_poluchatelya_id text,
 f_016_sposob_initsiirovaniya_zvonka_esli text,
 f_016_sposob_initsiirovaniya_zvonka_esli_id text,
 f_017_vse_vnutrennie_sobytiya_zvonka jsonb,
 f_018_tip_kazhdogo_vnutrennego_sobytiya text,
 f_018_tip_kazhdogo_vnutrennego_sobytiya_id text,
 f_019_id_vnutrennego_sobytiya text,
 f_020_vnutrenniy_nomer_sotrudnika text,
 f_020_vnutrenniy_nomer_sotrudnika_id text,
 f_021_vremya_postupleniya_vyzova_sotrudn_at timestamptz,
 f_021_vremya_postupleniya_vyzova_sotrudn_date date,
 f_022_vremya_otveta_sotrudnika_at timestamptz,
 f_022_vremya_otveta_sotrudnika_date date,
 f_023_vremya_zaversheniya_vnutrennego_so_at timestamptz,
 f_023_vremya_zaversheniya_vnutrennego_so_date date,
 f_024_polnyy_originalnyy_otvet_api jsonb,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE,
CHECK (f_002_data_i_vremya_nachala_zvonka_at IS NULL OR f_002_data_i_vremya_nachala_zvonka_date IS NULL),
CHECK (f_003_data_i_vremya_okonchaniya_zvonka_at IS NULL OR f_003_data_i_vremya_okonchaniya_zvonka_date IS NULL),
CHECK (f_021_vremya_postupleniya_vyzova_sotrudn_at IS NULL OR f_021_vremya_postupleniya_vyzova_sotrudn_date IS NULL),
CHECK (f_022_vremya_otveta_sotrudnika_at IS NULL OR f_022_vremya_otveta_sotrudnika_date IS NULL),
CHECK (f_023_vremya_zaversheniya_vnutrennego_so_at IS NULL OR f_023_vremya_zaversheniya_vnutrennego_so_date IS NULL)
);
COMMENT ON TABLE src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po IS 'onlinePBX — 1. onlinePBX — собираемые данные по каждому звонку';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_001_unikalnyy_identifikator_zvonka IS 'Уникальный идентификатор звонка / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_002_data_i_vremya_nachala_zvonka_at IS 'Дата и время начала звонка / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_002_data_i_vremya_nachala_zvonka_date IS 'Дата и время начала звонка / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_003_data_i_vremya_okonchaniya_zvonka_at IS 'Дата и время окончания звонка / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_003_data_i_vremya_okonchaniya_zvonka_date IS 'Дата и время окончания звонка / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_004_napravlenie_zvonka IS 'Направление звонка / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_004_napravlenie_zvonka_id IS 'Направление звонка / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_005_nomer_zvonyashchego IS 'Номер звонящего / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_005_nomer_zvonyashchego_id IS 'Номер звонящего / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_006_imya_ili_vnutrenniy_nomer_zvonyash IS 'Имя или внутренний номер звонящего / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_006_imya_ili_vnutrenniy_nomer_zvonyash_id IS 'Имя или внутренний номер звонящего / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_007_nomer_poluchatelya IS 'Номер получателя / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_007_nomer_poluchatelya_id IS 'Номер получателя / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_008_telefonnaya_liniya_original IS 'Телефонная линия / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_008_telefonnaya_liniya_normalized IS 'Телефонная линия / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_009_obshchaya_prodolzhitelnost_vyzova IS 'Общая продолжительность вызова / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_010_prodolzhitelnost_razgovora IS 'Продолжительность разговора / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_011_prichina_zaversheniya_zvonka IS 'Причина завершения звонка / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_011_prichina_zaversheniya_zvonka_id IS 'Причина завершения звонка / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_012_priznak_contacted IS 'Признак `contacted` / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_013_otsenka_kachestva_telefonnoy_svyaz IS 'Оценка качества телефонной связи / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_014_domen_otpravitelya IS 'Домен отправителя / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_014_domen_otpravitelya_id IS 'Домен отправителя / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_015_domen_poluchatelya IS 'Домен получателя / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_015_domen_poluchatelya_id IS 'Домен получателя / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_016_sposob_initsiirovaniya_zvonka_esli IS 'Способ инициирования звонка, если доступен / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_016_sposob_initsiirovaniya_zvonka_esli_id IS 'Способ инициирования звонка, если доступен / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_017_vse_vnutrennie_sobytiya_zvonka IS 'Все внутренние события звонка / jsonb / массив объектов; исходную структуру не терять';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_018_tip_kazhdogo_vnutrennego_sobytiya IS 'Тип каждого внутреннего события / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_018_tip_kazhdogo_vnutrennego_sobytiya_id IS 'Тип каждого внутреннего события / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_019_id_vnutrennego_sobytiya IS 'ID внутреннего события / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_020_vnutrenniy_nomer_sotrudnika IS 'Внутренний номер сотрудника / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_020_vnutrenniy_nomer_sotrudnika_id IS 'Внутренний номер сотрудника / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_021_vremya_postupleniya_vyzova_sotrudn_at IS 'Время поступления вызова сотруднику / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_021_vremya_postupleniya_vyzova_sotrudn_date IS 'Время поступления вызова сотруднику / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_022_vremya_otveta_sotrudnika_at IS 'Время ответа сотрудника / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_022_vremya_otveta_sotrudnika_date IS 'Время ответа сотрудника / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_023_vremya_zaversheniya_vnutrennego_so_at IS 'Время завершения внутреннего события / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_023_vremya_zaversheniya_vnutrennego_so_date IS 'Время завершения внутреннего события / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po.f_024_polnyy_originalnyy_otvet_api IS 'Полный оригинальный ответ API / jsonb / массив объектов; исходную структуру не терять';
CREATE OR REPLACE FUNCTION validate_identity_33() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE parent_row source_records%ROWTYPE; matched boolean := false; BEGIN SELECT * INTO parent_row FROM source_records WHERE record_id=NEW.record_id; IF parent_row.identity_origin='source' THEN  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=33 AND source_field_number='1') THEN matched := true; IF NEW.f_001_unikalnyy_identifikator_zvonka IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field Уникальный идентификатор звонка'; END IF; END IF;  IF NOT matched THEN RAISE EXCEPTION 'Source record key field is not registered for this section'; END IF; END IF; RETURN NEW; END; $$;
DROP TRIGGER IF EXISTS trg_validate_identity ON src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po;
CREATE TRIGGER trg_validate_identity BEFORE INSERT OR UPDATE ON src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po FOR EACH ROW EXECUTE FUNCTION validate_identity_33();
CREATE TABLE IF NOT EXISTS src_34_sovmestnye_raschety_6_dannye_kotorye_rassc (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 34 CHECK(section_id=34),
 f_073_normalizovannyy_nomer_telefona_kli_original text,
 f_073_normalizovannyy_nomer_telefona_kli_normalized text,
 f_074_fakticheskiy_menedzher text,
 f_074_fakticheskiy_menedzher_id text,
 f_075_id_fakticheskogo_menedzhera text,
 f_076_prinadlezhnost_menedzhera_k_otdelu text,
 f_076_prinadlezhnost_menedzhera_k_otdelu_id text,
 f_077_privyazannyy_id_kontakta text,
 f_078_privyazannyy_id_sdelki text,
 f_079_privyazannyy_id_rasshifrovki_summa text,
 f_080_metod_privyazki_k_kontaktu text,
 f_080_metod_privyazki_k_kontaktu_id text,
 f_081_metod_privyazki_k_sdelke text,
 f_081_metod_privyazki_k_sdelke_id text,
 f_082_metod_privyazki_k_summari text,
 f_082_metod_privyazki_k_summari_id text,
 f_083_dostovernost_privyazki numeric,
 f_084_priznak_neodnoznachnoy_privyazki boolean,
 f_085_priznak_sostoyavshegosya_soedineni boolean,
 f_086_priznak_propushchennogo_zvonka boolean,
 f_087_priznak_zhivogo_razgovora_na_osnov boolean,
 f_088_detalizirovannaya_prichina_propush text,
 f_088_detalizirovannaya_prichina_propush_id text,
 f_089_priznak_postupleniya_vyzova_sotrud boolean,
 f_090_priznak_otveta_sotrudnika boolean,
 f_091_vremya_ozhidaniya_otveta_s_momenta bigint,
 f_092_vremya_ozhidaniya_otveta_konkretno bigint,
 f_093_prodolzhitelnost_ozhidaniya_pri_pr bigint,
 f_094_nalichie_otkrytoy_sdelki_na_moment boolean,
 f_095_kolichestvo_otkrytyh_sdelok_na_mom text,
 f_095_kolichestvo_otkrytyh_sdelok_na_mom_id text,
 f_096_nalichie_uspeshnoy_sdelki_za_predy boolean,
 f_097_data_posledney_uspeshnoy_sdelki_do_at timestamptz,
 f_097_data_posledney_uspeshnoy_sdelki_do_date date,
 f_098_kolichestvo_dney_s_posledney_uspes bigint,
 f_099_kategoriya_holodnyy_zvonok text,
 f_099_kategoriya_holodnyy_zvonok_id text,
 f_100_kategoriya_vozvrat_klienta text,
 f_100_kategoriya_vozvrat_klienta_id text,
 f_101_kategoriya_etap_prodazhi text,
 f_101_kategoriya_etap_prodazhi_id text,
 f_102_kategoriya_ne_opredeleno text,
 f_102_kategoriya_ne_opredeleno_id text,
 f_103_data_zvonka_po_samare_at timestamptz,
 f_103_data_zvonka_po_samare_date date,
 f_104_chas_zvonka_po_samare text,
 f_104_chas_zvonka_po_samare_id text,
 f_105_den_nedeli text,
 f_105_den_nedeli_id text,
 f_106_priznak_zvonka_v_rabochee_vremya boolean,
 f_107_priznak_isklyuchennoy_telefonnoy_l boolean,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE,
CHECK (f_097_data_posledney_uspeshnoy_sdelki_do_at IS NULL OR f_097_data_posledney_uspeshnoy_sdelki_do_date IS NULL),
CHECK (f_103_data_zvonka_po_samare_at IS NULL OR f_103_data_zvonka_po_samare_date IS NULL)
);
COMMENT ON TABLE src_34_sovmestnye_raschety_6_dannye_kotorye_rassc IS 'Совместные расчёты — 6. Данные, которые рассчитываем по каждому звонку';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_34_sovmestnye_raschety_6_dannye_kotorye_rassc;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_34_sovmestnye_raschety_6_dannye_kotorye_rassc FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_073_normalizovannyy_nomer_telefona_kli_original IS 'Нормализованный номер телефона клиента / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_073_normalizovannyy_nomer_telefona_kli_normalized IS 'Нормализованный номер телефона клиента / text; хранить оригинал и нормализованное значение отдельно';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_074_fakticheskiy_menedzher IS 'Фактический менеджер / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_074_fakticheskiy_menedzher_id IS 'Фактический менеджер / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_075_id_fakticheskogo_menedzhera IS 'ID фактического менеджера / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_076_prinadlezhnost_menedzhera_k_otdelu IS 'Принадлежность менеджера к отделу / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_076_prinadlezhnost_menedzhera_k_otdelu_id IS 'Принадлежность менеджера к отделу / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_077_privyazannyy_id_kontakta IS 'Привязанный ID контакта / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_078_privyazannyy_id_sdelki IS 'Привязанный ID сделки / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_079_privyazannyy_id_rasshifrovki_summa IS 'Привязанный ID расшифровки Summari / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_080_metod_privyazki_k_kontaktu IS 'Метод привязки к контакту / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_080_metod_privyazki_k_kontaktu_id IS 'Метод привязки к контакту / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_081_metod_privyazki_k_sdelke IS 'Метод привязки к сделке / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_081_metod_privyazki_k_sdelke_id IS 'Метод привязки к сделке / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_082_metod_privyazki_k_summari IS 'Метод привязки к Summari / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_082_metod_privyazki_k_summari_id IS 'Метод привязки к Summari / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_083_dostovernost_privyazki IS 'Достоверность привязки / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_084_priznak_neodnoznachnoy_privyazki IS 'Признак неоднозначной привязки / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_085_priznak_sostoyavshegosya_soedineni IS 'Признак состоявшегося соединения / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_086_priznak_propushchennogo_zvonka IS 'Признак пропущенного звонка / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_087_priznak_zhivogo_razgovora_na_osnov IS 'Признак живого разговора на основании Summari / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_088_detalizirovannaya_prichina_propush IS 'Детализированная причина пропущенного / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_088_detalizirovannaya_prichina_propush_id IS 'Детализированная причина пропущенного / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_089_priznak_postupleniya_vyzova_sotrud IS 'Признак поступления вызова сотруднику / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_090_priznak_otveta_sotrudnika IS 'Признак ответа сотрудника / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_091_vremya_ozhidaniya_otveta_s_momenta IS 'Время ожидания ответа с момента звонка в компанию / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_092_vremya_ozhidaniya_otveta_konkretno IS 'Время ожидания ответа конкретного менеджера / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_093_prodolzhitelnost_ozhidaniya_pri_pr IS 'Продолжительность ожидания при пропущенном / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_094_nalichie_otkrytoy_sdelki_na_moment IS 'Наличие открытой сделки на момент звонка / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_095_kolichestvo_otkrytyh_sdelok_na_mom IS 'Количество открытых сделок на момент звонка / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_095_kolichestvo_otkrytyh_sdelok_na_mom_id IS 'Количество открытых сделок на момент звонка / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_096_nalichie_uspeshnoy_sdelki_za_predy IS 'Наличие успешной сделки за предыдущие 350 дней / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_097_data_posledney_uspeshnoy_sdelki_do_at IS 'Дата последней успешной сделки до звонка / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_097_data_posledney_uspeshnoy_sdelki_do_date IS 'Дата последней успешной сделки до звонка / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_098_kolichestvo_dney_s_posledney_uspes IS 'Количество дней с последней успешной сделки / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_099_kategoriya_holodnyy_zvonok IS 'Категория «Холодный звонок» / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_099_kategoriya_holodnyy_zvonok_id IS 'Категория «Холодный звонок» / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_100_kategoriya_vozvrat_klienta IS 'Категория «Возврат клиента» / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_100_kategoriya_vozvrat_klienta_id IS 'Категория «Возврат клиента» / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_101_kategoriya_etap_prodazhi IS 'Категория «Этап продажи» / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_101_kategoriya_etap_prodazhi_id IS 'Категория «Этап продажи» / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_102_kategoriya_ne_opredeleno IS 'Категория «Не определено» / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_102_kategoriya_ne_opredeleno_id IS 'Категория «Не определено» / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_103_data_zvonka_po_samare_at IS 'Дата звонка по Самаре / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_103_data_zvonka_po_samare_date IS 'Дата звонка по Самаре / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_104_chas_zvonka_po_samare IS 'Час звонка по Самаре / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_104_chas_zvonka_po_samare_id IS 'Час звонка по Самаре / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_105_den_nedeli IS 'День недели / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_105_den_nedeli_id IS 'День недели / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_106_priznak_zvonka_v_rabochee_vremya IS 'Признак звонка в рабочее время / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_34_sovmestnye_raschety_6_dannye_kotorye_rassc.f_107_priznak_isklyuchennoy_telefonnoy_l IS 'Признак исключённой телефонной линии / boolean (true/false/null если неизвестно)';
CREATE TABLE IF NOT EXISTS src_35_sovmestnye_raschety_7_dannye_kotorye_rassc (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 35 CHECK(section_id=35),
 f_108_id_propushchennogo_zvonka text,
 f_109_data_i_vremya_pervoy_popytki_perez_at timestamptz,
 f_109_data_i_vremya_pervoy_popytki_perez_date date,
 f_110_vremya_do_pervoy_popytki_perezvona bigint,
 f_111_data_i_vremya_pervogo_ishodyashche_at timestamptz,
 f_111_data_i_vremya_pervogo_ishodyashche_date date,
 f_112_vremya_do_pervogo_ishodyashchego_s bigint,
 f_113_vremya_do_pervoy_popytki_svyazi_ly bigint,
 f_114_kolichestvo_popytok_perezvona_v_de bigint,
 f_115_kolichestvo_ishodyashchih_soobshch text,
 f_115_kolichestvo_ishodyashchih_soobshch_id text,
 f_116_kolichestvo_popytok_perezvona_na_s bigint,
 f_117_kolichestvo_ishodyashchih_soobshch text,
 f_117_kolichestvo_ishodyashchih_soobshch_id text,
 f_118_kolichestvo_vseh_popytok_perezvona text,
 f_118_kolichestvo_vseh_popytok_perezvona_id text,
 f_119_kolichestvo_vseh_ishodyashchih_soo text,
 f_119_kolichestvo_vseh_ishodyashchih_soo_id text,
 f_120_fakticheskiy_ispolnitel_kazhdoy_po text,
 f_120_fakticheskiy_ispolnitel_kazhdoy_po_id text,
 f_121_data_i_vremya_uspeshnogo_telefonno_at timestamptz,
 f_121_data_i_vremya_uspeshnogo_telefonno_date date,
 f_122_data_i_vremya_pervogo_otvetnogo_so_at timestamptz,
 f_122_data_i_vremya_pervogo_otvetnogo_so_date date,
 f_123_vremya_do_ustanovleniya_svyazi_s_k bigint,
 f_124_kanal_ustanovleniya_svyazi text,
 f_124_kanal_ustanovleniya_svyazi_id text,
 f_125_priznak_soblyudeniya_sla_5_minut boolean,
 f_126_priznak_soblyudeniya_reglamenta_po boolean,
 f_127_priznak_soblyudeniya_reglamenta_sl boolean,
 f_128_priznak_neotrabotannogo_propushche boolean,
 f_129_prichina_narusheniya_reglamenta jsonb,
 f_130_polnaya_hronologiya_popytok_svyazi jsonb,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE,
CHECK (f_109_data_i_vremya_pervoy_popytki_perez_at IS NULL OR f_109_data_i_vremya_pervoy_popytki_perez_date IS NULL),
CHECK (f_111_data_i_vremya_pervogo_ishodyashche_at IS NULL OR f_111_data_i_vremya_pervogo_ishodyashche_date IS NULL),
CHECK (f_121_data_i_vremya_uspeshnogo_telefonno_at IS NULL OR f_121_data_i_vremya_uspeshnogo_telefonno_date IS NULL),
CHECK (f_122_data_i_vremya_pervogo_otvetnogo_so_at IS NULL OR f_122_data_i_vremya_pervogo_otvetnogo_so_date IS NULL)
);
COMMENT ON TABLE src_35_sovmestnye_raschety_7_dannye_kotorye_rassc IS 'Совместные расчёты — 7. Данные, которые рассчитываем по каждому пропущенному обращению';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_35_sovmestnye_raschety_7_dannye_kotorye_rassc;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_35_sovmestnye_raschety_7_dannye_kotorye_rassc FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_108_id_propushchennogo_zvonka IS 'ID пропущенного звонка / text (внешний ID; сохранять без преобразования)';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_109_data_i_vremya_pervoy_popytki_perez_at IS 'Дата и время первой попытки перезвона / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_109_data_i_vremya_pervoy_popytki_perez_date IS 'Дата и время первой попытки перезвона / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_110_vremya_do_pervoy_popytki_perezvona IS 'Время до первой попытки перезвона / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_111_data_i_vremya_pervogo_ishodyashche_at IS 'Дата и время первого исходящего сообщения / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_111_data_i_vremya_pervogo_ishodyashche_date IS 'Дата и время первого исходящего сообщения / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_112_vremya_do_pervogo_ishodyashchego_s IS 'Время до первого исходящего сообщения / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_113_vremya_do_pervoy_popytki_svyazi_ly IS 'Время до первой попытки связи любым каналом / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_114_kolichestvo_popytok_perezvona_v_de IS 'Количество попыток перезвона в день обращения / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_115_kolichestvo_ishodyashchih_soobshch IS 'Количество исходящих сообщений в день обращения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_115_kolichestvo_ishodyashchih_soobshch_id IS 'Количество исходящих сообщений в день обращения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_116_kolichestvo_popytok_perezvona_na_s IS 'Количество попыток перезвона на следующий день / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_117_kolichestvo_ishodyashchih_soobshch IS 'Количество исходящих сообщений на следующий день / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_117_kolichestvo_ishodyashchih_soobshch_id IS 'Количество исходящих сообщений на следующий день / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_118_kolichestvo_vseh_popytok_perezvona IS 'Количество всех попыток перезвона / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_118_kolichestvo_vseh_popytok_perezvona_id IS 'Количество всех попыток перезвона / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_119_kolichestvo_vseh_ishodyashchih_soo IS 'Количество всех исходящих сообщений / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_119_kolichestvo_vseh_ishodyashchih_soo_id IS 'Количество всех исходящих сообщений / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_120_fakticheskiy_ispolnitel_kazhdoy_po IS 'Фактический исполнитель каждой попытки связи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_120_fakticheskiy_ispolnitel_kazhdoy_po_id IS 'Фактический исполнитель каждой попытки связи / text; для справочника — ссылка на ID + отображаемое имя';
