--
-- PostgreSQL database dump
--

\restrict I86K1LKd8UZWuQIQTEQAquKi67tsaO4JbCZO6JweFRRptMKydyaB9m4Ks02vJOD

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

-- Started on 2026-06-10 23:02:26

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 219 (class 1259 OID 16389)
-- Name: migration; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.migration (
    version character varying(180) NOT NULL,
    apply_time integer
);


ALTER TABLE public.migration OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16396)
-- Name: news; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.news (
    id integer NOT NULL,
    title character varying(255) NOT NULL,
    slug character varying(255) NOT NULL,
    content text NOT NULL,
    author character varying(255) NOT NULL,
    created_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP,
    category character varying(255),
    img_path character varying(255)
);


ALTER TABLE public.news OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16395)
-- Name: news_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.news_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.news_id_seq OWNER TO postgres;

--
-- TOC entry 5024 (class 0 OID 0)
-- Dependencies: 220
-- Name: news_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.news_id_seq OWNED BY public.news.id;


--
-- TOC entry 4860 (class 2604 OID 16399)
-- Name: news id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.news ALTER COLUMN id SET DEFAULT nextval('public.news_id_seq'::regclass);


--
-- TOC entry 5016 (class 0 OID 16389)
-- Dependencies: 219
-- Data for Name: migration; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.migration (version, apply_time) FROM stdin;
m000000_000000_base	1781063235
m260610_034350_create_news_table	1781063238
\.


--
-- TOC entry 5018 (class 0 OID 16396)
-- Dependencies: 221
-- Data for Name: news; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.news (id, title, slug, content, author, created_at, category, img_path) FROM stdin;
9	Human Initiative Terima Penghargaan LAZNAS Terbaik di Indonesia	human-initiative-terima-penghargaan-laznas-terbaik-indonesia	JAKARTA – Human Initiative kembali mengukir prestasi dengan menerima penghargaan LAZNAS Terbaik di Indonesia. Penghargaan ini merupakan bentuk pengakuan atas komitmen dan kinerja organisasi dalam mengelola dana zakat, infak, dan sedekah (ZIS) secara transparan dan akuntabel. Penghargaan ini juga menjadi motivasi bagi Human Initiative untuk terus meningkatkan kualitas pelayanan dan manfaat bagi masyarakat yang membutuhkan. Human Initiative mengucapkan terima kasih kepada semua pihak yang telah mempercayakan dana ZIS-nya kepada organisasi. Penghargaan ini dipersembahkan untuk kemanusiaan.	bima dharma yahya	2026-06-02 10:10:00	Berita	uploads/news/dummy_1.jpg
1	Melalui Sebar Qurban, PT Comtelindo Bantu Perluas Akses Daging Qurban bagi Masyarakat	sebar-qurban-pt-comtelindo-bantu-perluas-akses-daging-qurban	BALIKPAPAN – Iduladha menjadi momentum untuk memperkuat nilai kepedulian dan berbagi manfaat kepada sesama. Semangat inilah yang melandasi kolaborasi antara PT Comtelindo dan Human Initiative dalam program Sebar Qurban tahun ini. Kolaborasi ini bertujuan untuk meluaskan jangkauan distribusi daging qurban kepada masyarakat yang membutuhkan, khususnya di wilayah Balikpapan dan sekitarnya. Melalui inisiatif ini, PT Comtelindo memberikan dukungan nyata dalam mempermudah akses daging qurban bagi mereka yang berhak menerima. Hal ini sejalan dengan komitmen perusahaan untuk memberikan kontribusi positif bagi kesejahteraan masyarakat sekitar. Proses distribusi dilakukan dengan penuh ketelitian untuk memastikan daging qurban sampai ke tangan yang tepat. Semangat berbagi ini diharapkan dapat memberikan kebahagiaan dan keberkahan bagi semua pihak yang terlibat dalam momentum Iduladha ini. Human Initiative mengapresiasi dukungan PT Comtelindo dalam upaya bersama memberikan manfaat yang lebih luas bagi masyarakat.	bima dharma yahya	2026-06-10 10:00:00	Aksi	uploads/news/dummy_1.jpg
2	Human Initiative Launch TOC: Fokus Dampak Positif pada Masyarakat	human-initiative-launch-toc-fokus-dampak-positif-masyarakat	JAKARTA – Human Initiative secara resmi meluncurkan Theory of Change (TOC) sebagai panduan strategis baru dalam menjalankan berbagai program kemanusiaan dan pembangunan. Peluncuran ini menegaskan kembali komitmen organisasi untuk menciptakan dampak positif yang berkelanjutan bagi masyarakat. Melalui strategi TOC ini, Human Initiative berfokus pada hasil yang terukur dan efektivitas intervensi program di lapangan. TOC ini menempatkan masyarakat sebagai pusat dari setiap upaya perubahan. Pendekatan ini diharapkan dapat meningkatkan akuntabilitas dan efisiensi dalam pencapaian tujuan organisasi. Dengan peluncuran TOC ini, Human Initiative siap melangkah lebih maju dalam memberikan manfaat yang lebih bermakna bagi masyarakat di berbagai wilayah kerja organisasi.	bima dharma yahya	2026-06-09 09:30:00	Feature	uploads/news/dummy_1.jpg
3	Bantuan Gempa Cianjur: Human Initiative Distribusikan Hunian Tetap	bantuan-gempa-cianjur-human-initiative-distribusikan-hunian-tetap	CIANJUR – Human Initiative terus menunjukkan komitmennya dalam membantu proses pemulihan pascagempa Cianjur. Salah satu upaya nyata yang dilakukan adalah melalui pendistribusian Hunian Tetap (Huntap) bagi warga terdampak. Hunian ini dirancang untuk memberikan keamanan dan kenyamanan bagi warga yang kehilangan tempat tinggal akibat bencana. Proses pembangunan huntap dilakukan dengan melibatkan berbagai pihak dan memperhatikan kebutuhan warga. Dengan adanya huntap ini, diharapkan warga dapat kembali menata kehidupan mereka dengan lebih baik. Human Initiative mengucapkan terima kasih kepada semua pihak yang telah mendukung upaya pemulihan ini.	bima dharma yahya	2026-06-08 11:15:00	Aksi	uploads/news/dummy_1.jpg
4	Kolaborasi dengan Grab Indonesia: Human Initiative Dukung Sektor UMKM	kolaborasi-grab-indonesia-human-initiative-dukung-sektor-umkm	JAKARTA – Human Initiative menjalin kolaborasi strategis dengan Grab Indonesia untuk memberikan dukungan bagi sektor Usaha Mikro, Kecil, dan Menengah (UMKM). Kolaborasi ini bertujuan untuk meningkatkan kapasitas dan akses pasar bagi para pelaku UMKM. Melalui berbagai inisiatif bersama, diharapkan UMKM dapat tumbuh dan berkembang di tengah tantangan ekonomi. Dukungan yang diberikan mencakup pelatihan, pendampingan, dan penyediaan akses teknologi. Kolaborasi ini merupakan wujud komitmen bersama untuk mendorong pertumbuhan ekonomi yang inklusif dan berkelanjutan. Human Initiative menyambut baik kerja sama ini dalam upaya memberdayakan UMKM di Indonesia.	bima dharma yahya	2026-06-07 14:00:00	Collaborate	uploads/news/dummy_1.jpg
5	Laporan Tahunan Human Initiative 2023: Capaian dan Tantangan	laporan-tahunan-human-initiative-2023-capaian-dan-tantangan	JAKARTA – Human Initiative secara resmi merilis Laporan Tahunan 2023 yang menyoroti berbagai capaian dan tantangan dalam menjalankan misi kemanusiaan dan pembangunan. Laporan ini memberikan gambaran komprehensif mengenai kinerja organisasi selama setahun terakhir. Berbagai program kemanusiaan di bidang pendidikan, kesehatan, pemberdayaan ekonomi, dan respons bencana telah memberikan manfaat bagi ribuan penerima manfaat. Namun, tantangan juga masih dihadapi dalam upaya menciptakan dampak yang lebih luas dan berkelanjutan. Laporan ini merupakan wujud akuntabilitas organisasi kepada publik dan donatur. Human Initiative berkomitmen untuk terus meningkatkan efektivitas program dan memberikan kontribusi terbaik bagi kemanusiaan.	bima dharma yahya	2026-06-06 16:30:00	Berita	uploads/news/dummy_1.jpg
6	Inisiatif untuk Anak Palestina: Human Initiative Berikan Bantuan Pendidikan	inisiatif-anak-palestina-human-initiative-berikan-bantuan-pendidikan	GAZA – Human Initiative terus berkomitmen untuk membantu anak-anak Palestina mendapatkan akses pendidikan yang layak. Melalui berbagai program bantuan, diharapkan anak-anak Palestina dapat terus belajar dan menggapai cita-cita mereka. Bantuan pendidikan yang diberikan mencakup penyediaan sarana dan prasarana belajar, beasiswa, dan pelatihan bagi para guru. Upaya ini dilakukan di tengah situasi sulit akibat konflik berkepanjangan. Human Initiative mengajak semua pihak untuk ikut serta dalam memberikan dukungan bagi pendidikan anak-anak Palestina. Donasi yang diberikan akan sangat berarti bagi masa depan mereka.	bima dharma yahya	2026-06-05 08:45:00	Aksi	uploads/news/dummy_1.jpg
7	Program Pemberdayaan Ekonomi Perempuan: Kisah Sukses Ibu Sri	program-pemberdayaan-ekonomi-perempuan-kisah-sukses-ibu-sri	YOGYAKARTA – Human Initiative terus berupaya memberdayakan ekonomi perempuan melalui berbagai program pelatihan dan pendampingan. Salah satu kisah sukses datang dari Ibu Sri, seorang peserta program pemberdayaan ekonomi perempuan di Yogyakarta. Melalui program ini, Ibu Sri mendapatkan pelatihan mengenai keterampilan menjahit dan manajemen usaha. Berkat ketekunan dan kerja kerasnya, Ibu Sri berhasil mendirikan usaha menjahit yang kini terus berkembang. Program ini diharapkan dapat meningkatkan kemandirian ekonomi perempuan dan memberikan dampak positif bagi keluarga. Human Initiative bangga dapat menjadi bagian dari kisah sukses para perempuan Indonesia.	bima dharma yahya	2026-06-04 13:20:00	Feature	uploads/news/dummy_1.jpg
8	Kemitraan Strategis Berbagai Pihak: Human Initiative Gelar Diskusi Publik	kemitraan-strategis-berbagai-pihak-human-initiative-gelar-diskusi-publik	JAKARTA – Human Initiative menggelar diskusi publik bertema "Kemitraan Strategis Berbagai Pihak dalam Upaya Kemanusiaan dan Pembangunan". Diskusi ini bertujuan untuk mendorong kolaborasi antara berbagai pihak, termasuk pemerintah, sektor swasta, akademisi, dan organisasi masyarakat sipil. Melalui diskusi ini, diharapkan terjalin kemitraan strategis yang dapat memperkuat efektivitas program-program kemanusiaan dan pembangunan. Kemitraan strategis ini merupakan kunci dalam mencapai tujuan pembangunan yang berkelanjutan. Human Initiative berkomitmen untuk terus memfasilitasi diskusi dan kolaborasi antar pihak untuk kesejahteraan masyarakat.	bima dharma yahya	2026-06-03 15:55:00	Collaborate	uploads/news/dummy_1.jpg
10	Respon Banjir di Parung: Human Initiative Distribusikan Bantuan Logistik	respon-banjir-parung-human-initiative-distribusikan-bantuan-logistik	BOGOR – Human Initiative terus bergerak cepat dalam memberikan respon terhadap bencana banjir di Parung, Bogor. Salah satu upaya nyata yang dilakukan adalah melalui pendistribusian bantuan logistik bagi warga terdampak. Bantuan logistik yang diberikan mencakup makanan pokok, air bersih, selimut, dan perlengkapan kebersihan. Upaya ini dilakukan untuk meringankan beban warga terdampak banjir. Human Initiative mengucapkan terima kasih kepada semua pihak yang telah mendukung upaya respon bencana ini. Donasi yang diberikan akan sangat berarti bagi proses pemulihan pascabencana.	bima dharma yahya	2026-06-01 12:40:00	Aksi	uploads/news/dummy_1.jpg
11	Kisah Inspiratif Relawan Human Initiative: Pengabdian untuk Kemanusiaan	kisah-inspiratif-relawan-human-initiative-pengabdian-untuk-kemanusiaan	JAKARTA – Human Initiative bangga memiliki relawan yang berdedikasi tinggi dalam menjalankan misi kemanusiaan. Salah satu kisah inspiratif datang dari seorang relawan Human Initiative yang telah memberikan pengabdian untuk kemanusiaan di berbagai wilayah kerja organisasi. Dedikasi dan semangat para relawan menjadi kekuatan utama dalam pencapaian tujuan organisasi. Kisah inspiratif ini diharapkan dapat memotivasi generasi muda untuk ikut serta dalam upaya kemanusiaan. Human Initiative berkomitmen untuk terus memfasilitasi dan mengembangkan kapasitas para relawan.	bima dharma yahya	2026-05-31 14:15:00	Feature	uploads/news/dummy_1.jpg
12	Sinergi Kemanusiaan dengan BUMN: Human Initiative Jalin Kerja Sama	sinergi-kemanusiaan-bumn-human-initiative-jalin-kerja-sama	JAKARTA – Human Initiative terus berupaya menjalin sinergi kemanusiaan dengan berbagai pihak, termasuk Badan Usaha Milik Negara (BUMN). Sinergi kemanusiaan ini bertujuan untuk memperkuat efektivitas program-program kemanusiaan dan pembangunan. Melalui kerja sama ini, diharapkan terjalin kolaborasi strategis dalam upaya kesejahteraan masyarakat. Sinergi kemanusiaan ini merupakan kunci dalam mencapai tujuan pembangunan yang berkelanjutan. Human Initiative berkomitmen untuk terus memfasilitasi dan mengembangkan kolaborasi dengan berbagai pihak untuk kesejahteraan masyarakat.	bima dharma yahya	2026-05-30 16:50:00	Collaborate	uploads/news/dummy_1.jpg
13	Peresmian Hunian Tetap Gempa Cianjur: Human Initiative Resmikan Huntap	peresmian-hunian-tetap-gempa-cianjur-human-initiative-resmikan-huntap	CIANJUR – Human Initiative secara resmi meresmikan Hunian Tetap (Huntap) bagi warga terdampak gempa Cianjur. Peresmian Huntap ini merupakan bentuk nyata komitmen organisasi dalam membantu proses pemulihan pascabencana. Huntap ini dirancang untuk memberikan keamanan dan kenyamanan bagi warga yang kehilangan tempat tinggal akibat gempa. Proses peresmian Huntap dihadiri oleh berbagai pihak dan mendapat respon positif dari warga. Dengan adanya huntap ini, diharapkan warga dapat kembali menata kehidupan mereka dengan lebih baik. Human Initiative mengucapkan terima kasih kepada semua pihak yang telah mendukung upaya pemulihan ini.	bima dharma yahya	2026-05-29 09:05:00	Aksi	uploads/news/dummy_1.jpg
14	Wawancara Eksklusif TOC Human Initiative: Fokus Dampak pada Masyarakat	wawancara-eksklusif-toc-human-initiative-fokus-dampak-pada-masyarakat	JAKARTA – Human Initiative Launch TOC: Fokus Dampak Positif pada Masyarakat telah secara resmi meluncurkan Theory of Change (TOC) sebagai panduan strategis baru dalam menjalankan berbagai program kemanusiaan dan pembangunan. Peluncuran ini menegaskan kembali komitmen organisasi untuk menciptakan dampak positif yang berkelanjutan bagi masyarakat. Melalui strategi TOC ini, Human Initiative berfokus pada hasil yang terukur dan efektivitas intervensi program di lapangan. TOC ini menempatkan masyarakat sebagai pusat dari setiap upaya perubahan. Pendekatan ini diharapkan dapat meningkatkan akuntabilitas dan efisiensi dalam pencapaian tujuan organisasi. Dengan peluncuran TOC ini, Human Initiative siap melangkah lebih maju dalam memberikan manfaat yang lebih bermakna bagi masyarakat di berbagai wilayah kerja organisasi.	bima dharma yahya	2026-05-28 11:30:00	Feature	uploads/news/dummy_1.jpg
15	Donasi Multipihak untuk Kemanusiaan: Human Initiative Ajak Berpartisipasi	donasi-multipihak-kemanusiaan-human-initiative-ajak-berpartisipasi	JAKARTA – Human Initiative mengajak semua pihak untuk ikut serta dalam memberikan dukungan bagi upaya kemanusiaan. Melalui donasi multipihak, diharapkan dapat memberikan manfaat yang lebih luas bagi masyarakat yang membutuhkan. Donasi multipihak ini merupakan kunci dalam memperkuat efektivitas program-program kemanusiaan dan pembangunan. Human Initiative berkomitmen untuk terus memfasilitasi dan mengembangkan kolaborasi multipihak untuk kesejahteraan masyarakat. Donasi yang diberikan akan sangat berarti bagi kemanusiaan.	bima dharma yahya	2026-05-27 13:00:00	Collaborate	uploads/news/dummy_1.jpg
16	Update Program Ramadhan Human Initiative: Capaian dan Evaluasi	update-program-ramadhan-human-initiative-capaian-dan-evaluasi	JAKARTA – Human Initiative secara resmi merilis Laporan Tahunan 2023 yang menyoroti berbagai capaian dan tantangan dalam menjalankan misi kemanusiaan dan pembangunan. Laporan ini memberikan gambaran komprehensif mengenai kinerja organisasi selama setahun terakhir. Berbagai program kemanusiaan di bidang pendidikan, kesehatan, pemberdayaan ekonomi, dan respons bencana telah memberikan manfaat bagi ribuan penerima manfaat. Namun, tantangan juga masih dihadapi dalam upaya menciptakan dampak yang lebih luas dan berkelanjutan. Laporan ini merupakan wujud akuntabilitas organisasi kepada publik dan donatur. Human Initiative berkomitmen untuk terus meningkatkan efektivitas program dan memberikan kontribusi terbaik bagi kemanusiaan.	bima dharma yahya	2026-05-26 15:35:00	Berita	uploads/news/dummy_1.jpg
\.


--
-- TOC entry 5025 (class 0 OID 0)
-- Dependencies: 220
-- Name: news_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.news_id_seq', 16, true);


--
-- TOC entry 4863 (class 2606 OID 16394)
-- Name: migration migration_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migration
    ADD CONSTRAINT migration_pkey PRIMARY KEY (version);


--
-- TOC entry 4866 (class 2606 OID 16409)
-- Name: news news_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.news
    ADD CONSTRAINT news_pkey PRIMARY KEY (id);


--
-- TOC entry 4868 (class 2606 OID 16411)
-- Name: news news_slug_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.news
    ADD CONSTRAINT news_slug_key UNIQUE (slug);


--
-- TOC entry 4864 (class 1259 OID 16412)
-- Name: idx-news-slug; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx-news-slug" ON public.news USING btree (slug);


-- Completed on 2026-06-10 23:02:27

--
-- PostgreSQL database dump complete
--

\unrestrict I86K1LKd8UZWuQIQTEQAquKi67tsaO4JbCZO6JweFRRptMKydyaB9m4Ks02vJOD

