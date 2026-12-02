Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38DE3606A680
	for <ath12k@archiver.kernel.org>; Wed,  2 Dec 2026 07:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mgTPrZeY;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F27ZnWbA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iwH1k7zZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SW4RgGCEXo2vT+QxN+Vdwul+/MTxpWgRHzI4kqJAD1A=; b=mgTPrZeYaRgFCK
	pe8MuSOM5payL2s1chvNRyhk8qk0pignBTgCgNlHMH+hae2tDi3HuDq1wbWQPOlIcfGJ+8OFJgcbd
	bj6xWI0ZkcwJEGDOeoXbv3ICc5P7ImXUyoSTGnDFZw08L4aNP1SJP4udA2MDIE+WQnPF0li8J3Pwt
	4YPUez0i8V1vz0GWYmIZ63Zrnv+TIe6IWBBhAWa3w1icfaurYPH2joSacXFCDwYUpeY82JSxzJ+bj
	cenVFopdey38/+4ILQNSUvqwUNCZAiW6FCDwJvCdgz7hHdyw1wr0u3vsguHMvQZX4zAlmrHOlXrTd
	Qoc6Ddesa7rxmOuPw5eA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfFB-0000000AaxZ-42TO;
	Wed, 02 Dec 2026 07:59:13 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfF9-0000000AavW-2Cbw
	for ath12k@lists.infradead.org;
	Wed, 02 Dec 2026 07:59:12 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pJaP672453
	for <ath12k@lists.infradead.org>; Wed, 2 Dec 2026 07:59:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=SW4RgGCEXo2
	vT+QxN+Vdwul+/MTxpWgRHzI4kqJAD1A=; b=F27ZnWbAObIbcA1X9snpgfFuaYO
	eRG42TClPzmLDs2UodZKI5435d//c+gpG6iVaK/QQNH0bf9BMbLXHfnT6WCcuIB4
	v+j5zZkRbFU7PHcEFp3knw5Gdd8gmwsc6xGYQEYrHMufPUzkkOJHunPB3oUG4Nd7
	5o001rz1V42Pr4/+7rfmdBu45rdHm7Cg9JxFdRsSwMaWay/DmZY0vvZmgtPKKRd1
	LdfPR1JAV4whxi9GeuyXLZzhFi8mKzBIamHvmZ04NHXl1j5+9yH+0LgSk6VIVCl3
	blS7L6+DTkeNnw1dwDT10E1ZOIqbpzSdum1gTJsAiRizah0ZBSmZzjMPR8w==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm2ej2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 07:59:10 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5a5c05993so1519263a91.3
        for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 23:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796198349; x=1796803149; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SW4RgGCEXo2vT+QxN+Vdwul+/MTxpWgRHzI4kqJAD1A=;
        b=iwH1k7zZhVa6l9CS3cAgpBWaUuLtCR+yWphvwNkk4GtUAfFNHHCxe8b2RuWDAI/UEs
         sZ3d51TGK35wVl6bsxGt/FDo+NiJ5E/pffs/PO1diRbpkxzZlbsoRWhtVUuCP/YaUw5l
         qdRstNwsTK3GQnjZ9WcLKXWo7e7leL2NwT620xRRb+cqSUrsWJQTf7E6O1Qj8y3hnbGt
         zh9fdkOnZVVOLSmLZInIhMi8SKjuyXcqpgniSIv5QgS9vhLoO9HjpFze5qy7KNaGWBzL
         y99BZRR7qy+BX3+Fj2TO2Snzbe22C807vvPAaLYccdjupSldDWPpjB5szTP+YqLlUo3t
         2vDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198349; x=1796803149;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SW4RgGCEXo2vT+QxN+Vdwul+/MTxpWgRHzI4kqJAD1A=;
        b=LV6MOvRg1V4psm/zZbxz3wyAZ8M3UAsIj7lb7lT57oUcbUoXDzKeU6OI0dJ+wENADw
         HGW/h2ArtyHx9Vh9fUYqBR0q23qsamdxBDc2OnI8FUOaPhDtvhRajYgqQqWeGvfmhmWz
         WQTovMLiUvJZYDlkeqqZkc3fIUNUb1lM4mhWW0lGbyqtrQFukt6sU2vfXZvxqyzp5ugf
         Bek1crgFivQY9CVf+F19sbl6OJmB58fE93xaK64pyjGD4+qEgdzqfyXBmi2DYf38eZst
         71b+AX8S4m+Us7rtX7SguFXmVDWBRGkMT49I/n2+ZIbPGJvbN1aaN+KRMMLSTaIia4Qw
         9t5g==
X-Gm-Message-State: APuU4Z+lKu01lW//j6cQFjU7UMXaGS/PXEQsPdlfwNYdfI5jL84YuNU3
	7L/WGJF2X5SlB/c97Gpf5BXCWZkSw9AEWcF6R6SBMu2jHXTN466AZCXXrR9PgpefTTWn0HJVvC+
	wtc+6yTg89eQm+kN/j0p3z93khp8RR4hRhDpaC495pk+U5h0uhTXJXpuADtU5wankoOJIRTCf
X-Gm-Gg: AZFdTZfHbUMqxru84a2Cao1578DIlV+wLFS6+R7j4JSOsNMswm+6aM7mEK9EPGUXeem
	YOmuS6wfezxi62Od/EvgqB7yBwazm8L73+hksoxTJzAMZ8LpJBz/xbbTajrWKIgjyL73UuCNceE
	/4/CvmuMPCGGVu53uVGsD6H2jtggvm3Zad7q9x4CJO1cA5r1jLG3kPIkkv7EJK4BvdrsadhBwt5
	j4IcO5KGGjz6/WMtdL5ynqdcXjjpDvtFu5+z0qzGF0qP1ufCgQAaXvBYqKlnq0IzhxTt8fqU28j
	VWgqI0UypOz68aZqTQntT+fBaLhy6Y4jSjx/eh56PlQN+dpFVupP6MIpKt5DO1WNI4b7Dz3PF6w
	ZmjJT2i51NmeZbPE63JDAmsgsObUO7renq5tKecei6qQrsbf75D4TUfDR0ouEgD+8Y++xC0j9nH
	Pwc1WLiEsC23g3MEOqi+ecIZ76KhpwU4A=
X-Received: by 2002:a17:90b:17cd:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b41c8ffaaamr38043891a91.10.1796198349298;
        Tue, 01 Dec 2026 23:59:09 -0800 (PST)
X-Received: by 2002:a17:90b:17cd:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b41c8ffaaamr38043870a91.10.1796198348838;
        Tue, 01 Dec 2026 23:59:08 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde9bb05981sm15810382a12.26.2026.12.01.23.59.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:59:08 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v3 4/7] wifi: ath12k: skip links without channel context in ath12k_mac_get_vif_up()
Date: Wed,  2 Dec 2026 15:58:51 +0800
Message-Id: <20261202075854.709417-5-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
References: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfXwHoaX6fpaRwX
 bilZ2URC2+N9qa4BkPwuApx0o/OySRtRbvJ1/eL9DUpnp60iRlXkyfjObsz5WhJxkGooJpCI8B6
 ojeAH0eQmGQlFTCj2i+nuY9q5feF394=
X-Proofpoint-ORIG-GUID: HmhpK8EOwM6xaInbALtyerYHpPJ6Bq49
X-Proofpoint-GUID: HmhpK8EOwM6xaInbALtyerYHpPJ6Bq49
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX4z566rxyJP4z
 g7ljDD1Z+fvmsq0C1jB6UO3g9/cAXYQYYShr9fQsoL5qWllda3K8a/SDIv0KDNOxMCQDJEpdiQ5
 3XgBBg/z/eGrCisCkcuCMyO++XVQ24XGTCqHAmk912leuHWiXgkg8aR1tt2sAUygR3EvU4816Qu
 ofqcXpRgnhDAgNii2b1JgLMBcyHNq6zF3kmMUafn0pdtW+K0LEKMlprzfulE1o8O7zFXAfWtvy2
 up0ZGAfH447f5F2O2keIUTCx8t6slYGzKYoPwCy3WDrN+X6nYhOTr7Zg1jsgS9ytVgsV55h7W5m
 C/NcvVAq1q0JSyyjvNm2VnoZhd4/j+YdUeNnYbSqOBqE4rpOIcEMHebSiB1+xcGaNR7rRYXnKoe
 LlM/Pn2JiE48DrTOw766tce+rCc7AesHGKlCk9BHxc5F+PPYJIidd3+QmraVEVMhbk4so1IwoSX
 5RqtviGf+XjlB/nYmeQ==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fcfce cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=gfZQdUK8Rj-w2-3WJ4IA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020031
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_235911_684209_31D2368D 
X-CRM114-Status: GOOD (  15.01  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Active-link deactivation releases the channel context of a link while its
vdev stays up in firmware. ath12k_mac_get_vif_up() returns the first vdev
that is up, and that vdev is used to derive the target pdev. It could pick
such a deactivated link, and ath12k_mac_get_target_pdev_id_from_vif() would
then find no channel for it.

Skip links without a channel context in ath12k_mac_get_vif_up(). The
WARN_ON() in ath12k_mac_get_target_pdev_id_from_vif() is kept, since
callers reaching it are expected to have a channel context.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index d454031a231d..4478a7ac5253 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -953,12 +953,23 @@ void ath12k_mac_get_any_chanctx_conf_iter(struct ieee80211_hw *hw,
 static struct ath12k_link_vif *ath12k_mac_get_vif_up(struct ath12k *ar)
 {
 	struct ath12k_link_vif *arvif;
+	struct cfg80211_chan_def def;
 
 	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
 
 	list_for_each_entry(arvif, &ar->arvifs, list) {
-		if (arvif->is_up)
-			return arvif;
+		if (!arvif->is_up)
+			continue;
+
+		/*
+		 * A deactivated MLO link keeps its vdev up in firmware but has
+		 * released its channel context, so it cannot be used to pick
+		 * the target pdev.
+		 */
+		if (ath12k_mac_vif_link_chan(arvif->ahvif->vif, arvif->link_id, &def))
+			continue;
+
+		return arvif;
 	}
 
 	return NULL;
-- 
2.34.1


