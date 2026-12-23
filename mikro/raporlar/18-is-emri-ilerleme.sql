-- İş emri ilerlemesi: aktif iş emirlerinde operasyon bazında planlanan ve tamamlanan miktar
-- is_EmriDurumu = 1 aktif iş emirleridir. Kurulumunuzda iptal alanı varsa iptal edilenleri de ayrıca süzün.
SELECT i.is_Kod AS IS_EMRI, i.is_Ismi AS ADI, r.RtP_UrunKodu AS URUN_KODU, s.sto_isim AS URUN,
       r.RtP_OperasyonSafhaNo AS SAFHA, r.RtP_OperasyonKodu AS OPERASYON_KODU, o.Op_Aciklama AS OPERASYON,
       r.RtP_PlanlananMiktar AS PLANLANAN, r.RtP_TamamlananMiktar AS TAMAMLANAN,
       r.RtP_PlanlananMiktar - r.RtP_TamamlananMiktar AS KALAN,
       CASE WHEN r.RtP_PlanlananMiktar > 0
            THEN ROUND(r.RtP_TamamlananMiktar * 100 / r.RtP_PlanlananMiktar, 1) END AS YUZDE,
       i.is_Emri_PlanBitisTarihi AS PLAN_BITIS
FROM dbo.ISEMIRLERI i
JOIN dbo.URETIM_ROTA_PLANLARI r ON r.RtP_IsEmriKodu = i.is_Kod
LEFT JOIN dbo.STOKLAR s ON s.sto_kod = r.RtP_UrunKodu
LEFT JOIN dbo.URETIM_OPERASYONLARI o ON o.Op_Kodu = r.RtP_OperasyonKodu
WHERE i.is_EmriDurumu = 1
ORDER BY PLAN_BITIS, IS_EMRI, SAFHA;
