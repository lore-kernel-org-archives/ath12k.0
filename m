Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1343B606A6A0
	for <ath12k@archiver.kernel.org>; Thu, 10 Dec 2026 19:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K1yqkCRz;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q4Pq5Dyb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ibNHAuJG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4bc3H1Xn9DCyQvLmYq8neNU6caq1PjJN/9EJnbORbe0=; b=K1yqkCRzhGILtgd+eVZsrkfbOQ
	LVzdZlJamH6Y7Es0UXl7uVXUw5FE7pg1XkNrhOBRP7qEiWf1WRV7DuBzVKtuxOl5yXUrLrwssyHEb
	thXjoHpfC2czdIjnBoxyEg+wf4uI2KLHuxdSgF7j/4rGgVXMjxY9xY4e2fea50Mgxkm7TptCwNzpD
	jZB2eeP3D7Lfz2650CTH5hclzq6fbroR8nHOhKdneJvkxWB8S8IXnY1wdJDiLaoUSDxgCEujLjH+n
	624lJJMzgSBTOzt1+6g0Kg3YPR0Dn19v5tQVRacX9Ud5C9A3si7NVWFQfxldEe25RdAzz5EzGwBC9
	UVjqkoRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkIE-0000000GSkw-3QC7;
	Thu, 10 Dec 2026 19:59:06 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkIB-0000000GSkU-1dqU
	for ath12k@lists.infradead.org;
	Thu, 10 Dec 2026 19:59:04 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAIZq6e3749405
	for <ath12k@lists.infradead.org>; Thu, 10 Dec 2026 19:59:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4bc3H1Xn9DCyQvLmYq8neN
	U6caq1PjJN/9EJnbORbe0=; b=Q4Pq5Dybbo/t49oAWhXVfph/GPM6blBJBHcpKL
	eeb6WYOgPwpJv4ccNJWSuBcod0vYF9wEa3NvA6wZ+0RCiP+m+jHmt8W7QwL8aNpi
	jKbdIMuCiNxSY3qKfUGt2BQ5tSLhjQ46qLyI6bCvoCHasCwBvMTc3pTkf0vkWpLe
	ZUahE1kABzDSvGiJt6C9jLZ6r2CtEohz3AT5wyXKvVyWP9PtKpvdrWlr1UohHhOb
	A7iArrajBP2br+BZLya9YaCbLvQLi4e1YiB23ISUMb97hsKXd6n8B3mKVpUixLo1
	hZeqpVR2TOoxr8ZZSY5HF/GrCT+0kVjC/LJy+jVplchslXcw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnpkevw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 10 Dec 2026 19:59:01 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso120766eec.0
        for <ath12k@lists.infradead.org>; Thu, 10 Dec 2026 11:59:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796932740; x=1797537540; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4bc3H1Xn9DCyQvLmYq8neNU6caq1PjJN/9EJnbORbe0=;
        b=ibNHAuJGE3G6XpGIhJsbt7hnEB7eey5ow2ve0BoE2GcXLdA0ARB6Qg4mZeupB8puhz
         JXT50A+pdVxjeLLDrPxT5MP60kJRfY04ujY1DKhcH7wEedZaFrpg7msasm3kHocogDKx
         4m9prb4HrOv2I8a2dZqpoGahDA1DUcQJQsXVNw8xN7uPij0gcAeDREdRyULsVShJH5kL
         p4QEx2lMISqhwqfpNzoe7hfSl0Gdlpj130cLnzDyfe93iHMk09w/4ahSK0OzcjAJtG2x
         XjcK9dffAdELWbkKskkgmmDM9SSnDTgU9y7EikCyurRyMY1u3Tt5w0MwcmCr2/5OGVQj
         xMZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796932740; x=1797537540;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4bc3H1Xn9DCyQvLmYq8neNU6caq1PjJN/9EJnbORbe0=;
        b=iHLw8f3NllAFmNi/lahfZgwTlouDIk0UPgcGBbsV53G/o2J1M3M6BYDS896XMFNflu
         zLe5b/JD/ZPMSy3YH7nxd4X9LPT2YNzheFqGjj3mj4z/BbVH1VwlsYOgK8c/3lCNv+un
         zayvyoi1J2EgApS0MIxilUcOrF9gwER6buJ6r73R90J4HPtBCEoDkDPoX7fmBL+I9UzG
         FK8MhKcNFktSR2uEVxqV04VE+04k2t4zLWYaNZV3ciLBQC0z5EHrD7uN6jPNEvdwTzjk
         zj4GAEFtKh96JxSFv5Xs3yEzymsGj6P1kX03a9JFPngQ6GqGSOFhOlmWx8NS7UM9ZzP3
         LvYw==
X-Forwarded-Encrypted: i=1; AL+hErEfhK8qcKQA/hRc0Xz3UIOPfJf5P398Js0uJaxb3+Uv7aiuHo9G0trjNmrZfnHe4EF4MIUZFA0=@lists.infradead.org
X-Gm-Message-State: AB4q+uGcwomQvXKFCpHwYJvEsFTbsZ59lWFiFwqxt5IqLGoXm9osVzJ8
	q9PS5ZATr1hGQ8kVazhwlBoGtf0wlAfX0IzjiZmvHeLJMU7rxZBbs3dy9A9TneumXqRk0vWImR8
	68bNa7O9WvzgRjIWcaxKsvqLNVuBe+GBjrdf/xZNRagbNLRP/Y/1Pq4n68k71+9t8vpc2ECwl
X-Gm-Gg: AZFdTZevRCMg2Kudd7Dd81AlYEVQiyyIGGqgne9h8Mjy/OX1cE1Jj2XK/Oy2i/jyF11
	gyp/9Fw7l3Kn7Tf8VP7MXapZh/65gJ3d6geQtPkdclSf6iVWwpYeKWX6bySMaInPT5A4MfPGZTf
	fB322vtaJyN4Ai+ibRZ82liH84QFxmqzqrWxkkVjpbIb0wOd7mDyIhAzwtq1fHgYMoi3q5sKTpJ
	+gAERDzj77sY5dySG6uecso85ZX49u8+jZxv4kKkxSLFXNLGKd1nlACGavl8tgSpFfQdQXAR+d2
	QlnoPlXBwxJjA4JlbjZguuDuG7CcIGF74ExEYkY+TL4DzHgv0KPn11TMNflgHwovf3oeMQapDuq
	xiPBxJlqJhfVKe/kFdhJrQI0vqRKFDXucl0WGBFNQfioBc1EeyRxwDGeiQ/C23FdOsa6zlR+1V3
	ceWP8VVgXBBNObvQ1HL5HLc7mZRgTN
X-Received: by 2002:a05:7300:1892:b0:386:aaac:7017 with SMTP id 5a478bee46e88-389e3652a4cmr198684eec.26.1796932739872;
        Thu, 10 Dec 2026 11:58:59 -0800 (PST)
X-Received: by 2002:a05:7300:1892:b0:386:aaac:7017 with SMTP id 5a478bee46e88-389e3652a4cmr198640eec.26.1796932739054;
        Thu, 10 Dec 2026 11:58:59 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e3558c7dsm427181eec.11.2026.12.10.11.58.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:58:58 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 11:58:56 -0800
Subject: [PATCH ath-next] wifi: ath12k: remove gfp parameter from internal
 dbring APIs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-ath12k-dbring-atomic-v1-1-4bf6581d8006@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAH8EG2sC/32OwQ6CMAyGX8X07AjdkomefA/DYYwCVdl0A4Ihv
 LsD716afGm/v/8CkQJThMthgUATR/YuAR4PYDvjWhJcJwaZS40Sc2GGDuVD1FVg1ybyPVtR6UI
 XSlk0hJDUV6CG5z32BskQjuYByt8mjtWd7LClbrcdx8GHz95gwt34/2xCgUJbKU8NqnORq6uPM
 XuP5ml932dpQLmu6xe4f1HR2wAAAA==
X-Change-ID: 20261210-ath12k-dbring-atomic-b686833c1ae1
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3OSBTYWx0ZWRfX6rBh8IxbowaT
 iYsT5oFgsS0ZFlec6jAIXJPWF9h7DeRZoQChxb4TllZ/qpIR4IghrfSo3jBd4pz3+ae/5lvFtWL
 xpPMWk54moMVlV64Bg/FefMFNCq7LCmiOeLDOboDMQVb6+fhuZAJSN5wjNSsZowMJm6KOSLZK7y
 3LbLDRnl1g9PkcANEBBLM1fCXR/92L6cwT9bN9k7dhsnT6GCZINKGwHv/OSvrf7skDAeIxt9eZg
 zOTpk6st2LoAajw3mILC1aOzIEnThVjuvy2pBc1+ALCdagykOZTkMFKDRnDyTpabqKaSMXqfl5l
 /QfdFm1587gM7bIc0h6MRASNF53BWqEL6ubOwk6zcXQafO5CiGT+acg+0kIJzl2sdohrdWYMcOM
 mOAnoRrW5FdFK7mjSZdzlPStozTr7DxKyCYMKLJ3q46RQ/XkcCegGZTHQVe7hLd3kDWzilkYqPq
 LeFTu4b8rEhzzxYSiZA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3OSBTYWx0ZWRfX7mYpo0mzrqTs
 /Ydr63EX6YQJgfVghIIHgbT+9md1oEmLu1HfVSvVDBwTeR8WfALeZ1+wJCQW4pGb92ZUCps4pS3
 v03PaHMuO6nBE2UnaByEcCJEjP0CFlI=
X-Proofpoint-ORIG-GUID: easIJik4RCKQ8uM323Gi51uYyMUy_Agv
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1b0485 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=3gzGNSFlTK4jAK7UmXoA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: easIJik4RCKQ8uM323Gi51uYyMUy_Agv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100079
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_115903_626384_D93704A2 
X-CRM114-Status: GOOD (  12.48  )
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

ath12k_dbring_fill_bufs() allocates buffers with kzalloc() in a loop
while holding srng->lock, and the ath12k_dbring_bufs_replenish() it
calls allocates an IDR entry with idr_alloc() (and asserts srng->lock is
held via lockdep_assert_held()). Both allocations take their gfp mask
from the caller, and ath12k_dbring_buf_setup() passes GFP_KERNEL. A
sleeping allocation while holding a spinlock can sleep and deadlock.

Both functions only ever execute in atomic context: bufs_replenish()
requires srng->lock to be held, and fill_bufs() holds srng->lock across
its allocation loop. The gfp parameter is therefore a false degree of
freedom - no caller can legitimately pass a sleeping gfp mask, so the
requirement for an atomic allocation belongs to the implementation, not
the API. Drop the gfp parameter from both functions and use GFP_ATOMIC
directly at the kzalloc() and idr_alloc() call sites.

Compile tested only.

Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
---
Issue found by automated patch review and fixed via an LLM. The patch
was verified by me.
---
 drivers/net/wireless/ath/ath12k/dbring.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dbring.c b/drivers/net/wireless/ath/ath12k/dbring.c
index f71ec2a58469..ae3413419787 100644
--- a/drivers/net/wireless/ath/ath12k/dbring.c
+++ b/drivers/net/wireless/ath/ath12k/dbring.c
@@ -10,8 +10,7 @@
 
 static int ath12k_dbring_bufs_replenish(struct ath12k *ar,
 					struct ath12k_dbring *ring,
-					struct ath12k_dbring_element *buff,
-					gfp_t gfp)
+					struct ath12k_dbring_element *buff)
 {
 	struct ath12k_base *ab = ar->ab;
 	struct hal_srng *srng;
@@ -37,7 +36,7 @@ static int ath12k_dbring_bufs_replenish(struct ath12k *ar,
 		goto err;
 
 	spin_lock_bh(&ring->idr_lock);
-	buf_id = idr_alloc(&ring->bufs_idr, buff, 0, ring->bufs_max, gfp);
+	buf_id = idr_alloc(&ring->bufs_idr, buff, 0, ring->bufs_max, GFP_ATOMIC);
 	spin_unlock_bh(&ring->idr_lock);
 	if (buf_id < 0) {
 		ret = -ENOBUFS;
@@ -74,8 +73,7 @@ static int ath12k_dbring_bufs_replenish(struct ath12k *ar,
 }
 
 static int ath12k_dbring_fill_bufs(struct ath12k *ar,
-				   struct ath12k_dbring *ring,
-				   gfp_t gfp)
+				   struct ath12k_dbring *ring)
 {
 	struct ath12k_dbring_element *buff;
 	struct hal_srng *srng;
@@ -95,11 +93,11 @@ static int ath12k_dbring_fill_bufs(struct ath12k *ar,
 	size = sizeof(*buff) + ring->buf_sz + align - 1;
 
 	while (num_remain > 0) {
-		buff = kzalloc(size, gfp);
+		buff = kzalloc(size, GFP_ATOMIC);
 		if (!buff)
 			break;
 
-		ret = ath12k_dbring_bufs_replenish(ar, ring, buff, gfp);
+		ret = ath12k_dbring_bufs_replenish(ar, ring, buff);
 		if (ret) {
 			ath12k_warn(ab, "failed to replenish db ring num_remain %d req_ent %d\n",
 				    num_remain, req_entries);
@@ -179,7 +177,7 @@ int ath12k_dbring_buf_setup(struct ath12k *ar,
 	ring->hp_addr = ath12k_hal_srng_get_hp_addr(ab, srng);
 	ring->tp_addr = ath12k_hal_srng_get_tp_addr(ab, srng);
 
-	ret = ath12k_dbring_fill_bufs(ar, ring, GFP_KERNEL);
+	ret = ath12k_dbring_fill_bufs(ar, ring);
 
 	return ret;
 }
@@ -324,7 +322,7 @@ int ath12k_dbring_buffer_release_event(struct ath12k_base *ab,
 		}
 
 		memset(buff, 0, size);
-		ath12k_dbring_bufs_replenish(ar, ring, buff, GFP_ATOMIC);
+		ath12k_dbring_bufs_replenish(ar, ring, buff);
 	}
 
 	spin_unlock_bh(&srng->lock);

---
base-commit: 851c0117ee50b0e5c417cb9f85f14b43c369fb70
change-id: 20261210-ath12k-dbring-atomic-b686833c1ae1


