Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73053606A31A
	for <ath12k@archiver.kernel.org>; Thu, 10 Dec 2026 00:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eJ3nHTpE;
	dkim=pass (2048-bit key) header.d=candelatech.com header.i=@candelatech.com header.a=rsa-sha256 header.s=selector-2026-11-03-0 header.b=Di8B1/Kw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AFNK1QbvVoiA+at1b7oCzxF5nrf7a2FsGwwD7Zy8VPM=; b=eJ3nHTpEUhn68S
	PXsDmTpVndTEXDeKQnMU/piFlN+BIP0s4Z42+ZmDLMdBNbZHxyZfZbQztGN9eaQcDmF/TCW0qrByT
	/pK3D6/Ydns4aVBJAyFQSGEme57Gk1L+vOpROcW8tt6lo6xsYt4JrRhmtMMQAlJJbB8iNkZAHGxCA
	cNLFfrVx3YHlylC/H+dK0oMOXR+z8k+sHTd7B+qYoKZZCIlSMYl3ShsDkoSLDW7RoiYlR+UynZYoi
	o24+ap93LtwaTriFPmQCbeYTN0+eGcZpTuyhTdUcfyIaEm6gtVw6pjptMlYBPyEZ++1D9vJp7q5cc
	zyIMEytnlX31n39KHb/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRfh-0000000DTrc-15By;
	Thu, 10 Dec 2026 00:06:05 +0000
Received: from dispatch1-us1.ppe-hosted.com ([67.231.154.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRfd-0000000DTqQ-3VbI
	for ath12k@lists.infradead.org;
	Thu, 10 Dec 2026 00:06:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=candelatech.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=selector-2026-11-03-0; bh=AFNK1QbvVoiA+at1b7oCzxF5nrf7a2FsGwwD7Zy8VPM=;
 b=Di8B1/KwYIogq9SSxOIArFA/QIC4H30clVCLGHA+nn3XshG2d6pqR+0KgiPcImUiDCbgRIENd1BNbpwRsNGhLXeF4TWbohSFU216qfZNosb/cRfeaj5N1JbEv3XfnR1WtnBIxRNQJFlOlKP6bpuZ+i0bLWX6C8SnMTZttOYw/lCkfs15lr+k+j78Qf0m+UTzh8tyw8Rx9iIhitZHAOp5hTJqRnPrhYBamzoky+fLV+E5pyC0NJ94EyfJZ4EWTbIybhf7mP1iLsvYm3dQRJ/s/VPJjt7UrktJoPk/kZnsRng2p32orLoPDUt+gQPMqbS6t6lpwh23rzyZK5GsHVBw4A==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from mail.candelatech.com (mail5.candelatech.com [208.74.158.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 230863C006A;
	Thu, 10 Dec 2026 00:06:00 +0000 (UTC)
Received: from ben-dt5.candelatech.com (firewall.candelatech.com [50.251.239.81])
	by mail.candelatech.com (Postfix) with ESMTP id 70F8460374;
	Wed,  9 Dec 2026 16:05:59 -0800 (PST)
From: greearb@candelatech.com
To: linux-wireless@vger.kernel.org
Cc: ath12k@lists.infradead.org,
	Ben Greear <greearb@candelatech.com>
Subject: [PATCH 2/2] wifi: ath12k:  do not set wifi rates before authorized
Date: Wed,  9 Dec 2026 16:05:55 -0800
Message-ID: <20261210000555.3758892-2-greearb@candelatech.com>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20261210000555.3758892-1-greearb@candelatech.com>
References: <20261210000555.3758892-1-greearb@candelatech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MDID: 1796861160-rQixvJ1hbqbS
X-PPE-STACK: {"stack":"us5"}
X-MDID-O: us5;at1;1796861160;rQixvJ1hbqbS;<greearb@candelatech.com>;1d261a5eb7ce79ff7748be14410c5123
X-PPE-TRUSTED: V=1;DIR=OUT;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_160601_939312_E1A6E269 
X-CRM114-Status: GOOD (  10.77  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ben Greear <greearb@candelatech.com>

If a user manages to set the wifi rates (even to default values)
before the STA vdev is authorized, the 4/4 eapol message is not
seen on air and STA will not associate.

My assumption is that this breaks the firmware's expected
message flow somehow, so prohibit this in the driver.

Tested-on: Tested-on: Compex WLTE7000E2 with QCN9274 chipset, x86-64
Signed-off-by: Ben Greear <greearb@candelatech.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 51ee44e72abf..9404baf9aeb1 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -6980,12 +6980,22 @@ static void ath12k_sta_rc_update_wk(struct wiphy *wiphy, struct wiphy_work *wk)
 					    "failed to disable peer fixed rate for STA %pM ret %d\n",
 					    arsta->addr, err);
 
-			ath12k_peer_assoc_prepare(ar, arvif, arsta,
-						  peer_arg, true);
+			if (arsta->ahsta->is_authorized) {
+				ath12k_peer_assoc_prepare(ar, arvif, arsta,
+							  peer_arg, true);
 
-			peer_arg->is_assoc = false;
+				peer_arg->is_assoc = false;
 
-			ath12k_mac_peer_assoc(ar, peer_arg);
+				ath12k_mac_peer_assoc(ar, peer_arg);
+			} else {
+				/* Calling the code above before STA is authorized will cause
+				 * the 4/4 eapol message to not be sent (and maybe other problems)
+				 * so we just don't allow it.
+				 */
+				ath12k_warn(ar->ab,
+					    "Skip setting ratemask in firmware, STA %pM not authorized\n",
+					    arsta->addr);
+			}
 		}
 	}
 }
-- 
2.42.0


