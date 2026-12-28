Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 681E6606A687
	for <ath12k@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iDahM5lm;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hO9pwbYD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=H+3GDB0ZpvHznV9toAE4e8JoCSYivi63yCQkKggndKo=; b=iDahM5lmBc7UTe
	jkfmO3Olkez6JeVviLJOe/AMsE/f3MPuSrjTu7TyeMuqblTsEiK81SeNHLVmmgpZPuKhfaGK20sl/
	F27LeYg9a8SVmtV38rphLkc4zzd6caBDwPtoVUqXqepKfaBmCl9tzjp7ACXrJRBu5k9qst3DoaHEf
	R/YvFA+Fr4dExBexyYWGIqJ4NkjM+/DwZm7jw1BGpsS2iykn3jy3/HB7hxaYQekanBRISf+sBavUu
	TcVLcSKNkRE7MbxG3/ZafUv6rbBcSgTp7mfs/O5NzyZOVK5A+YrDxdlFFpdGMjnmQVHP+8gdyddp+
	8BZf3rwug+KfoFeXTTIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZq-00000002Jj8-43wn;
	Mon, 28 Dec 2026 13:15:50 +0000
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZk-00000002JPm-2CBf
	for ath12k@lists.infradead.org;
	Mon, 28 Dec 2026 13:15:46 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c599d98db65so672208966b.1
        for <ath12k@lists.infradead.org>; Mon, 28 Dec 2026 05:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463742; x=1799068542; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H+3GDB0ZpvHznV9toAE4e8JoCSYivi63yCQkKggndKo=;
        b=hO9pwbYDsGux2JrXjRt2ohWZ80bu/KOTTLNpgw5rWHTkZolfM3M/7Xi4XDJNM+gJy2
         jRJLDXMg1kDhGiIUDoCEHWKTygCwIF1VOmH6NRUWKPi/e9nzrRjovqUOIFjHM/eA2aeP
         OszB9Ek5jcdxNlvvSYFmiLtGNF3Pqo/c8+4m2j/doAo4SDHDvvlgsToTABtQMEA0Jx2D
         1+3n51zoSISPrjwziDyh+Tv4/2bAT3Ve5S/KZFqkT91c6jLmSLqVF2iaIeWQgfJabtt4
         Eo4gbva468J37C44ktw9glJHYryRSHLeV5Hosg8cDBunJDQSQ2a39JEUV9dHBNiA5XH+
         WXjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463742; x=1799068542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H+3GDB0ZpvHznV9toAE4e8JoCSYivi63yCQkKggndKo=;
        b=f7uhQE0+YM8QUWdzI7AArr3YTggt4T8hzI7APOMggwT3ZQ0jMRC/qoo6Q0cQW5Xlzt
         20zC3DRrGHfViIvQ/Y1kxrvkPvmpi7xMPXlwTJJ9idoBjKzw6v930Sgs8EdyCpfD4gPq
         TdQwSSWoRR83bYDJsdNtOwpjwH8Y/hhwDtRZ1gz88qUHmf/ah3Z0Z9QkYxLhGlKU0eDu
         HUQz9sn28l1WzwL28qR6foMY667rr8kCZFhP202TL78kxxrQdJqPNfPFhiaNGDcnuoa3
         xNmLZX52adPdX2NntUN0uPS3/jVcWhS8mMJATAfTkk2OQsk/6sMT7P/R8iohsromxYzm
         ycyA==
X-Forwarded-Encrypted: i=1; AL+hErEonbrPAIUC5/F6cr6jMrwKR2lP+NE9PTD+aIBRZ4O3fD+Z1kbmqikS5ka33OmBuKBUlaBOP60=@lists.infradead.org
X-Gm-Message-State: AB4q+uEmwnoyDiyqM2g6igIsMNsEOlohXdTzl8OQh75CVXezXpzaZvwS
	P4Vi8cDvsqO4u3OCvH/NjIZNdgEGxaG8fqkHVfIoRULe4u+fCnBmBs8SS9jToJlQMA==
X-Gm-Gg: AZFdTZdQB6U/HNVrsGdXbM6nyQN6pY6gv76/ed3A9AhuBbrsDYuuwqAI2IO4Gl0+WCm
	FjS+4DoU0xqWw1rIDpiYZ24carOt1cZYAME4oscNADjufzX+bsIpL7TAT9xMPD1YYpK7geAElkg
	u/15EMZ3aFOEivgYPKgkVH54x30v0noQFUrKlkkBap4+iYGGoK4bR04V10i8kVQ8dXJBAjMobpK
	DFEXx8a9P2gzx+Nf3c7apTVSj97kUOW1mD11oYj20zKTr2cW3eTD8K1jpJ0ULrWaJ/jliumAwUe
	hC3S4klY/LdC6byTtWojjQqt01K3EdP3z0YRuEKJ9b7AnkyAPndfFv5nHAPL4A2ZpcxppkG8vHB
	eSNy8RzNBaZSWMsRXNb8p8FvY2WRvmEHXdySAvX69sXItehPjS0onWzjeJcqZsET+Gv6Cy5USji
	0gxBBxPHT9zIiNvj23pWYaTtTBG5ioYXTZdmPLnZV3IQTQ/0QfKv+RPwT4pjmHPhou26JvdHFVc
	MDHLJO+yvgITMEAIZvrx2oZNuWswbx/pLWtxUAGtPRkZmRWWAQr/NWwdtAwJichDvI9GGYDLs5b
	JqvwX/KAYOFb8QnHZpraMyjdaPRlAIqonGo/q1c1XH3uEYLef3vNPEbnRooTNiWnHxkTwS0AB/w
	gjPRmkbhtCQZ+3Sa9BaxP6KQ6UKAL1UiXxHj79RrZYyCivOdcKtbAYLCByGpuWxJrHzQ7j8JYp1
	2WIAb92y0Ld2T3PqIfHtw9G453Rw5jtpqgJPhgepGk3IjoiM7aO3txwIZmCvW2Jqg7pdrqEVxvj
	L9rbLEoHgG2wWzR+d62LmaVvr2UkcFfXVFeyKlY0UeCpJgFRz62X7VgptbYWHt4OSncpXverWqg
	r8ZsRfDqDRPWOwe2f2T32+Rdbh/9pqWb5f01q022ZwSC4Fgutvizw+EhkNUYCA2GHdhduP1hQYz
	ZR2etKO6Q
X-Received: by 2002:a17:907:86a5:b0:c56:c70a:7fcc with SMTP id a640c23a62f3a-c59ea801397mr1134344966b.15.1798463742402;
        Mon, 28 Dec 2026 05:15:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 09/12] wifi: ath12k: keep the HE settings of a BSS over a restart
Date: Mon, 28 Dec 2026 14:15:29 +0100
Message-ID: <dae9eb28858e183939d64ead54c6345d959c3f27.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_051544_638692_9E317B1E 
X-CRM114-Status: GOOD (  11.80  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mac80211 passes the BSS color, the OBSS PD thresholds and TWT to the
driver when an AP starts or when they change. ieee80211_reconfig()
repeats none of them after a firmware restart, and the new firmware
does not know them. The AP then sends its HE frames without the BSS
color its beacons announce, and it has lost spatial reuse and TWT. As a
client, BSS color collision detection and TWT are gone.

mac80211 still holds all of them in the BSS configuration. Take them
from there while the interfaces are added again.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Fixes: 7b789ea39045 ("wifi: ath12k: support OBSS PD configuration for AP mode")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 74dba647661e7..73b6611b458b7 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4952,6 +4952,28 @@ static int ath12k_mac_config_obss_pd(struct ath12k_link_vif *arvif,
 	return 0;
 }
 
+/*
+ * The settings of a BSS that mac80211 passes when they are made or change, but does
+ * not repeat after a firmware restart.
+ */
+static u64 ath12k_mac_bss_lost_on_restart(struct ieee80211_vif *vif,
+					  struct ieee80211_bss_conf *info)
+{
+	u64 changed = 0;
+
+	/* the setting is one of the radio, leave it alone when this BSS has no TWT */
+	if (info->twt_requester || info->twt_responder)
+		changed |= BSS_CHANGED_TWT;
+
+	if (vif->type == NL80211_IFTYPE_AP && info->he_support)
+		changed |= BSS_CHANGED_HE_OBSS_PD;
+
+	if (info->he_bss_color.enabled)
+		changed |= BSS_CHANGED_HE_BSS_COLOR;
+
+	return changed;
+}
+
 static void ath12k_mac_bss_info_changed(struct ath12k *ar,
 					struct ath12k_link_vif *arvif,
 					struct ieee80211_bss_conf *info,
@@ -4975,6 +4997,9 @@ static void ath12k_mac_bss_info_changed(struct ath12k *ar,
 
 	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
 
+	if (ath12k_ar_to_ah(ar)->state == ATH12K_HW_STATE_RESTARTED)
+		changed |= ath12k_mac_bss_lost_on_restart(vif, info);
+
 	if (changed & BSS_CHANGED_BEACON_INT) {
 		arvif->beacon_interval = info->beacon_int;
 
-- 
2.53.0


