Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D587C606A337
	for <ath12k@archiver.kernel.org>; Fri,  4 Dec 2026 16:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yz66XiIv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=MUnt6wi4;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h68+lLsL;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ewfDNwTH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zG9lwdpze/Dd/qeSlv+BfGK5RlCWRNirHRIa/ppPCSw=; b=Yz66XiIvRE2HEy
	QzPcxBHE1umq6e5a5a2HOISKec4bb+sO0Tr05Soc0IIMejRoXyKFdSn5x7qtPPqSm2ueaJY24uS9t
	IUEoZox/NX7c35rlslHYshKxl7QNU8JAyRfwid8ggbwvn94o1zyix4fv4/4MDZUkfH4nzWjFqZkBa
	49M7r90TCPUjNpcb9+pXlfpNL6OLokfiQkce9QY8BRB0hYauPaq9kPRWpW6lB+ee3OQigW3i2tiam
	JVzGgGTObPqvH9ytWfWnqOeYdXAGoj6FdhHAwuX4opNIdhanl5m6bid/ZJjAq1mi/WlKkpKu6jUVX
	RuqCoWw8jghzOVVNf7UQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVkr-00000000rXL-2weH;
	Fri, 04 Dec 2026 16:03:25 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVkU-00000000rSh-0tu1
	for ath12k@bombadil.infradead.org;
	Fri, 04 Dec 2026 16:03:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=zG9lwdpze/Dd/qeSlv+BfGK5RlCWRNirHRIa/ppPCSw=; b=MUnt6wi4ntvbbiyhGex8KI6+Ht
	7GH7oXNYhhyB2XSbPXr8Li30yzLUu+GSr9pa6wK5rhfOHiyu2rIMDF3q65wTt6e/NL4+jqij4/yGy
	91V1yHjFr0Do+yxu67RzmlmeQ0jqKp0ike9eJrT/aRY6/Op2rmt8CpFHZmmkJIJP2XYY8y0betdOF
	8ifvx93b/x+GDoBiuosd/4jtB8B6KGHJGzn21YXLNhkvW3Edd160YWUfx5DxHrRj1Od6Wd1PStaAd
	yV3up0ESAwNAhlmoQ1fBnS4zlyY4noOYiPg/leFdBgOx7Jiz5FQe+ra28ZqPxYqeGP9LFwY/mqLi6
	HF2C0OJw==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVkR-0000000EYg1-2Kdn
	for ath12k@lists.infradead.org;
	Fri, 04 Dec 2026 16:03:01 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQoXd3960555
	for <ath12k@lists.infradead.org>; Fri, 4 Dec 2026 16:02:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zG9lwdpze/Dd/qeSlv+BfGK5RlCWRNirHRIa/ppPCSw=; b=h68+lLsLerZR54+C
	D6YA6AfCF5z3hlYRJXKyXYkEKfM+EITQVzwQotktf/ej6tdfTJeaZtE6uy6+uMK7
	TQ/GApRc6X4YnKqUzGBUcvZw5gBwrj1ZhyvJfsUvEqlbLGsI19XGJecM14BDSa/f
	SctJnr6AwN5bpxEF61yh00qb9HQ4aLH2PQpQRG8HJVjXpci44/wgbQuUJBriqGqQ
	K0sUPSpRI9ytp8tY5kfKIp8GqVCkEe1foxd6cztscGYY1Qk2p13rhX7+bEgFGQT3
	w3rFOj2bCuKwKOMMW47KHJVXO01MWVFtZnRSn8ZUMMPKS6sZO7owBFj2O8tAgqTC
	ENHvIA==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s20xf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 04 Dec 2026 16:02:57 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67a781c1069so1798047d50.1
        for <ath12k@lists.infradead.org>; Fri, 04 Dec 2026 08:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796400177; x=1797004977; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zG9lwdpze/Dd/qeSlv+BfGK5RlCWRNirHRIa/ppPCSw=;
        b=ewfDNwTHld0MU4xezjTz1aGHbjtKTFffytFHMnnmQWD9DUkQ4IWesvilQgHN3MDisc
         WiVFPOYNlfNEVElXvAQ3ulbdOT49Zu/oRN2ZVtnV3SMOWd/796iNa5yQMkE1Cgi7HI07
         5W+cFXX2xesOB81bVKbxmae+3nGu4cRnNFwYTGO2HOdz6iofEOppQ7LRZ7LP2MYCgnHW
         Rrryc4pBZnKBvYzOLLYRbRZJKIkPkEXqmlTVWqCdL4FhMHiDA0/AP+lv8D4asxbud2pn
         jXNuAgnBglBxIKXldZjwDPFujNyI+Nem0vIMYycJtPPWhti1uNha+IjW6q+Bn/+kpV5D
         9Fog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400177; x=1797004977;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zG9lwdpze/Dd/qeSlv+BfGK5RlCWRNirHRIa/ppPCSw=;
        b=lAyifM7Gl7xmKOlfPe0h7SJDF8SpvlShmT/Di1gDQYwlJI1V5NJeWkFfoW427SK8FF
         7y8UcEL91xrki30WuePG+SH9TfOxyRbJTvPPFtP4sP1Rv4/sz/45fMR0gtdSz7EiMOaU
         PKoYfsby+xTLE6bH91crVfMfM3LdZNWxxVqtMvPMyI31cgCMZgP4uTlUeFT3g8oCWPKt
         yCnrq/890Ay8a0iMFQc1woMj2BCWJO4rjX5G/QhBkjJhkL/oy3hNyGzezDlZ0yMOs3h3
         Q9/Rgb7s36bpMtBVUCL3xE0AieD060YDZKqrYbp424O7yIlNBJed2F8ewPw8tyfMM0po
         x7rQ==
X-Forwarded-Encrypted: i=1; AL+hErE30cTHj5ypzHNx4uj0ngCUjfRxCcjSOlL/D8bM5TKVLeAF8yyEBDPbYyJyeXol60dpvpLoWss=@lists.infradead.org
X-Gm-Message-State: AB4q+uF+mCI4M71RU9IlWfk1cUDjzMkrf8r35dc5PGXgRGVu2CPex3Os
	xWn5SM0fpsL9Ai3tz6HPLYpqAKKlbiof6lDB2OvZCtrN4yRS76BXfLLDP6UdzSziNJKc0wzn6xZ
	qWPcFJintbppAQRYOPSuS8Zf+/lygdLg56a0fPYuI6BQ6YYH8htow680sM7aQEVi7aIRxhOhR
X-Gm-Gg: AZFdTZdXB9ncrcr9ia6tUMMeoQ8uBeKf36WUXIHo9uWj/57a0kzH30xdf9ReJYvwC2t
	+p91Bs4pMTcDd9z1tI5RHigKN/mzrUrrbPM5LJfd+mTifLR8ao7NSn4oyAG5ZJwgG3GDQObFHY7
	o+46eUTDxTvkHeKpyNir4h0UwgPeExEp7/jpvLNlc04d1r3kqAuzKNoqpF7wJD/wD7lkgfIqqF4
	yS4xT8qSERGM898xaaLoGIfHUG6n45JtQC3j+4t1gyiYgGJ4HGuA0OmYYdgv3XBlMeSBggLk5pf
	l5AwmZMvOPAPht1GN80ZE9MrXvcCIO+69X45xIIWK0lJ8FNtkQpBITOBnvD1XmokdQfReJBosli
	r0WT5Vn5dBsdUCM+FSjko3zaJGejxNrbIRjm7eHLH1EcGrcw80PXxdidrkFahJEM=
X-Received: by 2002:a05:690e:a44:b0:67d:a8d3:ec62 with SMTP id 956f58d0204a3-67f6a3a8f8amr1280895d50.7.1796400176947;
        Fri, 04 Dec 2026 08:02:56 -0800 (PST)
X-Received: by 2002:a05:690e:a44:b0:67d:a8d3:ec62 with SMTP id 956f58d0204a3-67f6a3a8f8amr1280800d50.7.1796400175923;
        Fri, 04 Dec 2026 08:02:55 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cdc0sm66448905e9.4.2026.12.04.08.02.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:02:55 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 17:02:37 +0100
Subject: [PATCH ath-next v3 2/4] wifi: ath12k: use MICHAEL_MIC_LEN for the
 TKIP Michael MIC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ath12k-rx-avoid-realloc-v3-2-d98c7fa283ef@oss.qualcomm.com>
References: <20261204-ath12k-rx-avoid-realloc-v3-0-d98c7fa283ef@oss.qualcomm.com>
In-Reply-To: <20261204-ath12k-rx-avoid-realloc-v3-0-d98c7fa283ef@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        P Praneesh <praneesh.p@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MyBTYWx0ZWRfX4jks9eRlXgl3
 sbx7Lb8Ise4+EB6ILEjaz4FBQgEh3OmJQPhPj/cbiG0feQTHWmnip1460ggW8iIa2G1XNYbqek8
 +8aX/TRyPuDvSi29wv8N7aWU7rJZBT6M3zAqHB6sI74EX5CS/DdtNRCLlk2fpXMSOWrcYJxRt78
 jyvf0qs1ioNp2nGdcoH8AxE+4EwCLLNTVqPZ4ad/6Xn+D2h3a6e9wzrf1j/uL9R+c4NCQFk1unx
 elR4WyUv827CXExT8SB8uctNUBFDJp7ClmhhRMkXDQSU99HHqvh5p8vYwOrFwQHnkZ/hSbfSey2
 CrWlxZqdiqVRhfmLHP6zFoSmIkU5TaZgIzVoUJTk1wRNGffyX0T6zeMKJjc1s2ubD10iEhAi4Bt
 XjaSEb3TWAeWgs/6+fQ0ELDltNTpBnrI3DMsjMmSBU3bAN5ChDp/4ZhflNm1tU9OPVO5sUkB0u7
 Iru9UZIjQt9QIMyv3tw==
X-Proofpoint-ORIG-GUID: ej_rSpLvPxZtpOOxAAmNCsp61RptguRS
X-Proofpoint-GUID: ej_rSpLvPxZtpOOxAAmNCsp61RptguRS
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b12e431 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=TY0F2RvhvldOZ2O7BigA:9 a=QEXdDO2ut3YA:10
 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MyBTYWx0ZWRfX5XrelCgJT0hF
 wLanFZxa5Y0/n+tPjMDbzzJG4JNBL3pOtCZw1jnuREQztoXw2vQ3uupAu7ZdFjK8KkA5yQ+ElWr
 nL6uU9m/IYRpRuQt4Fa+6R1UiulyVF8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040063
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_160259_644110_250B705B 
X-CRM114-Status: GOOD (  16.42  )
X-Spam-Score: 0.3 (/)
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Michael MIC length is 8 bytes, same as the CCMP MIC, but use
MICHAEL_MIC_LEN for the TKIP MIC trailers and MIC buffer so the intent
is clear.
No functional change.

Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp_rx.c       | 4 ++--
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.c b/drivers/net/wireless/ath/ath12k/dp_rx.c
index 6003ca901208..063bc3e58236 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.c
@@ -1064,10 +1064,10 @@ static int ath12k_dp_rx_h_undecap_raw(struct ath12k_pdev_dp *dp_pdev,
 	if ((status->flag & RX_FLAG_MMIC_STRIPPED) &&
 	    !ieee80211_has_morefrags(hdr->frame_control) &&
 	    enctype == HAL_ENCRYPT_TYPE_TKIP_MIC) {
-		if (msdu->len < IEEE80211_CCMP_MIC_LEN)
+		if (msdu->len < MICHAEL_MIC_LEN)
 			return -EINVAL;
 
-		skb_trim(msdu, msdu->len - IEEE80211_CCMP_MIC_LEN);
+		skb_trim(msdu, msdu->len - MICHAEL_MIC_LEN);
 	}
 
 	/* Head */
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index 429f826923b2..f151f7de5554 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -1037,7 +1037,7 @@ static int ath12k_wifi7_dp_rx_h_verify_tkip_mic(struct ath12k_pdev_dp *dp_pdev,
 	struct ieee80211_rx_status *rxs = IEEE80211_SKB_RXCB(msdu);
 	struct ieee80211_key_conf *key_conf;
 	struct ieee80211_hdr *hdr;
-	u8 mic[IEEE80211_CCMP_MIC_LEN];
+	u8 mic[MICHAEL_MIC_LEN];
 	int head_len, tail_len;
 	size_t data_len;
 	u32 hdr_len, hal_rx_desc_sz = hal->hal_desc_sz;
@@ -1053,7 +1053,7 @@ static int ath12k_wifi7_dp_rx_h_verify_tkip_mic(struct ath12k_pdev_dp *dp_pdev,
 	hdr = (struct ieee80211_hdr *)(msdu->data + hal_rx_desc_sz);
 	hdr_len = ieee80211_hdrlen(hdr->frame_control);
 	head_len = hdr_len + hal_rx_desc_sz + IEEE80211_TKIP_IV_LEN;
-	tail_len = IEEE80211_CCMP_MIC_LEN + IEEE80211_TKIP_ICV_LEN + FCS_LEN;
+	tail_len = MICHAEL_MIC_LEN + IEEE80211_TKIP_ICV_LEN + FCS_LEN;
 
 	if (!is_multicast_ether_addr(hdr->addr1))
 		key_idx = peer->ucast_keyidx;
@@ -1072,7 +1072,7 @@ static int ath12k_wifi7_dp_rx_h_verify_tkip_mic(struct ath12k_pdev_dp *dp_pdev,
 	key = &key_conf->key[NL80211_TKIP_DATA_OFFSET_RX_MIC_KEY];
 
 	michael_mic(key, hdr, data, data_len, mic);
-	if (memcmp(mic, data + data_len, IEEE80211_CCMP_MIC_LEN))
+	if (memcmp(mic, data + data_len, MICHAEL_MIC_LEN))
 		goto mic_fail;
 
 	return 0;

-- 
2.56.1


