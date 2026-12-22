Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C037606A33B
	for <ath12k@archiver.kernel.org>; Tue, 22 Dec 2026 21:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BE/gTHqc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwEcSm4O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YRw+yL7UHgYFxw8cIxGiA19+ZbLOvtQjMGNay76vWBk=; b=BE/gTHqc6bZDvrx9eeGCyNVOcI
	qD0e/pHIgJ5G7u0g2rnK3yjjpI2ND1uSoaaqfSg1UG55P3J7S3l8q9LVsxqWTb5NcNa8OtnSjQGYD
	tMvAkmqf6tPOAQ3DDC6vlGhT7qAJfsPTjm1aA8z+ecPDe6RXVUjCIQae01qnjNXwdUQyAM+LvQjah
	A9dlv2ekoVaicEPItcgaOMLkyTZL/rXqY4vl2xcpvts3mt4go9lqoRt1fxc4mqp9vPJ64bStvdbfe
	SlVTqDs/GkVtJcxvrnD3OG3e0f/v+LDD1szGSecFerkZeqvUlce/v1DkS3WNmjrkpO2LT/XLJJHh5
	HcbfpghA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7mB-0000000Be8C-251J;
	Tue, 22 Dec 2026 21:52:07 +0000
Received: from mail-oo1-xc35.google.com ([2607:f8b0:4864:20::c35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7m9-0000000Be7o-15nt
	for ath12k@lists.infradead.org;
	Tue, 22 Dec 2026 21:52:06 +0000
Received: by mail-oo1-xc35.google.com with SMTP id 006d021491bc7-7321702c4f9so748004eaf.1
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 13:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976324; x=1798581124; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YRw+yL7UHgYFxw8cIxGiA19+ZbLOvtQjMGNay76vWBk=;
        b=FwEcSm4OusZwIx90LPNuOTyyXP03bSdq/PRBo3mJdd3fIC2D/kxfn0W84Uk18WoXHH
         Q7qQcMKRiJXW37wMgvpeTxqsPR4JRvH6Tu1PJQpirNiJsfDzBmx4HcOw8EnqXexEeunb
         tBXFF9oOyox+/sNVT+XO0hvOBqAnW3n8jqzUbE7eH0JK9AMSry9CY/qnEPuTXgmOasbZ
         n5lBPPUGwsFj8ielF/kJc3ptxL09pXQNlKO8yc+9QG+iHQELFLo+lPzDhy7Aa0+hwY0d
         o0V8c3ywvMWzf4kBVbDCfKdXn93yr2qgbaJ3PthOkX3RM+2+3TwB8E+qvR0E3SqtvYd2
         QtlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976324; x=1798581124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YRw+yL7UHgYFxw8cIxGiA19+ZbLOvtQjMGNay76vWBk=;
        b=RSsIifXhexr5ZTuFuUQA/gmOoQ/MKnun70hrcMcudwpuF84bfBbBt6SD1CFEivWW5W
         SCxc7PYgaWu/TlBQIERjVhuaA2AacDzTFuSOxvj3KPzvzb47Hewmlshp7yw91GagMxAP
         kckqJ0E+l/TcVjJ/p3b43aLCZC5iB49QagJzr5TXeQL5U8geaCRtfHe9X4jKq7/4wbwz
         BcIHPy4NWgSy6bHqgWHWCKdXJURSlYUjUObCW4ai1J6/5PBv0Dpd4hqQ4QQn29czcl2z
         Mow92K2hn+s2UxOyzhm0T0NwdtaUMOLof27iVS2eQUSX5TTMmlag7ksy+VSLAJhQH2al
         QjPA==
X-Forwarded-Encrypted: i=1; AL+hErG2UMJLZlU9/Orf6y3sRJ6VZl7B5Q0eLr9960yztIB8UwRM5fYyYGOlTWO0LjW6Q2roW9Wm0j8=@lists.infradead.org
X-Gm-Message-State: AB4q+uGQOn/IO8Nq4ULSaT6fXyYHMMoxS77AkwQT6o98liOgaT6gw14f
	idoABsO79fTs9IHiUFR2LbZkukOUNkvQS8JV69Cqf5gSrHuB+/vdu7e6
X-Gm-Gg: AZFdTZe+gFrWGelJxuFbfn+br/mtH5nVpMmNOWeieEmmbM6a1mXmAumsJ4Q9wLQ3kNH
	uS7quIFUIOCozgbufmL99PL3muXg9ZR/lPYWBO2jXeiDoIlfMZIEhx788TNrmE8+3qxVWRfQrde
	T47WD8Knh5N6521P+wuzMM6fR72bT/k5E+LUvUTHGomUpEwobWAG2JnlQKQKy3xJa+w3vN6cGqF
	DQJ6j/NXkIBeLqdCTzbY+F98WeSQuKE2zTLmSD9YNMSxqy4atj2m6zPsbuuAcB+yX3NkTyucI0B
	ZPyeOtzFxSZ3fbgzdL6oeGckd+bCyfnfRnZ9brCus4Z/dDbQDr9cq3KXEvN19qP0PGRN+GoT1HJ
	hvhJC7QJBffrJQJCA+Z8P6oZI7hnOf1L8ZZ8sdG4vTg58oBjP2TFlxokRWVyC7tNfk312SecMK6
	u3b1g16U6aPAkZLWtcsxpccYeeXvKAbPkXUoM896gW5tNH9gsCULY2sy+l3gmNPwta5mdZQYVLO
	JgHMYr6tm4fgdOQNznPBZ1lLSSuIWHgkH7eSj/OzQBWHZpjATKb5NPsJVPTALLwFtesps2knaom
	5txf76WBjHaGpGPIigJfnPs+4kih/wM0Qhe9mxbVNMCkQqzwWKIH68oPb1wKRLaZJjEBWh7K7hK
	I5qJ1p04L2xaMiPIAdskFG307S8pob30lZ2K/fax6tFRcDooGButDY/9eh3EP
X-Received: by 2002:a05:6820:16ac:b0:71a:de33:9235 with SMTP id 006d021491bc7-73ac6865f21mr2240039eaf.42.1797976324163;
        Tue, 22 Dec 2026 13:52:04 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm8173085eaf.4.2026.12.22.13.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:52:03 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-current] wifi: ath12k: bring up the right vdevs after CSA in the MBSSID case
Date: Tue, 22 Dec 2026 21:52:00 +0000
Message-ID: <20261222215200.2692079-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_135205_306733_B511264A 
X-CRM114-Status: GOOD (  13.09  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the transmitting vdev of an MBSSID group gets its post-CSA beacon
template, ath12k_mac_bss_info_changed() walks ar->arvifs to bring up the
vdevs whose VDEV_UP was deferred during the channel switch. But the loop
passes arvif, the transmitting vdev, together with its link conf and aid
to ath12k_wmi_vdev_params_up() instead of the vdev it iterates over. So
the transmitting vdev gets VDEV_UP again for every waiting vdev, the
waiting vdevs themselves are skipped, and their is_csa_in_progress flag
is cleared anyway, so they never get VDEV_UP after the restart on the
new channel.

Pass arvif_itr with its own link conf and aid, and only bring up the
vdevs whose transmitting vdev is the one being handled, so that a
waiting vdev of another BSS on the same radio is not brought up with
this group's transmitting BSSID before its own template is installed.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Tested in QEMU with a test module that builds a radio with four AP vdevs
waiting for VDEV_UP after a channel switch (an MBSSID set of three and a
separate AP) and counts the WMI commands in place of the HTC send
function. Without this patch WMI_VDEV_UP is sent four times for the
transmitting vdev and never for the other three. With it each vdev gets
exactly one.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 6917e268c433 ("wifi: ath12k: Defer vdev bring-up until CSA finalize to avoid stale beacon")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant and checked by a separate AI review pass; I reviewed the
analysis and the change before sending. The test code is not part of
this patch; I can send it if that is useful.

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 7872e7cb3c06..0b95f4bc97b3 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4850,11 +4850,19 @@ static void ath12k_mac_bss_info_changed(struct ath12k *ar,
 			struct ath12k_link_vif *arvif_itr;
 
 			list_for_each_entry(arvif_itr, &ar->arvifs, list) {
+				struct ieee80211_bss_conf *itr_conf;
+
 				if (!arvif_itr->is_csa_in_progress)
 					continue;
 
-				ath12k_wmi_vdev_params_up(ar, arvif, tx_arvif,
-							  info, ahvif->aid);
+				itr_conf = ath12k_mac_get_link_bss_conf(arvif_itr);
+				if (!itr_conf ||
+				    ath12k_mac_get_tx_arvif(arvif_itr, itr_conf) != tx_arvif)
+					continue;
+
+				ath12k_wmi_vdev_params_up(ar, arvif_itr, tx_arvif,
+							  itr_conf,
+							  arvif_itr->ahvif->aid);
 				arvif_itr->is_csa_in_progress = false;
 			}
 		}

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0


