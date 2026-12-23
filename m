Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46AB9606A69F
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GRNfMLs1;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=I6/tSUJR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MNWWWwy4sl9EHYsC+W/kJ9B1HFX+IP0mmJ8TTaXmPbM=; b=GRNfMLs1GYtoXl
	n/F/a6Xg8oPdofRPEMJ+MIk+WV2B6ht3swdcpueyj2NxT/MXMA85glFIozwrSbUH4aOFz2REbpzeO
	NhWKTs3nkepebrvlWskgjsz4Gx2XqM3PUDyVA2rEFUJdAGbCHKrWzd5OwpLsCUvV/znXfvL7XJ9/O
	WhV0/y9mS29+QjV7LyGFrF254WJ+mn8HMH9s6iVBJXj3def+3xzXrWGnrjiSJMMjwgZbthTsXYUMJ
	aUoKntOAgWY1YoFjJZu+lfy1bFZfh58TVyuL8YDuoX+5SCBVdAthM+eAPpuKMtbGvoghmJFoyyksu
	Ynn3+ayvDX8nDr0U83sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLY-0000000D8qI-34Sy;
	Wed, 23 Dec 2026 12:21:32 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLP-0000000D8ZD-4AaH
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:29 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c526cd606f0so255685866b.3
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028482; x=1798633282; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MNWWWwy4sl9EHYsC+W/kJ9B1HFX+IP0mmJ8TTaXmPbM=;
        b=I6/tSUJRphg0M2cq+2Z9dI7ObY6p8LVP7c8S4FrmlaebhSH3/DqfOsW3z7/EeJyNyO
         gSgksPKG+ioqgTXPp9BuAAUQt2huhGLYnoP/cAczFqhi7m9qBlv18aGB3ZudBQiAlisb
         Vdsv42IsRQ8yuAW8DnHiUMyI/Z+MSq3QP6AHkAttmv7Ean1aPC5wK7shHlf+8yJengIU
         M3Y9ql0bL6JTv9T3g76OnDsEfq+klIfYYDEANPbbVogZaIXJfz5ZWSbYnYBwFklVCvx2
         3bV01EatCAfO5q0Kku3IvH2u0QPyVM4pQdkcn1BVm0MFkr/iXpY4wob5s8LtWAx2o+JX
         7uoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028482; x=1798633282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MNWWWwy4sl9EHYsC+W/kJ9B1HFX+IP0mmJ8TTaXmPbM=;
        b=ZR164U9iJkq2QPKDYwCAs4eLqP493Nt0hnxsvP5n9T5TffYJkKA6aKO1esCuwKq4bi
         6iXGh5OT7kLCvgiHeDWDgukEtFcQ1gi6SdIV9p5svg3P/ZjfNSmpbMwwojyqzG9O0d96
         q7StM77qulOxqZICTtacTxgIoUvsS4Hkcld3trYAfWhflFS3QffWPnhv6HsyrP1auHGU
         91hgbVZrPajF5aGITshji6YlKEXJPqnxVgJ1ztd31k/HttALUv8/BFJZNuL3tfQWmQ4V
         fB3gUZ9yWsianX3AJsq7Lt7+9T+JU7pFtKTPOYSJdwRZUZMAlJhxTV3HafgfMN1KvoLy
         SF5A==
X-Forwarded-Encrypted: i=1; AL+hErELI8s09CAdm7nggvn3/wj6x5yHhEDtdX0tUMw5iwj5xidOmt0aAgs1JiTcBaNq+Cco1DVWj6A=@lists.infradead.org
X-Gm-Message-State: AB4q+uFXbiGzc+b3YWRMb1zIkvn5KAIm+BM4OI2s2+p93pn0zKTOLtPC
	tiDUx+0RccutkWX4eJs7ZtHSPbJ/bVpLTsjaXojOjarhs3K2QkeToOAh3DCMkOwQlA==
X-Gm-Gg: AZFdTZen9NIAyAK7O1wkS9kXZWi98u0vKlBtpZyY8OWCbDR6bfzn5sf0HHqaczhANGl
	j1VJhfQ+nB1gdkZh5VYLW11IP24x9Br6IHCYXt1ChT8cm44V3/Fz5a3El5qIOeIXFTmgSkCw4gB
	cpCudmrLVln6oTEe0F11jAdOmF0bzUwlVbyRzK3yMOzrBbOKJBFCs35TPLgRXvAwny04Z41eTu/
	MvfFqowpeCmgX7zvkozk6U5qxDyp6HxEJXwfQ9+z6NHP6VBg8OIth1OUwSEnhVBt+7BaiENIGx/
	fZLi4Rn0+gZJg9EOii7UH1PqRs1m8xbDc6a+rut139X/yoPLTDztHM0sAdPBmkgbP5CzlZu9LTu
	rgW2h8t1UEiLD2sKvUa6a+/Hq+qkt8e/Y4T75FXNlIWaQZ7lfWgiSh2GsYkHJKHaeeCHMFRdBw4
	DcbLDi7LE4RDQoJrFmJTzx6JX1Derq8zeHBXcO7mAfA+WY2q6YHNJgmH8oyuGimA6adieuK7D9c
	GgF2E6FPGjkjfvMyUJl0sI6lWgOilLBl6gO9uU5086EUgWORZtyHX/bmTC5vO9vAF8JIzTIp53d
	mVAadaVYum5sEvq5Jrh6AAlUp2Jqm/vAduJmxv6p6fAr+nupLKFG8fRgZUpA55cRq5VDAfwL/5o
	VVrZtvvwTWHzlsdDuRY6WZUfCZH42wY5hoHTAjhY94+bumd8T33oFVxwk/VFOfQmkmW+plpY2ge
	5bNWrV1a7GxLD5WBvuFFhhH2zIFBcvUVQb0WhOjj9CTI8Byd2E7eS7MxO82GMrBNMe8yNBINyGm
	fb+4TQ8nyru9I51ZQYCbEF/Jfx87aaWDtFPuO1Gbv2fAHV9e/e/BdngfJmE/m/PIUyqkEMIgSFK
	nc/YaUzOpd3fkk2j42Pb+95Hm1oEvTRLRafpdXn5m7cANdLX3Fk3A+A=
X-Received: by 2002:a17:907:608d:b0:c2e:317e:d711 with SMTP id a640c23a62f3a-c59ea80edadmr329916766b.27.1798028481996;
        Wed, 23 Dec 2026 04:21:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:21 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 4/7] wifi: ath12k: register the cooling devices without hwmon
Date: Wed, 23 Dec 2026 13:21:12 +0100
Message-ID: <9eb6225b9d454362d9b267fb2313f02ebf50e568.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042124_061602_D0BADF85 
X-CRM114-Status: GOOD (  12.21  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath12k_thermal_register() returns before it does anything when the hwmon
core is not reachable, for example with a built-in ath12k and hwmon as a
module. The function also registers the cooling devices, which do not need
hwmon. Without them the thermal framework cannot throttle the radios.

Skip only the hwmon sensors.

Fixes: e12d2d3983ac ("wifi: ath12k: add thermal cooling device support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/thermal.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/thermal.c b/drivers/net/wireless/ath/ath12k/thermal.c
index 97fc49c40ac15..55799afbc0769 100644
--- a/drivers/net/wireless/ath/ath12k/thermal.c
+++ b/drivers/net/wireless/ath/ath12k/thermal.c
@@ -229,6 +229,9 @@ static int ath12k_thermal_setup_radio(struct ath12k_base *ab, int i)
 		goto unregister_cdev;
 	}
 
+	if (!IS_REACHABLE(CONFIG_HWMON))
+		return 0;
+
 	ar->thermal.hwmon_dev =
 		hwmon_device_register_with_groups(&ar->ah->hw->wiphy->dev,
 						  "ath12k_hwmon", ar,
@@ -260,8 +263,10 @@ static void ath12k_thermal_cleanup_radio(struct ath12k_base *ab, int i)
 	if (!ar)
 		return;
 
-	hwmon_device_unregister(ar->thermal.hwmon_dev);
-	ar->thermal.hwmon_dev = NULL;
+	if (IS_REACHABLE(CONFIG_HWMON)) {
+		hwmon_device_unregister(ar->thermal.hwmon_dev);
+		ar->thermal.hwmon_dev = NULL;
+	}
 
 	scnprintf(pdev_name, sizeof(pdev_name), "cooling_device%u",
 		  ar->hw_link_id);
@@ -275,9 +280,6 @@ int ath12k_thermal_register(struct ath12k_base *ab)
 {
 	int i, ret;
 
-	if (!IS_REACHABLE(CONFIG_HWMON))
-		return 0;
-
 	for (i = 0; i < ab->num_radios; i++) {
 		ret = ath12k_thermal_setup_radio(ab, i);
 		if (ret)
@@ -296,9 +298,6 @@ void ath12k_thermal_unregister(struct ath12k_base *ab)
 {
 	int i;
 
-	if (!IS_REACHABLE(CONFIG_HWMON))
-		return;
-
 	for (i = 0; i < ab->num_radios; i++)
 		ath12k_thermal_cleanup_radio(ab, i);
 }
-- 
2.53.0


