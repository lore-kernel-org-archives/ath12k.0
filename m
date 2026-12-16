Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B94606A31D
	for <ath12k@archiver.kernel.org>; Wed, 16 Dec 2026 05:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XKlpcuLW;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fMWOaVGG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e3S8/J8f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ckN+srTFj3vXOwbqKBLR2jPwOTvhqD05PHHptU339bc=; b=XKlpcuLWFaYfSpaDbFNdcjsJni
	FnnRzcRfh/f1V6HUzBJjI+vxW24g/SD7uxfyD2KYsi9P2EGXo5JYMgEYfeKhlbDRO6zmJsnoR1YQg
	52iANIBf0H8Qv5JugM6MJcZMJAI39H2CknXQeYhUUkBLGbyYn7PyQfVazplFPlA6w9/lLMGIkejgJ
	+wU+ioLsiRBfkcSECbSfyfV9kbDXvGwhYxsdFBka9v+eeu5zm3m/98cl1A9/t7ZmB7YlEy+dcwWCR
	I4wwFWrWm5xgBGb5E8CbsDEdkrFF8IJaOQ0FuKtA95qy0vlgD7h70TFVksc4ORYad2c0fNOReIr+G
	TLWKaKXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhz2-0000000CfBw-0oOG;
	Wed, 16 Dec 2026 05:55:24 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhyz-0000000CfBa-15ZB
	for ath12k@lists.infradead.org;
	Wed, 16 Dec 2026 05:55:22 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bMrt088535
	for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 05:55:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ckN+srTFj3vXOwbqKBLR2jPwOTvhqD05PHH
	ptU339bc=; b=fMWOaVGGs2ZYjxUsYtPcKlzF/1ltpPwgtd8XpQJYMKnsHEwoqv8
	79mh8/Vcit43D0oW93LAgsHnwgwv6Tg/Y87rOIP3+R88LBRLHYDs/30wS8KNaIc0
	bI0ihE+FUwlGvBOUtuhEZ1wm4Bk8SjmqXn2bLGNThhjfKgm1Bwa7ihrQqVCiextA
	4woPWJEXd2dVuaV1C643p/HkNIiWP8OgzCxEd8h0/cuYslwNI/v6e5DUgwGopm2A
	0LpNoUq8hoKsNWqFQpOhAdxjifBgciKm4XcI51f2273uCzXZcEpAvaVEizgwNXj9
	KwQWZqlzJ03tHGLiX7wAHOaKXQPB3tk0X2A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvj1uc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 05:55:19 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0a5868265so17226255ad.1
        for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 21:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797400519; x=1798005319; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ckN+srTFj3vXOwbqKBLR2jPwOTvhqD05PHHptU339bc=;
        b=e3S8/J8fRVLPpg9NwDJhRgH9RkspwEXhDJLxOmOpNS0Q1iY9WZrvbzM56nxmktW7M2
         lW1crv1iTj+S29hj62XrtDWIYgyBKcjjOPAJljfLG/LynkUCmLPSXAgXGiD/cADelA9J
         Qvkxjf0HDYRAQl2b8b3rZOTC8zug09h3LdAU7UTszXI1LuG/tw3//FFzQT/gIL0jbtqB
         9e5P/YcJiDnv8XEg3G2Br4Z/btrcUoRmZgFgNEt2uLuvCEv7DOCanhms8nIHj4Opv7Mj
         xFqt9hqMcjeZenNsiCnX+6r3snskQyOK7Kg29n+xM2rINWaJYAUZ0bRtqaPCcTZHxnRj
         knyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400519; x=1798005319;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ckN+srTFj3vXOwbqKBLR2jPwOTvhqD05PHHptU339bc=;
        b=IFJlaYCDNexagyTNR9Q1gPwslvgwGbTcZj6AeF53dwzZwBULWrYFAo51q8oJmqW4Rb
         qPV0co4x9/XgOZXvfKCHIzCpEeRhNXyKdNkezeYMPZoSBNYO9SUuYaD0QKpMRV15aWIR
         f0aJiXjGnftAcIDNYfUuLnoCLwYMW+LNWdxO9LnPkiCzuYZC87ujemngEIsgQzUaKNUV
         GacrkHi+nPdyzr71qRJoNULmC1EuFC1rcC9/oiP5lsIpnXWYAZiTFedo1yh2pvZHHxLy
         bL9kwb6GF9Q5TmyzdEsM2ZZTP4jdyPJr0Xm4ISANMYewi+KqUINgLuK2Yq/BKAYxwTf/
         KtYw==
X-Gm-Message-State: AB4q+uFbSqDG96pL2YIUGLlFa9ZpxBtCIOCcoGFCgwnO+7eY+9Ok13Q8
	StFy0MG1HInWDVPiL+XLu1xEoQAqJKHHpxMjteY0e+rzmPAJawDG2QDCasm+8qfLIN5MZ0hk91c
	HD4Z33GkoyAqqWz+wJPITfU9J1UxX2nwQjTbuxaTSXdejoJwCaOJi6VBJgbBKFY+HTJytMtyZ
X-Gm-Gg: AZFdTZeQyqinyU3eA1ntVM/zdj07tSNCiByNJi7Faljiw56/3EVyI+i1dCdWZ7SRwC/
	G+W0x4tVqyAjnhrmQf4cWFe74KNwBJoz8sphUPIf4RThSqBV7enVk3BYYMuiSXzHMk8UB325QVe
	9DxJjA33zjIpZ5Zl6rLsEZK19VjiCXb9rp/jMcSpUFo7xdmlJE1d6WHtJXfMZ1FAeqfogV20FaF
	aTf1GJtZhv78jW13+ocH89mrWNZQQMH+k9MkomL9L3CCN01Pe6uX80aryb8Dtz4Vgn05z+4rzcK
	Ak6jcdPooCQ2e9YPG/a9UKr5imkOZC84ZV1v1WFvvV6FCyWJe0P9Z2C5i8PD2QQSr4ePXX+vwcB
	+WORogsUADi47pn8thzJgAYs81XMofW4LzLU8eGPK8X2RoEnZvrOCe7BgCqYEtHOqk4UbE7uG4N
	IHzBmXOS0CjdT4ZzFcOsTIFJQU95j+OEpmhZ8F/EVgHAT6TI2S46sUpv36hrBEO+zzHcedE8DZO
	tBurUXvqml73ayLHXVwUA==
X-Received: by 2002:a17:903:2289:b0:2e9:821a:5527 with SMTP id d9443c01a7336-2f51f26ab43mr13696255ad.12.1797400518686;
        Tue, 15 Dec 2026 21:55:18 -0800 (PST)
X-Received: by 2002:a17:903:2289:b0:2e9:821a:5527 with SMTP id d9443c01a7336-2f51f26ab43mr13696065ad.12.1797400518155;
        Tue, 15 Dec 2026 21:55:18 -0800 (PST)
Received: from blr-siroccolnx01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm35043375ad.49.2026.12.15.21.55.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:55:17 -0800 (PST)
From: Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
        Ondrej Machulda <ondrej.machulda@gmail.com>
Subject: [PATCH ath-next] wifi: ath12k: fix NULL pointer dereference in thermal cleanup
Date: Wed, 16 Dec 2026 11:24:32 +0530
Message-Id: <20261216055432.1613538-1-maharaja.kennadyrajan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMyBTYWx0ZWRfXw0heXCcySjMf
 MUndywEvBvGxeXQhTs+Fl8bOrZmkaX0ObsZX1D51gadwKulpAYL1IMf8/dW0MHt+95Ua4EHQd6y
 D9Eht1JgymLxMUj8xjgcxk+ix0Oh9Qw=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b2227c7 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=H89nKPEaU5uE_j5nmu0A:9
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: FX9gVmHvBdmfNH7X_tVBkTHPOmHdGfES
X-Proofpoint-GUID: FX9gVmHvBdmfNH7X_tVBkTHPOmHdGfES
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMyBTYWx0ZWRfX9yTBt9QSVVUh
 A0uiKkWyN8rNVEOuU5rHaXpO+GX+/c4U4IVDW5xbbe+fw6VUpoijWM9ytiwTpD7gge8JtQExOmW
 WQ1cyW3Ew6cqkP9ROigyCrv68vXxSKDUnq+hEQvw1Tqm+EkN1zlkHexvwjMOnFwGViWUhkeIOqw
 eQbxSN0xaulaS8BR1JdO9Ruug85ljaovu8dlIOAGVvURlTMIR7KIm2jyY3wlrQbKxbVomga0NZo
 J1ezNAZ4DcKva8mzDNXK6UQjPgHO0+ulyQ9AJYlzONi/60OPhZHBuYxxl/eAkkS2T3k6zLRNPpv
 gnr2DENCb/fLcTgV9uwcXbAMrijQJYKdkHZLnp2ZRkfVmFlMAHkBVcuLEKJExNXp12y9DrS2g8l
 Kn0ivCGfN2invSWwGlDefAyZLDP1GlHRWOr/opOMFoioKWXuXR77hbWGU2AST3hBfO6q65uOVL8
 xduHpTcRaArC4wHKCBw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1011 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160023
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_215521_432924_A128E9AE 
X-CRM114-Status: GOOD (  14.09  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath12k_thermal_cleanup_radio() calls hwmon_device_unregister() on
ar->thermal.hwmon_dev unconditionally before resetting it to NULL.
hwmon_device_unregister() dereferences the device pointer immediately
via dev_name(), so if cleanup runs on a radio whose hwmon device was
never registered, or runs a second time after a prior cleanup already
set hwmon_dev to NULL, it crashes with a NULL pointer dereference.

This happens in practice: ath12k_core_reconfigure_on_crash() calls
ath12k_thermal_unregister() unconditionally during crash/failed-resume
recovery. If the rest of recovery then fails, thermal is never
re-registered for that radio, and a later module remove runs thermal
cleanup again via ath12k_core_pdev_destroy(), hitting the same
hwmon_dev a second time.

Guard the call with a NULL check, matching the existing safety of the
adjacent thermal_cooling_device_unregister() call.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Fixes: cd93e8c23ebb ("wifi: ath12k: refactor per-radio thermal hwmon setup and cleanup")
Reported-by: Ondrej Machulda <ondrej.machulda@gmail.com>
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222385
Signed-off-by: Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/thermal.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/thermal.c b/drivers/net/wireless/ath/ath12k/thermal.c
index 97fc49c40ac1..49c9a0854135 100644
--- a/drivers/net/wireless/ath/ath12k/thermal.c
+++ b/drivers/net/wireless/ath/ath12k/thermal.c
@@ -260,8 +260,10 @@ static void ath12k_thermal_cleanup_radio(struct ath12k_base *ab, int i)
 	if (!ar)
 		return;
 
-	hwmon_device_unregister(ar->thermal.hwmon_dev);
-	ar->thermal.hwmon_dev = NULL;
+	if (ar->thermal.hwmon_dev) {
+		hwmon_device_unregister(ar->thermal.hwmon_dev);
+		ar->thermal.hwmon_dev = NULL;
+	}
 
 	scnprintf(pdev_name, sizeof(pdev_name), "cooling_device%u",
 		  ar->hw_link_id);

base-commit: 177bc62afe97ffe44d9cc844859759ad14a98110
-- 
2.34.1


