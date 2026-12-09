COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_121_data_i_vremya_uspeshnogo_telefonno_at IS 'Дата и время успешного телефонного соединения / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_121_data_i_vremya_uspeshnogo_telefonno_date IS 'Дата и время успешного телефонного соединения / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_122_data_i_vremya_pervogo_otvetnogo_so_at IS 'Дата и время первого ответного сообщения клиента / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_122_data_i_vremya_pervogo_otvetnogo_so_date IS 'Дата и время первого ответного сообщения клиента / timestamptz (момент) либо date (календарная дата)';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_123_vremya_do_ustanovleniya_svyazi_s_k IS 'Время до установления связи с клиентом / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_124_kanal_ustanovleniya_svyazi IS 'Канал установления связи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_124_kanal_ustanovleniya_svyazi_id IS 'Канал установления связи / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_125_priznak_soblyudeniya_sla_5_minut IS 'Признак соблюдения SLA 5 минут / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_126_priznak_soblyudeniya_reglamenta_po IS 'Признак соблюдения регламента повторных звонков / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_127_priznak_soblyudeniya_reglamenta_sl IS 'Признак соблюдения регламента следующего дня / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_128_priznak_neotrabotannogo_propushche IS 'Признак неотработанного пропущенного / boolean (true/false/null если неизвестно)';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_129_prichina_narusheniya_reglamenta IS 'Причина нарушения регламента / jsonb / массив объектов; исходную структуру не терять';
COMMENT ON COLUMN src_35_sovmestnye_raschety_7_dannye_kotorye_rassc.f_130_polnaya_hronologiya_popytok_svyazi IS 'Полная хронология попыток связи / jsonb / массив объектов; исходную структуру не терять';
CREATE OR REPLACE FUNCTION validate_identity_35() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE parent_row source_records%ROWTYPE; matched boolean := false; BEGIN SELECT * INTO parent_row FROM source_records WHERE record_id=NEW.record_id; IF parent_row.identity_origin='source' THEN  IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id=35 AND source_field_number='108') THEN matched := true; IF NEW.f_108_id_propushchennogo_zvonka IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field ID пропущенного звонка'; END IF; END IF;  IF NOT matched THEN RAISE EXCEPTION 'Source record key field is not registered for this section'; END IF; END IF; RETURN NEW; END; $$;
DROP TRIGGER IF EXISTS trg_validate_identity ON src_35_sovmestnye_raschety_7_dannye_kotorye_rassc;
CREATE TRIGGER trg_validate_identity BEFORE INSERT OR UPDATE ON src_35_sovmestnye_raschety_7_dannye_kotorye_rassc FOR EACH ROW EXECUTE FUNCTION validate_identity_35();
CREATE TABLE IF NOT EXISTS src_36_sovmestnye_raschety_8_itogovye_pokazateli (
 record_id bigint NOT NULL,
 section_id integer NOT NULL DEFAULT 36 CHECK(section_id=36),
 f_131_vsego_zvonkov bigint,
 f_132_vsego_vhodyashchih bigint,
 f_133_vsego_ishodyashchih bigint,
 f_134_prinyatye_vhodyashchie text,
 f_134_prinyatye_vhodyashchie_id text,
 f_135_propushchennye_vhodyashchie text,
 f_135_propushchennye_vhodyashchie_id text,
 f_136_protsent_propushchennyh_vhodyashch numeric,
 f_137_ishodyashchie_s_soedineniem text,
 f_137_ishodyashchie_s_soedineniem_id text,
 f_138_ishodyashchie_bez_soedineniya text,
 f_138_ishodyashchie_bez_soedineniya_id text,
 f_139_kolichestvo_zhivyh_razgovorov text,
 f_139_kolichestvo_zhivyh_razgovorov_id text,
 f_140_kolichestvo_unikalnyh_klientov_kot text,
 f_140_kolichestvo_unikalnyh_klientov_kot_id text,
 f_141_kolichestvo_unikalnyh_klientov_kot text,
 f_141_kolichestvo_unikalnyh_klientov_kot_id text,
 f_142_dozvanivaemost_po_popytkam text,
 f_142_dozvanivaemost_po_popytkam_id text,
 f_143_dozvanivaemost_po_unikalnym_klient text,
 f_143_dozvanivaemost_po_unikalnym_klient_id text,
 f_144_kolichestvo_holodnyh_zvonkov text,
 f_144_kolichestvo_holodnyh_zvonkov_id text,
 f_145_kolichestvo_vozvratnyh_zvonkov text,
 f_145_kolichestvo_vozvratnyh_zvonkov_id text,
 f_146_kolichestvo_zvonkov_po_otkrytym_sd bigint,
 f_147_dozvanivaemost_po_holodnym_zvonkam text,
 f_147_dozvanivaemost_po_holodnym_zvonkam_id text,
 f_148_dozvanivaemost_po_holodnym_zvonkam text,
 f_148_dozvanivaemost_po_holodnym_zvonkam_id text,
 f_149_dozvanivaemost_po_vozvratnym_po_po text,
 f_149_dozvanivaemost_po_vozvratnym_po_po_id text,
 f_150_dozvanivaemost_po_vozvratnym_po_kl text,
 f_150_dozvanivaemost_po_vozvratnym_po_kl_id text,
 f_151_dozvanivaemost_po_otkrytym_sdelkam text,
 f_151_dozvanivaemost_po_otkrytym_sdelkam_id text,
 f_152_dozvanivaemost_po_otkrytym_sdelkam text,
 f_152_dozvanivaemost_po_otkrytym_sdelkam_id text,
 f_153_obshchee_vremya_razgovorov text,
 f_153_obshchee_vremya_razgovorov_id text,
 f_154_srednyaya_prodolzhitelnost_razgovo bigint,
 f_155_srednee_vremya_ozhidaniya_otveta_k bigint,
 f_156_srednee_vremya_ozhidaniya_otveta_m bigint,
 f_157_srednee_vremya_ozhidaniya_pri_prop bigint,
 f_158_kolichestvo_propushchennyh_po_kazh text,
 f_158_kolichestvo_propushchennyh_po_kazh_id text,
 f_159_protsent_propushchennyh_po_kazhdoy numeric,
 f_160_kolichestvo_otrabotannyh_propushch text,
 f_160_kolichestvo_otrabotannyh_propushch_id text,
 f_161_protsent_otrabotannyh_propushchenn numeric,
 f_162_kolichestvo_neotrabotannyh_propush text,
 f_162_kolichestvo_neotrabotannyh_propush_id text,
 f_163_protsent_neotrabotannyh_propushche numeric,
 f_164_srednee_vremya_reaktsii_na_propush bigint,
 f_165_kolichestvo_narusheniy_sla text,
 f_165_kolichestvo_narusheniy_sla_id text,
 f_166_protsent_narusheniy_sla numeric,
 f_167_kolichestvo_povtornyh_popytok_zvon text,
 f_167_kolichestvo_povtornyh_popytok_zvon_id text,
 f_168_kolichestvo_popytok_svyazi_cherez bigint,
 f_169_dolya_prinyatyh_zvonkov_kazhdym_me numeric,
 f_170_kolichestvo_vhodyashchih_po_chasam text,
 f_170_kolichestvo_vhodyashchih_po_chasam_id text,
 f_171_kolichestvo_ishodyashchih_po_chasa text,
 f_171_kolichestvo_ishodyashchih_po_chasa_id text,
 f_172_kolichestvo_propushchennyh_po_chas text,
 f_172_kolichestvo_propushchennyh_po_chas_id text,
 f_173_kolichestvo_zhivyh_razgovorov_po_c text,
 f_173_kolichestvo_zhivyh_razgovorov_po_c_id text,
 f_174_kolichestvo_zvonkov_s_privyazkoy_k bigint,
 f_175_protsent_zvonkov_s_privyazkoy_k_ko numeric,
 f_176_kolichestvo_zvonkov_s_privyazkoy_k bigint,
 f_177_protsent_zvonkov_s_privyazkoy_k_sd numeric,
 f_178_kolichestvo_zvonkov_s_privyazkoy_k bigint,
 f_179_protsent_zvonkov_s_privyazkoy_k_su numeric,
 f_180_kolichestvo_zvonkov_bez_privyazki bigint,
 f_181_protsent_zvonkov_bez_privyazki numeric,
 f_182_kolichestvo_zvonkov_s_neodnoznachn bigint,
 f_183_kolichestvo_zvonkov_bez_opredelenn bigint,
 PRIMARY KEY(record_id),
 FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE
);
COMMENT ON TABLE src_36_sovmestnye_raschety_8_itogovye_pokazateli IS 'Совместные расчёты — 8. Итоговые показатели для дашборда';
DROP TRIGGER IF EXISTS trg_snapshot_row_change ON src_36_sovmestnye_raschety_8_itogovye_pokazateli;
CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON src_36_sovmestnye_raschety_8_itogovye_pokazateli FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_131_vsego_zvonkov IS 'Всего звонков / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_132_vsego_vhodyashchih IS 'Всего входящих / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_133_vsego_ishodyashchih IS 'Всего исходящих / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_134_prinyatye_vhodyashchie IS 'Принятые входящие / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_134_prinyatye_vhodyashchie_id IS 'Принятые входящие / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_135_propushchennye_vhodyashchie IS 'Пропущенные входящие / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_135_propushchennye_vhodyashchie_id IS 'Пропущенные входящие / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_136_protsent_propushchennyh_vhodyashch IS 'Процент пропущенных входящих / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_137_ishodyashchie_s_soedineniem IS 'Исходящие с соединением / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_137_ishodyashchie_s_soedineniem_id IS 'Исходящие с соединением / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_138_ishodyashchie_bez_soedineniya IS 'Исходящие без соединения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_138_ishodyashchie_bez_soedineniya_id IS 'Исходящие без соединения / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_139_kolichestvo_zhivyh_razgovorov IS 'Количество живых разговоров / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_139_kolichestvo_zhivyh_razgovorov_id IS 'Количество живых разговоров / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_140_kolichestvo_unikalnyh_klientov_kot IS 'Количество уникальных клиентов, которым звонили / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_140_kolichestvo_unikalnyh_klientov_kot_id IS 'Количество уникальных клиентов, которым звонили / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_141_kolichestvo_unikalnyh_klientov_kot IS 'Количество уникальных клиентов, которым дозвонились / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_141_kolichestvo_unikalnyh_klientov_kot_id IS 'Количество уникальных клиентов, которым дозвонились / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_142_dozvanivaemost_po_popytkam IS 'Дозваниваемость по попыткам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_142_dozvanivaemost_po_popytkam_id IS 'Дозваниваемость по попыткам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_143_dozvanivaemost_po_unikalnym_klient IS 'Дозваниваемость по уникальным клиентам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_143_dozvanivaemost_po_unikalnym_klient_id IS 'Дозваниваемость по уникальным клиентам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_144_kolichestvo_holodnyh_zvonkov IS 'Количество холодных звонков / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_144_kolichestvo_holodnyh_zvonkov_id IS 'Количество холодных звонков / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_145_kolichestvo_vozvratnyh_zvonkov IS 'Количество возвратных звонков / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_145_kolichestvo_vozvratnyh_zvonkov_id IS 'Количество возвратных звонков / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_146_kolichestvo_zvonkov_po_otkrytym_sd IS 'Количество звонков по открытым сделкам / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_147_dozvanivaemost_po_holodnym_zvonkam IS 'Дозваниваемость по холодным звонкам — по попыткам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_147_dozvanivaemost_po_holodnym_zvonkam_id IS 'Дозваниваемость по холодным звонкам — по попыткам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_148_dozvanivaemost_po_holodnym_zvonkam IS 'Дозваниваемость по холодным звонкам — по клиентам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_148_dozvanivaemost_po_holodnym_zvonkam_id IS 'Дозваниваемость по холодным звонкам — по клиентам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_149_dozvanivaemost_po_vozvratnym_po_po IS 'Дозваниваемость по возвратным — по попыткам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_149_dozvanivaemost_po_vozvratnym_po_po_id IS 'Дозваниваемость по возвратным — по попыткам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_150_dozvanivaemost_po_vozvratnym_po_kl IS 'Дозваниваемость по возвратным — по клиентам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_150_dozvanivaemost_po_vozvratnym_po_kl_id IS 'Дозваниваемость по возвратным — по клиентам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_151_dozvanivaemost_po_otkrytym_sdelkam IS 'Дозваниваемость по открытым сделкам — по попыткам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_151_dozvanivaemost_po_otkrytym_sdelkam_id IS 'Дозваниваемость по открытым сделкам — по попыткам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_152_dozvanivaemost_po_otkrytym_sdelkam IS 'Дозваниваемость по открытым сделкам — по клиентам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_152_dozvanivaemost_po_otkrytym_sdelkam_id IS 'Дозваниваемость по открытым сделкам — по клиентам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_153_obshchee_vremya_razgovorov IS 'Общее время разговоров / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_153_obshchee_vremya_razgovorov_id IS 'Общее время разговоров / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_154_srednyaya_prodolzhitelnost_razgovo IS 'Средняя продолжительность разговора / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_155_srednee_vremya_ozhidaniya_otveta_k IS 'Среднее время ожидания ответа компании / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_156_srednee_vremya_ozhidaniya_otveta_m IS 'Среднее время ожидания ответа менеджера / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_157_srednee_vremya_ozhidaniya_pri_prop IS 'Среднее время ожидания при пропущенном / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_158_kolichestvo_propushchennyh_po_kazh IS 'Количество пропущенных по каждой причине / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_158_kolichestvo_propushchennyh_po_kazh_id IS 'Количество пропущенных по каждой причине / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_159_protsent_propushchennyh_po_kazhdoy IS 'Процент пропущенных по каждой причине / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_160_kolichestvo_otrabotannyh_propushch IS 'Количество отработанных пропущенных / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_160_kolichestvo_otrabotannyh_propushch_id IS 'Количество отработанных пропущенных / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_161_protsent_otrabotannyh_propushchenn IS 'Процент отработанных пропущенных / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_162_kolichestvo_neotrabotannyh_propush IS 'Количество неотработанных пропущенных / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_162_kolichestvo_neotrabotannyh_propush_id IS 'Количество неотработанных пропущенных / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_163_protsent_neotrabotannyh_propushche IS 'Процент неотработанных пропущенных / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_164_srednee_vremya_reaktsii_na_propush IS 'Среднее время реакции на пропущенный / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_165_kolichestvo_narusheniy_sla IS 'Количество нарушений SLA / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_165_kolichestvo_narusheniy_sla_id IS 'Количество нарушений SLA / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_166_protsent_narusheniy_sla IS 'Процент нарушений SLA / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_167_kolichestvo_povtornyh_popytok_zvon IS 'Количество повторных попыток звонков / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_167_kolichestvo_povtornyh_popytok_zvon_id IS 'Количество повторных попыток звонков / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_168_kolichestvo_popytok_svyazi_cherez IS 'Количество попыток связи через сообщения / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_169_dolya_prinyatyh_zvonkov_kazhdym_me IS 'Доля принятых звонков каждым менеджером / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_170_kolichestvo_vhodyashchih_po_chasam IS 'Количество входящих по часам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_170_kolichestvo_vhodyashchih_po_chasam_id IS 'Количество входящих по часам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_171_kolichestvo_ishodyashchih_po_chasa IS 'Количество исходящих по часам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_171_kolichestvo_ishodyashchih_po_chasa_id IS 'Количество исходящих по часам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_172_kolichestvo_propushchennyh_po_chas IS 'Количество пропущенных по часам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_172_kolichestvo_propushchennyh_po_chas_id IS 'Количество пропущенных по часам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_173_kolichestvo_zhivyh_razgovorov_po_c IS 'Количество живых разговоров по часам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_173_kolichestvo_zhivyh_razgovorov_po_c_id IS 'Количество живых разговоров по часам / text; для справочника — ссылка на ID + отображаемое имя';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_174_kolichestvo_zvonkov_s_privyazkoy_k IS 'Количество звонков с привязкой к контакту / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_175_protsent_zvonkov_s_privyazkoy_k_ko IS 'Процент звонков с привязкой к контакту / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_176_kolichestvo_zvonkov_s_privyazkoy_k IS 'Количество звонков с привязкой к сделке / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_177_protsent_zvonkov_s_privyazkoy_k_sd IS 'Процент звонков с привязкой к сделке / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_178_kolichestvo_zvonkov_s_privyazkoy_k IS 'Количество звонков с привязкой к Summari / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_179_protsent_zvonkov_s_privyazkoy_k_su IS 'Процент звонков с привязкой к Summari / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_180_kolichestvo_zvonkov_bez_privyazki IS 'Количество звонков без привязки / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_181_protsent_zvonkov_bez_privyazki IS 'Процент звонков без привязки / numeric; доля 0–1, score по исходной шкале; шкалу зафиксировать';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_182_kolichestvo_zvonkov_s_neodnoznachn IS 'Количество звонков с неоднозначной привязкой / integer/decimal; длительность в секундах, счётчик целый';
COMMENT ON COLUMN src_36_sovmestnye_raschety_8_itogovye_pokazateli.f_183_kolichestvo_zvonkov_bez_opredelenn IS 'Количество звонков без определённого сотрудника / integer/decimal; длительность в секундах, счётчик целый';
CREATE OR REPLACE FUNCTION preserve_source_record_history() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE history_table text; snapshot jsonb; next_version integer; BEGIN IF TG_OP='DELETE' THEN RAISE EXCEPTION 'Source records are retained; mark is_deleted instead'; END IF; IF OLD.update_policy='A2' THEN RAISE EXCEPTION 'A2 event records are append-only'; END IF; IF COALESCE(current_setting('avenue.skip_record_snapshot',true),'off')='on' THEN RETURN NEW; END IF; SELECT storage_table INTO history_table FROM field_registry WHERE section_id=OLD.section_id ORDER BY registry_id LIMIT 1; IF history_table IS NOT NULL THEN EXECUTE format('SELECT to_jsonb(t) FROM %I t WHERE record_id=$1',history_table) INTO snapshot USING OLD.record_id; END IF; SELECT COALESCE(MAX(version_no),0)+1 INTO next_version FROM source_record_versions WHERE record_id=OLD.record_id; INSERT INTO source_record_versions(record_id,version_no,source_updated_at,content_hash,raw_payload,normalized_snapshot) VALUES(OLD.record_id,next_version,OLD.source_updated_at,md5(OLD.raw_payload::text || COALESCE(snapshot::text,'')),OLD.raw_payload,COALESCE(snapshot,'{}'::jsonb)); RETURN NEW; END; $$;
DROP TRIGGER IF EXISTS trg_source_record_history ON source_records;
CREATE TRIGGER trg_source_record_history BEFORE UPDATE OR DELETE ON source_records FOR EACH ROW EXECUTE FUNCTION preserve_source_record_history();
CREATE OR REPLACE FUNCTION prevent_version_mutation() RETURNS trigger LANGUAGE plpgsql AS $$ BEGIN RAISE EXCEPTION 'source_record_versions are append-only'; END; $$;
DROP TRIGGER IF EXISTS trg_source_record_version_immutable ON source_record_versions;
CREATE TRIGGER trg_source_record_version_immutable BEFORE UPDATE OR DELETE ON source_record_versions FOR EACH ROW EXECUTE FUNCTION prevent_version_mutation();
INSERT INTO schema_migrations(version) VALUES ('001_initial_schema') ON CONFLICT DO NOTHING;
