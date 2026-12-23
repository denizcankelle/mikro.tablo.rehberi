-- Work order progress: planned and completed quantity by operation on active work orders
-- is_EmriDurumu = 1 means active work orders. If your installation has a canceled flag, filter canceled ones too.
SELECT i.is_Kod AS WORK_ORDER, i.is_Ismi AS NAME, r.RtP_UrunKodu AS PRODUCT_CODE, s.sto_isim AS PRODUCT,
       r.RtP_OperasyonSafhaNo AS PHASE, r.RtP_OperasyonKodu AS OPERATION_CODE, o.Op_Aciklama AS OPERATION,
       r.RtP_PlanlananMiktar AS PLANNED, r.RtP_TamamlananMiktar AS COMPLETED,
       r.RtP_PlanlananMiktar - r.RtP_TamamlananMiktar AS REMAINING,
       CASE WHEN r.RtP_PlanlananMiktar > 0
            THEN ROUND(r.RtP_TamamlananMiktar * 100 / r.RtP_PlanlananMiktar, 1) END AS PERCENTAGE,
       i.is_Emri_PlanBitisTarihi AS PLANNED_END
FROM dbo.ISEMIRLERI i
JOIN dbo.URETIM_ROTA_PLANLARI r ON r.RtP_IsEmriKodu = i.is_Kod
LEFT JOIN dbo.STOKLAR s ON s.sto_kod = r.RtP_UrunKodu
LEFT JOIN dbo.URETIM_OPERASYONLARI o ON o.Op_Kodu = r.RtP_OperasyonKodu
WHERE i.is_EmriDurumu = 1
ORDER BY PLANNED_END, WORK_ORDER, PHASE;
