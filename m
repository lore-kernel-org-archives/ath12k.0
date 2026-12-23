Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C41B0606A31F
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 13:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZZLliKyu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=PZUhHZjM;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=InNLQ4z/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zeoBA9cadHyqeB2oq23OGJxVDKGUEXb7px42no4mcoI=; b=ZZLliKyu6xZlSw
	LQxckikfHowoHJNn54Omt3k9yRtRWBKZ1ltmPxrcDXSk+ClRSMgDZMqZ3rJEFQMsJbXCC+VR6gvHi
	RsulVxez1Tm/OdK+7RDN3XjWKqiui1PAYnaFYHR8JxBunNnz3WHYqwsLAwOZZl/s2BUpO676whHMY
	QoPXEh/UJRfkK8MLVph9gsriCZII8bUKQPBOfUastatDZS9S5s5/bhBxBgEDrJ2mmX8248jht8PMi
	kBFim1dNQdNrVL2wT2YeA7nYvi3uHgurKFum9ekhB42/M3iYChbLjbneUFpgLayDydrGJbKomC229
	PL8YG3bX8zqXxpUUe/oQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMu-0000000DTxJ-0vgx;
	Wed, 23 Dec 2026 13:27:00 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMo-0000000DTjg-35Hk
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:26:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=zeoBA9cadHyqeB2oq23OGJxVDKGUEXb7px42no4mcoI=; b=PZUhHZjMzSwaHBYNPBWgGUVqhz
	XzeSxeozKehynVtEBzZRWBov8s3XI2xI9om0KaFwQZ73j6DxSMiRLpsq3gnWhGxsSzwZjeFTR5v22
	MTIMhkXtCvG/Xwm1A7RBO0zjDwh3Q5FhTJSeq1le9noOwc98oTtxnRDjGMkBhNNoW/FK2xG7840UR
	Z4Et/YgJyPSVllag4mtVg1Wsl6XkER30LR/O9BTq1qkQGmoKCTd69jYrNVRQ2A88Mur0kSabbiyOi
	qYdmIqn/sCa8gwICH0zR73f+g1V4JU0VyURi6Qj4kCMRc4HSLSzC58IT/beTYQ0vvgWX9HUG8XuV7
	2w/GR03g==;
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMk-0000000CHk0-07j4
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:52 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c530a7692bcso225138766b.2
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032409; x=1798637209; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zeoBA9cadHyqeB2oq23OGJxVDKGUEXb7px42no4mcoI=;
        b=InNLQ4z/+55H1luO8RMFMsUAlkdPQcDDRtUqt2e7joNzjG7GBKzkkgxKj1pheQIfM8
         cLdz1+Vaz1pr9YUPOjsxkvrGf8LRCMSGeunKmirJ0/s0kDpzSV3SN80GmDpevrz4tk0F
         73UudiqmSPXDO2PVNhgp4IW6iw9utq8qN4N9VgE8fs/kwg/0xgeDHjEQlpPrVHfCwy7f
         TsZPFXiL1Dngn3gHuoLWgaJmuA2WUE4j7ImG65B6+cM/WZt8BaEQptThMkpReeRQXxy7
         x+MGYgE0yDiR7c3fwZ6B1FLXbfEU/Pejf2qFjchrU9V+G93XL5I1meOhPbbN7wMCibIl
         glEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032409; x=1798637209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zeoBA9cadHyqeB2oq23OGJxVDKGUEXb7px42no4mcoI=;
        b=PRSJ8BF7TzNoJEbdeA0O+mlR+CGNpYc84DenJWUopOHetivuMhB8W1PAICgum3FbsU
         cJjGVYja2Gay+ztW2hyn71tSIvJEuiL2noRhC57q1ulfiPabZ01rH2O9hw1W0w0BF94k
         DngV3P7EsN0bCDoaDJga8y9wStKIhP9DiXiXbD/7WiiOOi8XDqMNr/opxdZvKqsDHSE4
         0ya+yyVp0PfTTKJKpvI+/RNiNGIX0dgA2rhiXPmkNslXJozoEcVyoyw9fuVb7yY8JMio
         GXdTVqMal/wDZeKP65cYtW3Xo/7X2Q1Kekaj9SAN28rNrHwbE8unwpKq0Wy8bdexQGfW
         t3iw==
X-Forwarded-Encrypted: i=1; AL+hErHTBPaUc3jF5xEvUvApIUSv4sk6jZ7rEQz2hq3b+qerY5fk2ZU5OH65ouUUgEVCZe6amkVOn0g=@lists.infradead.org
X-Gm-Message-State: AB4q+uEl7xhy43qApi2z+0ozKaEJ3fDskKI5SEz3UwSRNH6SnvaN8LqW
	0w9HPlj500F/a/7V1CTFpDOxK2/syKasXp84/qMhC8+yK1NhAkE6CfzaK1j9GwJrkw==
X-Gm-Gg: AZFdTZfDDDPAAtO+nsGey1LIzykNdUfbH4nkrl8W71QUkb5LrN7yVLQfl4EnR85pH22
	iN3nJFnz8POcZT4qslNEfgf7UyHyWIklYzXCctzGkWFT+5hB9FCsX8P3wHmevkCL4OxcQR89ZcC
	bMDYphzs561AqCn6L5qw0kwi4JfQOzlC+ndamtSO8s/tiuMI3Zb1Ur7NXShVCtOOU6lgq9snvPw
	7dyOAuhGtseyWA10hxk9vKOjKequpBPUihvQask7GDSwNqx13f8IZCEQuxXlJv0Nt7dE3jn4w1X
	lPou6MSJkoYQCZOadJaeg7Zr6TGVg6jxFT81SNYqS82Yt864f6PBkhNiNbWV0nq9Lf/E2pYBat0
	FRymv8wtbFJZs4pcrRCQT9rqhYr3ChEwrFGZFC8bKbQsBOEkyp4oh/XUgDKgPmvzQARpulA3Utu
	+YB7p5hpNjlqj+JdhmBBTXzUyZckRqpNOuc1jig1jk4d58ED14yRu8suGfAyIhlhBFiD8Z4Yt7p
	n/B26K8aDeXJ3haX5no00z4vL0sM+Xmzn69Dt9B6pLwTwwzW+kKlCcRVHpbUgCxNwxUqUm2Q28x
	ANIxfN733vBkG1Xg5prEtY1ZiUM9sIVmL09OkP3TNBKYZnfbbNCtOahK3fTokQoN5CRMAjVbrLA
	lmsxftzMz2sB1pMxSe09zJV3wO6wOMjNt0A5Hl3aALU2N5NkocjQWDw0wtfu98hI2x0UK/LMm1q
	6gZDlPmUyrLu8CgEzPBZBSqsDabLI0T8Aa23MyX0RmW/Amvy9IC77m5LzH0y0sIyL3EqIzp56gj
	zyJividbOZ+yOQq0XL4TfqJ+RTI8m1+hCgWzY0+7ulHIxZn3vuCoZOAMS9Evh9FjhfSj3Ppxyfg
	999eSjRHczhSoWPH3XZv1YQJQjF2nYYySA==
X-Received: by 2002:a17:907:cd07:b0:c53:8d44:8acf with SMTP id a640c23a62f3a-c59ea81665amr390390266b.27.1798032408708;
        Wed, 23 Dec 2026 05:26:48 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:48 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 10/14] wifi: ath12k: skip a TX completion entry the TQM or firmware did not release
Date: Wed, 23 Dec 2026 14:26:29 +0100
Message-ID: <6bf04fecd2d3610e5a826fd378439ef3eab72042.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_132650_550925_000A19A5 
X-CRM114-Status: GOOD (  17.60  )
X-Spam-Score: -0.2 (/)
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath12k_wifi7_dp_tx_completion_handler() takes the TX descriptor of
every entry on a TX completion ring, from the virtual address the
hardware wrote back or from the software cookie, and returns it to the
free list. Only the TQM and the firmware release TX frames, and
ath12k_wifi7_dp_tx_status_parse() fills the status for these two only;
for an entry from any other module ath12k_wifi7_dp_tx_complete_msdu()
warns and returns.

The WBM also reports its internal errors, such as a NULL buffer address
on one of its input rings, on a fixed WBM2SW ring that is also used as a
TX completion ring. It marks such an entry with its internal error bit,
while the release source still names the module that asked for the
release, which can be the TQM or the firmware.

Neither kind of entry names a descriptor of ath12k. ath12k dereferences
what the entry names and, when that matches a frame still queued to the
hardware, puts the descriptor back on the free list while the frame is
in flight. Qualcomm's open source host driver (the WLAN host common tree
on CodeLinaro, dp_tx_comp_handler()) skips such entries before it looks
up a descriptor.

Skip them before a descriptor is looked up. Count the release source of
every entry in one place before that, which also counts the entries
whose descriptor is not found.

No firmware is known to put such an entry on an ath12k TX completion
ring.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
index 26435d7afd397..28bb578c3ff50 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
@@ -934,7 +934,6 @@ void ath12k_wifi7_dp_tx_completion_handler(struct ath12k_dp *dp, int ring_id)
 	struct hal_wbm_release_ring *desc;
 	u8 pdev_idx;
 	u64 desc_va;
-	enum hal_wbm_rel_src_module buf_rel_source;
 	enum hal_wbm_tqm_rel_reason rel_status;
 	u32 ring_size;
 
@@ -976,6 +975,18 @@ void ath12k_wifi7_dp_tx_completion_handler(struct ath12k_dp *dp, int ring_id)
 		tx_status = &tx_ring->tx_status[tx_ring->tx_status_tail];
 		ath12k_wifi7_dp_tx_status_parse(dp, tx_status, &ts);
 
+		if (likely(ts.buf_rel_source < HAL_WBM_REL_SRC_MODULE_MAX))
+			dp->device_stats.tx_wbm_rel_source[ts.buf_rel_source]++;
+
+		if (unlikely((ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_FW &&
+			      ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_TQM) ||
+			     le32_get_bits(tx_status->info0,
+					   HAL_WBM_COMPL_TX_INFO0_WBM_INTERNAL_ERROR))) {
+			ath12k_warn(ab, "unexpected tx completion ring entry, info0 0x%x\n",
+				    le32_to_cpu(tx_status->info0));
+			continue;
+		}
+
 		if (le32_get_bits(tx_status->info0, HAL_WBM_COMPL_TX_INFO0_CC_DONE)) {
 			/* HW done cookie conversion */
 			desc_va = ((u64)le32_to_cpu(tx_status->buf_va_hi) << 32 |
@@ -997,14 +1008,6 @@ void ath12k_wifi7_dp_tx_completion_handler(struct ath12k_dp *dp, int ring_id)
 		desc_params.skb = tx_desc->skb;
 		desc_params.skb_ext_desc = tx_desc->skb_ext_desc;
 
-		/* Find the HAL_WBM_RELEASE_INFO0_REL_SRC_MODULE value */
-		buf_rel_source = le32_get_bits(tx_status->info0,
-					       HAL_WBM_RELEASE_INFO0_REL_SRC_MODULE);
-		if (likely(buf_rel_source < HAL_WBM_REL_SRC_MODULE_MAX))
-			dp->device_stats.tx_wbm_rel_source[buf_rel_source]++;
-		else
-			WARN_ON_ONCE(1);
-
 		rel_status = le32_get_bits(tx_status->info0,
 					   HAL_WBM_COMPL_TX_INFO0_TQM_RELEASE_REASON);
 		if (likely(rel_status < MAX_TQM_RELEASE_REASON))
-- 
2.53.0


