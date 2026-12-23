Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F71C60A6F50
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 13:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nmZG5kJ8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Wlm0yCvW;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aIqJdbTN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SMdXKCX4ysTsSF77J6Ne242j9xpksAwLcRPe8qZLbko=; b=nmZG5kJ8IXRo4H
	iKhoQgZYl95vW/biKYQhnL6m+z+je/N+ExZSijGdfUgmswlb+X6Usoo3IoVgPj/8Y/Ec5Fbos9tm3
	bMcoMtEfhEnPoSoDfiPgf6TjLcsN7b5HmKsNKsBKvOjSwI+xa29lQAlCFyEUZBjWsR6PhswoeofoX
	ypL4/uglgUixAcG1bazT9BdGx1xTgzW33n/BdPfSo51MZzvlwb0mJMOgzNoQfm8s/W6jIWRhRnVwS
	oclRW8yVHZR/mqw1o5KR21nck0MkFUx30Ig+P+1iN7Xfalv8ab1Cz/i5feB6RhB8v87yXgctbmp+E
	gX3foHuVW/TGVnhNKH+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMq-0000000DTqD-23Ha;
	Wed, 23 Dec 2026 13:26:56 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMm-0000000DTds-2yku
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:26:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=SMdXKCX4ysTsSF77J6Ne242j9xpksAwLcRPe8qZLbko=; b=Wlm0yCvWLcLoDU81ablJcH/S3V
	AiSZwR1rJcXy5RZSF2uoIfPQW/BSrysjD0bEl9p9/g8ARZkD/Qt7czxU9pM7Cq7viQe3D7+QCUP15
	uF2jXHZydCCnY5Rgh6k11fXpGx9wvE4Uo7PVp9Og0tjshMgU/HTJPYuuzcjeftfE77SInJ7E4sDMf
	rBGFRoqyAjLzVy4wCeUAi563dnGfW6dPI/Kdkty0L0d5B0ULRKmC8JKVqMeV9T5AyyMI2jsiWwXWP
	Zsa4Bsj5StuckFZsTbgPM65+Kjto9k72pHYnOyMvs5s+8bYHrSDZBOEkxMgnLlHxX3R1WqhRb9yzu
	vg8GUhEA==;
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMj-0000000CHjH-06p7
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:50 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c50aaad19fbso222596266b.0
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032407; x=1798637207; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SMdXKCX4ysTsSF77J6Ne242j9xpksAwLcRPe8qZLbko=;
        b=aIqJdbTNoOxxUA/d++YRZs6hjGQqjuefkr57JxhBb+SC02r8r9oC+Y2lmitiKchxer
         befFSVj4oUNfaYsox9c7ULpEiybE+Nl7xDyW913vnpeDNbrSPVIOVbL4F+v/QzpfG0x2
         pKVweMnV8LdDOReO3Ua/gJmVzsjznpv+HTbx8lDp02cith8VrxGsuSs9GCe5r2B37z7b
         dVgkoQChDL8j4cBjztm2+g+IinJKqxkhiEKufMdSNOkC/St+GU2D5YkwKCpoeI+N1lAc
         QtwxZ0A8VT2wFGnPY4snzN0/08wVSUPlHQWLHDOhzFCkF9mlqH9IIdxs5DmqOo6woQhr
         LX4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032407; x=1798637207;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SMdXKCX4ysTsSF77J6Ne242j9xpksAwLcRPe8qZLbko=;
        b=TaKAbIRZUuQTw4hjPIV/XkjYVefgmjxmj0wO8nsSB6+aT2ajAS89W0Ox35NBDrEGdI
         QpbtCkanf56QJDmTydALxbnDNE48lp9qUsddvNh8/nxUg2Fk5D3GmeT4X/sN6egSsWcD
         kPkXwLNebPQLx50xEgwMzlNn6NAXOBv8MCgvVF/UeKriptBXylzJ4Wh/Pc0vuhljcsDH
         ia1fAaPoKynlS6NhA8//0BeoTFnJjFkEsHdzlQku1n/TVMJQsUkZ17J/0EVDhamQoSos
         XlhKAosa+oGTh2KayaxwpnXoKFI/IpNJA1CLy4vXZtgGfSENjlYE3xvjitHG+A5kWAxL
         M5sg==
X-Forwarded-Encrypted: i=1; AL+hErGdIctNj2HndELnmX+F0J2A4ZIBKPyHxitje4MkN9aiJQzOWetdvyI21HG5Uo4AADF4GWqCOWc=@lists.infradead.org
X-Gm-Message-State: AB4q+uG9ZfN4p+y/52p5rxNIENUF0VIk7/P+TjEO8SQiwRm9JvYzNeOo
	/cYg38+6ZyYLtamfN7BccM12RO6GroQ++6mPh9q5T7+Ay2cO3SuG50dpt01I/qMdjw==
X-Gm-Gg: AZFdTZeXFfKUatRJQ4cPzMJ3c5t/OJPMSEUToY/FT8J1q8svZf2GY1BuKsSqavil/VZ
	0Ea9Ig0dXGHOZeIVSgemAlmI4cE5k+f5Ftpp2n1E9XygKoNUw47dOUOiZI0yhySyD/L0GVY71UP
	yaqahZmoW4ljKo9gNFTNxIp7Iobd2LO4oPQmNwBJa/ifFBNz3/ysEnx9UiT/ju61I6YphGCtXA7
	uwRuarYJRvBRc+xJcrR30LuBxLmfwt+FDCzv1glYI8XJilm4LfQcttDWUEOu+c+dRMiQqDDmpoz
	xnKUwZgplDx+l4WpQJk3hym+WbRBbi/aWSaG9OyfgHj4k3RVvs3fBcQuMnC1xG0TRpTbPusTOkt
	u+c0iat3Tdn9hnc1p8Hu4d1ILN1gz5MoOFQUMyoOTsqKwS5n4OHTVBxo7LHoP+mS4+O3nWn1F3Z
	hnQ3goWjz5JSk/Zkm8Q3rtI3+YeI0yjzmsK9ZaujYZ9YJCG7V4laj8ceVcxRIfNaProkYgneEH/
	LZu1fJc2o24VIGDBj5a6+ztlKz2ytjF6dowxhp0by9oBTWYv/NVTXc0By8SCHS18EJ4b1LHhOJT
	Bpnkm6P4GrayuyXzntv1RXuea3nafcE4iqinSAUjaFtb4EanfXmC3iRte+9cgD7Q1XbHNNNGluA
	Hgc1HnDu9crf8bmMEYLXWHxMvPdrXlMuSABMe9ScBuS+/fY5B2U6t+47vr7T8e5ozepzLsyxoat
	Tf9C71zfs3RFbdnCKYbtA3czE4a9Mbe7IFm3AAguM/1OKiNaQC34/zCB22kXTD1WPpJYyvXNwJI
	TXLDj1lPO+U8M4THByz5ioaPT3Yd2UJDx6evRAN+RVawcPkA07WPwhqYxJpkOS6Q6wSykKqo5hu
	1NHwPWoweqRIDf+J6HbXiSs1A2N7+LxBdAYpuU22j7DaQvPfrWzjxgk=
X-Received: by 2002:a17:907:9614:b0:c54:e209:58bd with SMTP id a640c23a62f3a-c59ea963c94mr427069766b.48.1798032407433;
        Wed, 23 Dec 2026 05:26:47 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:46 -0800 (PST)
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
Subject: [PATCH ath-next v2 09/14] wifi: ath11k: keep a peer the host has not deleted on a peer unmap
Date: Wed, 23 Dec 2026 14:26:28 +0100
Message-ID: <d457e579e4695e19f45e8be19e186a26493e087b.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_132649_210709_796A0F13 
X-CRM114-Status: GOOD (  21.44  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_peer_unmap_event() frees whatever peer the firmware names in an
HTT PEER_UNMAP message, whether the host asked for its deletion or not.
A peer the host still uses is then freed while the peer id and address
hash tables return it, and while its RX reorder queues and fragment
timers are set up.

The hash tables do not tell which peers the host still uses: when a
station moves to the other band, ath11k_peer_create() takes the old peer
out of them, and it stays in use until the host deletes it later.
Mark a peer as in use from its creation by the host until
__ath11k_peer_delete() asks the firmware to delete it, and let an unmap
event free only a peer that is not in use. A peer the firmware created
on its own is never marked and is freed as before.

No firmware is known to unmap a peer the host has not deleted.

Fixes: 7b0c70d92a43 ("ath11k: Add peer rhash table support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/peer.c | 27 ++++++++++++++------------
 drivers/net/wireless/ath/ath11k/peer.h |  5 +++++
 2 files changed, 20 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/peer.c b/drivers/net/wireless/ath/ath11k/peer.c
index b30a90698544d..22bdb5c428898 100644
--- a/drivers/net/wireless/ath/ath11k/peer.c
+++ b/drivers/net/wireless/ath/ath11k/peer.c
@@ -8,15 +8,15 @@
 #include "peer.h"
 #include "debug.h"
 
-static struct ath11k_peer *ath11k_peer_find_list_by_id(struct ath11k_base *ab,
-						       int peer_id)
+static struct ath11k_peer *ath11k_peer_find_unused_by_id(struct ath11k_base *ab,
+							 int peer_id)
 {
 	struct ath11k_peer *peer;
 
 	lockdep_assert_held(&ab->base_lock);
 
 	list_for_each_entry(peer, &ab->peers, list) {
-		if (peer->peer_id != peer_id)
+		if (peer->peer_id != peer_id || peer->in_use)
 			continue;
 
 		return peer;
@@ -99,9 +99,9 @@ void ath11k_peer_unmap_event(struct ath11k_base *ab, u16 peer_id)
 
 	spin_lock_bh(&ab->base_lock);
 
-	peer = ath11k_peer_find_list_by_id(ab, peer_id);
+	peer = ath11k_peer_find_unused_by_id(ab, peer_id);
 	if (!peer) {
-		ath11k_warn(ab, "peer-unmap-event: unknown peer id %d\n",
+		ath11k_warn(ab, "peer-unmap-event: unknown or in use peer id %d\n",
 			    peer_id);
 		goto exit;
 	}
@@ -307,15 +307,15 @@ static int __ath11k_peer_delete(struct ath11k *ar, u32 vdev_id, const u8 *addr)
 	 * have 2 peer with the same addr assigned to different
 	 * vdev_id. Make sure we are deleting the correct peer.
 	 */
-	if (peer && peer->vdev_id == vdev_id)
+	if (peer && peer->vdev_id == vdev_id) {
 		ath11k_peer_rhash_delete(ab, peer);
-
-	/* Fallback to peer list search if the correct peer can't be found.
-	 * Skip the deletion of the peer from the rhash since it has already
-	 * been deleted in peer add.
-	 */
-	if (!peer)
+	} else {
+		/* Fallback to peer list search if the correct peer can't be
+		 * found. Skip the deletion of the peer from the rhash since
+		 * it has already been deleted in peer add.
+		 */
 		peer = ath11k_peer_find(ab, vdev_id, addr);
+	}
 
 	if (!peer) {
 		spin_unlock_bh(&ab->base_lock);
@@ -327,6 +327,8 @@ static int __ath11k_peer_delete(struct ath11k *ar, u32 vdev_id, const u8 *addr)
 		return -EINVAL;
 	}
 
+	peer->in_use = false;
+
 	spin_unlock_bh(&ab->base_lock);
 	mutex_unlock(&ab->tbl_mtx_lock);
 
@@ -434,6 +436,7 @@ int ath11k_peer_create(struct ath11k *ar, struct ath11k_vif *arvif,
 		goto cleanup;
 	}
 
+	peer->in_use = true;
 	peer->pdev_idx = ar->pdev_idx;
 	peer->sta = sta;
 
diff --git a/drivers/net/wireless/ath/ath11k/peer.h b/drivers/net/wireless/ath/ath11k/peer.h
index 20c68ef523017..be2c703efb129 100644
--- a/drivers/net/wireless/ath/ath11k/peer.h
+++ b/drivers/net/wireless/ath/ath11k/peer.h
@@ -35,6 +35,11 @@ struct ath11k_peer {
 	u16 sec_type_grp;
 	bool is_authorized;
 	bool dp_setup_done;
+
+	/* The host created this peer and has not started to delete it.
+	 * Protected by ab->base_lock.
+	 */
+	bool in_use;
 };
 
 void ath11k_peer_unmap_event(struct ath11k_base *ab, u16 peer_id);
-- 
2.53.0


