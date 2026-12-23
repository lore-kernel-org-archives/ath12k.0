Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D2860A6F55
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f5wpEf/w;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Z1JVjPEi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yQSfGjW9sqCA8Sg7s7ybQJqE6VMRMac/PAe0YHWi2rI=; b=f5wpEf/w4TUjO+
	mzXwsa/KtEP+gLtBPVYva+UkdWaBn/rPHW+i3fFz8gjCJMhac1zm+2fGoBpLRiwEN1+6btwkY/g+H
	Xr6S12t7UieNduuPBx1WOaG5n52Vre35JcAOQjaKvjAasZMQz8RCykxntpPPwMrgoHTO9mXiwS518
	CL4wdL2eGV1vDmXcngQK0rJ4Kkfgf33OptIvkxF2SnVL075QLIMnpF3/0I1FvxOz41pwWi9Them8W
	6O0QhS25paY9jYkuAEQDwcj4Am0N++CgFp5LDswk+29rVBCgCkHYBdMztZlx3gGTAM17JP/6W2Qp4
	aveRb3KeFqWrx2TtGgXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLe-0000000D930-3reP;
	Wed, 23 Dec 2026 12:21:38 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLW-0000000D8hp-2oT7
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:32 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso3445949a12.1
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028489; x=1798633289; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yQSfGjW9sqCA8Sg7s7ybQJqE6VMRMac/PAe0YHWi2rI=;
        b=Z1JVjPEiuRLkhsevvHTFHpUhRd0KDYhwfiNeW3xvQKLryjO4k+Lm8B7JOGNj1V22xX
         +a35r4yjH39X570SGSxYDd0h3ephkACSHlLFU4ojpBvppIyqxqkG41yN0/0/QjEO4Iei
         ICzFU/MNUfrNfGUdYDWeFanHGERH5amUw1l/l51ET18FW9lXVfB3ilxe+FJEMsQrUc+N
         HrTiDJQDCnxx+u7zTBA69fNE7Fq/EQcRvlQpfefE8rOESLT+VolNin7kQveZvptXallb
         XvGo+E2ob0NGqHcq3c3xUe4EfAM7U6J9l+yqe7z9UpNDZGOXLsKcKamPT/VyeXcc5wWU
         8NcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028489; x=1798633289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yQSfGjW9sqCA8Sg7s7ybQJqE6VMRMac/PAe0YHWi2rI=;
        b=Z3IX0184dPz9AoDRPfRKetZP5DqpPI6ivl8/in+YqrGIfkDvw3ekAoWfVBlg0Powyj
         UFVDsHGsOtGWNDF33ugUNM0GOBo1tGqCt5ZXNN2oY2gV/W0ZSSqZG7oacqNtxg2JqOO1
         Ee3zWxc2Dg2P8yusA/Sh8XxSgq5WiqkC5LlhWx+rmOfV+IIiBk3M/qgCLE9Naz0jT6Bw
         HZXYoUFrU/Yat1PvarqRhYQoYhtuAJUOcL79yBvHF78VtNK4pT6nX6uq3zkJ5G/QugA1
         xKTvqqdBC/yYW0fU/Kk4Lbj0DB1peXFjWLyNEcIlzciOPyEHiPHosues0I2P1uM/+bSM
         Nk2A==
X-Forwarded-Encrypted: i=1; AL+hErFpOaHK1rrnwk6DQF4yXTTpU+x12pMxQGQufPbVeE7aWej+4XMhZU/XHuE2g3CWDGRZT67hg4Q=@lists.infradead.org
X-Gm-Message-State: AB4q+uFht6aVpkQuRPytJ2qV3xsusgGqt8McNFD6l31M2zDaPV3Bv4Kn
	rvxMCcvCuNQtrsZjfmvjKhIery7mz+0wIQiv66JzlE80UPioCtc/qsvzgYpProRNYQ==
X-Gm-Gg: AZFdTZeiWqcP5sEbYy+Ow20l65vvXvfrlJy9I8oRLxPv7DjaR9QoScB8/7c9fDeRvLK
	eWdjZlHtTQLyqYVbR9pHt5TSFDXHd0ijEPnOjR+5LIK599gdnTGgOr6KZGyojfeDHi87F838u8W
	uJFioOjFrjXbHjSo7uH3Dh3wXJfPcYO5OjQXXIYVAsC9/JboG9aBYhaRjxKFKH43YyOz36ifmY5
	rIwk1vimQxocOqm/xTUgYKZAtcBS6sw7fyJifcmNcrzNginwqDYpi9kS1b/zrGsW/l44c+3BGHR
	nwXSNliaihejq1/ZPYkxWsGuwtYIaohk59TCOzI6n56/wglpmkalqAqANENfsEQsUXyXANIED2+
	1mztmfg9TOQBFb/xv/vbM8x43lVdJu2+wiTnfxAVc8Vik1Tfv4iPxRXDz2BP53S0vGuMWntb+Bp
	eL26+95zbs+A2A14xKPkPgudT/VTQRN5LbJkqPdknv4WmnPuwp05KIbfm7o/1EuE8iclyRs7Cmi
	M1GCbD0RAtbisT/i3QIXrxqND4IEbWnXmyeNtdhbcbKowvW0Whc0Z7V4mc8NwPfw4KRnoh/7bXA
	+SfTKl54/qtFmibOdBpEs5NXRW+C/MW7C1z/DrPwk+KZ9KjBsEoxZYzzqX6iTmRBu5g+h4o2g9X
	KLb4z00V9YGX4CBBG3mZqYNpMriIWuM8wBLjcblWj1QwQL8d/K4sDmRkqpQE0RxOFvbMJqu1Bzl
	r8bGbUCenmbr4jdJSuOftTgqQzOxfmH6KMNpNDS3wJEjyZT9qWG4uEje/T9mR5QnIeG4AwdJy0+
	2qCsOEdGtqPRN4ydN5mr7ZVso5zDLojlgdOd7ZdAhmE3JbukeGqewOAs/nNOiBoChdsIagEEWTV
	dyHEWlL11B1ev91SmtwyuxtF7xwIub/w9w==
X-Received: by 2002:a17:907:9d11:b0:c59:ec12:fd8f with SMTP id a640c23a62f3a-c59ec12fef0mr356794166b.26.1798028488644;
        Wed, 23 Dec 2026 04:21:28 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:28 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 01/11] wifi: ath11k: do not warn about a vdev without an interface
Date: Wed, 23 Dec 2026 13:21:16 +0100
Message-ID: <fa8d4db633df2f5d36c528423cda21f6a9472be5.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042130_754984_B748AA9E 
X-CRM114-Status: UNSURE (   9.17  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_wmi_vdev_up() looks up the interface of the vdev, to find a station
that uses a non-transmitted BSSID. The monitor vdev that the driver starts
next to other interfaces has none, and every start of it logs

  No VIF found for vdev 3

The lookups for the vdev statistics allow for this as well, and all other
callers of ath11k_mac_get_arvif() print a warning of their own. Drop the
one inside.

Fixes: 7d992bd4615c ("wifi: ath11k: Add support to connect to non-transmit MBSSID profiles")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..7ce85b0198824 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -583,10 +583,6 @@ struct ath11k_vif *ath11k_mac_get_arvif(struct ath11k *ar, u32 vdev_id)
 						   flags,
 						   ath11k_get_arvif_iter,
 						   &arvif_iter);
-	if (!arvif_iter.arvif) {
-		ath11k_warn(ar->ab, "No VIF found for vdev %d\n", vdev_id);
-		return NULL;
-	}
 
 	return arvif_iter.arvif;
 }
-- 
2.53.0


