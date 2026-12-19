Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0A8606A336
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 06:00:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CHfsZNd3;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YCKwF1VC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NuAYQN4DoMxiFbPoxHY9fTBvllhBAST8Js/edyBmIxA=; b=CHfsZNd3eXokkX
	ifGvJlrFWYBczVPV4ueYfw64U4RgEzGnSpWLidNovexPdPka791TAR+4ecaqeWUWE3Ppk4INWZfX0
	ENAafYhrjD7pjxfsLjVzouKBSeSFT64UlSJqrkUs0KelY8lvJ7nKDLOP6mrF8okYkB0hiy42BhstF
	IZ6uq24hzWqEAsepqb9JMkCGJ+jJNwKrJw4EjynxUoMC8+tdB4FN15O8J3bZBf1sG/HbarumnO6JK
	VP1GODCC+PaZX0s+QakvMXliB6zWdNRC/eTsLRDSThI1vrb7H3toYIB+dYED39kCktoijFXWr8BgD
	PPiOVcGlq98mUhyoD0Yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUX-000000048XW-3spv;
	Sat, 19 Dec 2026 06:00:26 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUF-000000048Fg-1eTZ
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 06:00:08 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c567956a12fso477922666b.2
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 22:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660006; x=1798264806; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NuAYQN4DoMxiFbPoxHY9fTBvllhBAST8Js/edyBmIxA=;
        b=YCKwF1VCXBfTqocVmrWrLTqCT4CdwsDb9O7k8jaMMkIHrqwd3d4jRvxuESZ5P/kVCP
         XRShr5FBHarjGiC9+Kig2bF4rEUsJXjBxRjQyTRqXoFiCd0cRaRNMbe8J/EAuZJqtbUZ
         Xd/o9+8KVV9rdxVLSzfDshsxKMnHTvixbXwmW4eGIrEYRa+0XFZGtq9V3f07Jw27w5wZ
         LpOV/A/GzoTyKXHntJpiehe24kSWRsUlXIQR6r+iWG27Wj3pxUwk/twKoFvT68iUszF9
         e7TV6Kk9JYaUqUmCLwYWyDV108Lmpn34To6izZn9PtoZABq+qfjRb/6caM7R7W9OKEjU
         Mt3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660006; x=1798264806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NuAYQN4DoMxiFbPoxHY9fTBvllhBAST8Js/edyBmIxA=;
        b=paRWTApohyOVemr2bOZEoP1fm8MF1Pqt+RIm4zCPf7DHdTnSgP+xOlE/4mU3hRZ0yh
         j5YLwSZ70kGytxjgah8YRY8QHQ7qfxmOwB3A9DeooRouqQFUSum9vYZZSyEWs4MPkwVM
         BeVqVDHpH0olk2DDvFDEOvW9JVtUu3//eSyz+qDIJakQHkk0+1m0hOKouFYjVHf45gNr
         eYvMhL1Lmx/joFPUgh2Z7ab9dJ2yD90QQq6t5UFiCltHY/gMTYzHTg3WU1hBVJdZanwh
         UcyzT9Ft1GZM+O7xhYdLBnRfgl0d+/SnC4stR2ieBNJK2efFYq8ADCPCrcHR3q5ChtHz
         V1Bw==
X-Forwarded-Encrypted: i=1; AL+hErG0JMM2ofyALFabFz06G4nHjYtLuh0dbnhq8baK43UOBwK0aGwCh17ghHhzFblONofvd/CVvCg=@lists.infradead.org
X-Gm-Message-State: AB4q+uFicAJNYbtmJTgk04WPb4yacrxnRUYt46JD9LBxAzc49sVd63Hx
	4PnJqGEaYO/gUmQ5HssLX72/CT9IMz15VNu4zZYzEz1Iuh4d9CmLRrKtL4GTQVYPjQ==
X-Gm-Gg: AZFdTZciX0H7QjglujlzBYzjobxnfFYYWCkHGZs/R13dsLF9aMkuH1slsTBBlvzmudj
	TzjrNVyCBiLpqFNw17dpgCp75cpEo13xK2A+39P6GUbyk70ctT5Pv2Yd1f4fc+OzLWGcVJjyIPO
	5ToTg74xoKANJnEWGno243OgVeNdlY2Dnh30KU8U4Za9Gr/bMCijrmuVnY13O/lvvnSXGH1q2F0
	4oXWVz6HBVNV6ZFPSpk1PhLj4xcKlRK6KmopFM9kuJtbDaIqSm9rlTqEEX9D5w6YtYKktKiF6UH
	nT45FchsEpVTmkjSu/hmj3l1DgEEJX7wkV9Ujdjb79iavK+Fg9e+7wNdcbAGnLQn9Y4/2B6uQk1
	VTpLqnH5DAvmdS6cJFQifpGmEFSzWpRI+RZUokh+0mmNQG1vaUwM6C3YdMjOPFSuApKtefBAIFX
	bnfENDhgdwrbWtKaAiLS4bZ4XQ8gfnOzSJqkWFNE5lThjy2dMF4EijbIqdeCjppshgwe8BWsJVh
	6nFNOURhJpxWyP67qNC2WnSItdpoaM4jzgS6OWGPonWFqNp/b3QeZPUuVDJnomheSCOsg2xzXUA
	oVGeW5ipzqW0Pble3hQctSSPlo0A3bzO0ffcml0Oh45zrlYmZM+N4j7pR7waetsS/7sGIN748gy
	hDw5Oj4J342S1qYZzaSeXpet9Z1Lduah+xUTq5ib5MjX5erCu+6/CDxEf8sviOaKB+9+3vFya+W
	zY8hPk/GmoLyPCVDSlkwXa4ngWamVbInedjqzREcWHNX+ZInKlQ/en8heFRrbsxDPKUqOxdeGzS
	gYSYh+KFVSIC5Cg69xAeHLOKcIJQG40GykQJkne2ulbOgYLR4jNx95Lqil1tkDIXYk2K2NKBV6L
	dVllUtRzMRPEyzra0OxKYKMBea3J2iV+WuSxf24Bj1l8rujirsIn+Co=
X-Received: by 2002:a17:907:3fa4:b0:c55:a19e:e2b9 with SMTP id a640c23a62f3a-c599c69a67amr26387966b.24.1797660005793;
        Fri, 18 Dec 2026 22:00:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 04/15] wifi: ath11k: cancel the restart work on PCI removal and shutdown
Date: Sat, 19 Dec 2026 06:59:45 +0100
Message-ID: <20261219055956.3803827-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_220007_480729_77240FAA 
X-CRM114-Status: UNSURE (   8.86  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: ath12k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath12k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath12k/>
List-Post: <mailto:ath12k@lists.infradead.org>
List-Help: <mailto:ath12k-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/ath12k>,
 <mailto:ath12k-request@lists.infradead.org?subject=subscribe>
Sender: "ath12k" <ath12k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_qmi_driver_event_work() queues restart_work when the firmware
reports FW_INIT_DONE after a crash. ath11k_ahb_remove_prepare() cancels
it, but ath11k_pci_remove() cancels only reset_work and dump_work, and
the QMI event work runs until ath11k_qmi_deinit_service(), after
ath11k_core_deinit(). A restart work queued before or during the removal
then runs ath11k_core_reconfigure_on_crash() and the mac80211 restart
against radios ath11k_core_deinit() has destroyed, or is drained by
destroy_workqueue() in ath11k_core_free(). ath11k_pci_shutdown() cancels
the same two works only, so a restart work there brings the device back
up while or after ath11k_pci_power_down() powers it down.

Cancel the QMI event work, which does nothing once
ATH11K_FLAG_UNREGISTERING is set, and then the restart work, in both,
before ath11k_core_deinit() and ath11k_pci_power_down().

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath11k/pci.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/pci.c b/drivers/net/wireless/ath/ath11k/pci.c
index 2668472fda192..bcbbac096003d 100644
--- a/drivers/net/wireless/ath/ath11k/pci.c
+++ b/drivers/net/wireless/ath/ath11k/pci.c
@@ -1200,6 +1200,12 @@ static void ath11k_pci_remove(struct pci_dev *pdev)
 
 	cancel_work_sync(&ab->reset_work);
 	cancel_work_sync(&ab->dump_work);
+	/*
+	 * The QMI event work queues the restart work, and does nothing once
+	 * ATH11K_FLAG_UNREGISTERING is set.
+	 */
+	cancel_work_sync(&ab->qmi.event_work);
+	cancel_work_sync(&ab->restart_work);
 	ath11k_core_deinit(ab);
 
 qmi_fail:
@@ -1228,6 +1234,8 @@ static void ath11k_pci_shutdown(struct pci_dev *pdev)
 
 	cancel_work_sync(&ab->reset_work);
 	cancel_work_sync(&ab->dump_work);
+	cancel_work_sync(&ab->qmi.event_work);
+	cancel_work_sync(&ab->restart_work);
 
 	ath11k_pci_power_down(ab, false);
 }
-- 
2.53.0


