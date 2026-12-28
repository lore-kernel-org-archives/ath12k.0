Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59BA2606A69D
	for <ath12k@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w4FeUlYZ;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HDN76m4d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gl5tDoZ3GOWfhO9+1Jf2a+zn4egYTZBQRm3yuTk2mAg=; b=w4FeUlYZ3tlQTC
	kdVzW0EiqoUqJwpuoy+Lr1zlb7kzDkMzUppumw5Khyt6PUn39StjfuRk/tAhRKPMMm5e76l4ABEEg
	gvbZMjfOw4QA/dlxEzLPec9WHVjCw51OQKQniRhAMsbTYzAFqCoNHMsxepI80mwa/vYW4exd5qLKc
	KBjDI+vJD7NFH9LFQpPSuErfYvBR8MkQG02+2EvsbY+lD4XDq8/HuosVIg9wubSVI509V7yx4qxN+
	o/msl5Ui0J8frmCg1sEn0RHq8YXdR8IvXZfw7CGfESmVGhpOmYuSOnYfuXzB8MTcGfTpkyjdOX2UF
	mv9Tkx0vTgnS5AVXKZDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZi-00000002JNz-0r1W;
	Mon, 28 Dec 2026 13:15:42 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZd-00000002JJ3-3Yfq
	for ath12k@lists.infradead.org;
	Mon, 28 Dec 2026 13:15:39 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c59f95a796eso615963066b.1
        for <ath12k@lists.infradead.org>; Mon, 28 Dec 2026 05:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463736; x=1799068536; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gl5tDoZ3GOWfhO9+1Jf2a+zn4egYTZBQRm3yuTk2mAg=;
        b=HDN76m4dRNZI0LTUhQOpPWcA7aU2xBKYxtlPawI277pFM1r3OpDsOIgnNnnoquuksC
         2RzPTE4+qfqyG0Tc2kcxT9AWBrRRmT4dsQe9A7VykGsagUqO3JpTvcCpOHgW/tEh7CD1
         mtfI2X3295peLUumjJuNLs+ufbR5VhgMtn5u5qHA8OUMVXP18t4SeqyPRy59YFSGmNT1
         kE2yGep6YO8IoYXTjHLGET03yIXQiIG+zuZ1zmu30mX9SevACw/ZbrNs4yZVs7pk/nOF
         KfDJofr29+wlag4dveXgpJQvwY3qAyn7KPXDRxqaW9pgvdLjxZtFdd8AKGsj3be6muwy
         qrRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463736; x=1799068536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gl5tDoZ3GOWfhO9+1Jf2a+zn4egYTZBQRm3yuTk2mAg=;
        b=hP/cnBlk+sW9b8ba49dC4hL9ShQNuk1464etvd9Va1I24ivHNJfkcD/3ceUCcl1rGZ
         NjJEujq+kw1evesO5hcnLAfa0SoW/f3/arpI7Th0k/7Cf6xTRX5SHNDn++cHeb+6Bp5t
         KO0m4GZD5VaZV5sWKaAAUZD5QCdomdMdgAiXpsJ3ErplZT+kmY6bvQIT6vuu4tYlqWH9
         ZaHgFlR6OddpSawidh7UeeG0cH7tt/8KW3q/S9Kj9l7QvMLvC5JmnqwlSEkYHxEemgr4
         tnasI0F7MmN7Hi7l6Di8H4SwEAiFGGakZVbCA9n0jGywI1sskRgtfnXfayu1qQCwdI7Y
         CB+A==
X-Forwarded-Encrypted: i=1; AL+hErFiVqczFLVm1nxbRtXvCzXkuOUZAPORok+RfPjoRXJZQOI/zR5SPks+1IaMbx4BSEq7IwtGXpQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uGv8W7dmIBSiKBWa+ShEd0Imf/hw00aCU1EbUiGDPTGAB2PJECJ
	KnnSspBNd5xttRICQlHfiA+eb+MFwAA/V+TdDElaj+vTIx+/lEXwsv9nNW9Fk7/+Aw==
X-Gm-Gg: AZFdTZdUl87bvMW5//hu2tKnDMdFYTEAhRLGg07UpQnim6SEwD3q+/iXMCQP9k5Z4kV
	yQADNJCWnHUBRmV/gjkXmzUZE4oYIvII/hUxqdh1bpjrt+S68ci4FNWZMAQmOMt5kRlpWfNfR/B
	fbOevDVFqF67J7gZpd1AE6UkqVNGUFsfqUj3pVHQ5paHhNyBlrb+RSkA8YdH1vCIN7zIyxozOpf
	przxLgRF+bc2ddW3GXdKbTKCqiktrSFpPH/x8/zQlDxa3VZwwd9AQrRxXJPT1m6gqS31/O5Oh+B
	e5J99TqXhpG6VBxeiZuQZnd3fxe6hpl/dZVrVI8SgjUBAFaVETc+bHEwW3EmL/pf7L/E1avZpbF
	PZsPPndxJmmHqWH3ZWEEfHGX8Zesn445aKEM78jrAZAyzwLtAUcsNiGwxrfXplYxybChDOo0oS+
	ffenGrtr/DIi783QTkVaMW7U6o2MPACoWplrKptd8bSwoUD31CsTGKN8BbKZQAqNGqLtdDD6u5x
	9egkdqT/WdaqknMb3LUoxSPPjBVrFVwpxvDUezF1NY/C+FErmQsndjuaCZq7f+Mcwgt+cKA1x7Y
	WExt+CYDJD8TxA7sHHV/HH63Pk/dJuY+fyWHmJJ/eMBO5ryJrNSWobRgAxRgOiLzVgFfrlAnxK0
	ySQWcY12PATvOHaYIrvWENnEl1sc0vc0ogsMpT09cTBFS4fm0N123fQf8wjykaGvM9vLaOBwsWT
	Y8FMXGw/H28yp8n/BokislhdxUUhw9jutMEaEtEEORAfMBPFAglCuXdDnYv7u96AFBHy4t5RmR5
	40kUhsMaPlYKCsNwoYGJlxdXr0n2wPeWgzVmT7pWjCWjR194cTEBqg44G9duUKwy0X4jOKwI3dj
	1rnM5VB9RQQDXWEAcsdk9kHwi8Mgyq39G68JOBsF71mT2E6mN+sN+koCE4wxYGA=
X-Received: by 2002:a17:907:9413:b0:c59:90ca:8a65 with SMTP id a640c23a62f3a-c59ea801c58mr1005529266b.12.1798463735919;
        Mon, 28 Dec 2026 05:15:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:35 -0800 (PST)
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
Subject: [PATCH ath-next 02/12] wifi: ath12k: keep the TX power over a restart
Date: Mon, 28 Dec 2026 14:15:22 +0100
Message-ID: <d2bdf363eb451508f58a431a698801bea49d4cd9.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_051537_945741_D1A7121F 
X-CRM114-Status: GOOD (  12.56  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver sends the TX power of the radio only when it differs from
the value it sent last. After a firmware restart the firmware is back
at its maximum, but the driver still has the old value and skips the
command when mac80211 adds the interfaces again. The radio then
transmits at the maximum the channel allows, whatever user space has
set.

Forget the value whenever the radio starts.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..1186379ee09a8 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -1041,8 +1041,6 @@ static void ath12k_pdev_caps_update(struct ath12k *ar)
 	 */
 	ar->min_tx_power = 0;
 
-	ar->txpower_limit_2g = ar->max_tx_power;
-	ar->txpower_limit_5g = ar->max_tx_power;
 	ar->txpower_scale = WMI_HOST_TP_SCALE_MAX;
 }
 
@@ -10026,6 +10024,8 @@ static int ath12k_mac_start(struct ath12k *ar)
 		goto err;
 	}
 
+	ar->txpower_limit_2g = 0;
+	ar->txpower_limit_5g = 0;
 	ar->num_started_vdevs = 0;
 	ar->num_created_vdevs = 0;
 	ar->num_peers = 0;
-- 
2.53.0


