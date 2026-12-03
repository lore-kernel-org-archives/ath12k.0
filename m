Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3B3606A32F
	for <ath12k@archiver.kernel.org>; Thu,  3 Dec 2026 04:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rb/pS1Id;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ajFdliDf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jEFS7g+b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=f0cA7cUdXKPCDbpY8CThx3kFxXg3+5GOOvPGCpy6TUA=; b=rb/pS1Id7RrMy5
	lgjaAZrNUkRfqLSGkiiykFSQR30oWGgS7o2t5VVtnVPcbyjIldOhaG2BGWretjtGP8+niia4ABhWW
	t6sXkSGCkM9XT7X4mumlDZn6gRU/gwc39SMuo9HSxmoFgnQQM4wCvIvTa2byBECET7Lea24XV2J8h
	kQHlmyqlc0fb+uQ1OJpkbMA8WTKWZmBAGG8ffM/ZX+kSoerBogsqjllDbsPEZd/jliE5oYHbCCAuy
	D2Yk4ltc78Ws9M8YaVrAHRddmYvJZbRbr87lj0nMk4CN5gDACF369z5C65CIkvxZJwCsv+ze3RaC1
	ZHNlykHPEowxTEasorNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyZO-0000000DVpm-0sp7;
	Thu, 03 Dec 2026 04:37:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyZL-0000000DVnA-1riw
	for ath12k@lists.infradead.org;
	Thu, 03 Dec 2026 04:37:20 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3367Cq2090179
	for <ath12k@lists.infradead.org>; Thu, 3 Dec 2026 04:37:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=f0cA7cUdXKP
	CDbpY8CThx3kFxXg3+5GOOvPGCpy6TUA=; b=ajFdliDfddTv9nrWMS52bDgy14E
	K83TjUZZSwr667adbETMGJ6FWrsrPNfncTyEqJHQusPzVzggckWmJpRG7YsmSh12
	wFB6pJF2rQ7+XfqTeNfuQv8Epxi89cHtG53JUQa5ppoNxbiyudnScPtAIuO4hLqr
	pss2FUgjP0NIIF/q/tV+EvH6Wapa/yVqYY16+5tO1wRV0qXBt+v/O57M9WJ1uMRO
	qmIyzWfHQidVRuNGx2+9JFZxnnekubInLxJBkvD54ldjiGaO/2c3PsYVPSgjKk0D
	zkwktEeOghTANW/MeVjZzT5MFO633SSEZx1mtBco0Y2BVLuo89rpnCrjU5Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a3v8w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 03 Dec 2026 04:37:18 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3846d5f54c1so15165305eec.1
        for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 20:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796272638; x=1796877438; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f0cA7cUdXKPCDbpY8CThx3kFxXg3+5GOOvPGCpy6TUA=;
        b=jEFS7g+bRnkzZWHu6oLBkO8ts4/iVruv0byRtgANijIuUH8LmCLNMHFM9H8gaZ8+Kl
         PCtnKLQKvFvBPZ84/w+qj6T7YCvXTZY5fRXbGndsaVdlEvWay8W7heukMzaOvBckalfG
         EeusdLUSZOARMAvXrmm5l0eEWJwXNmm7yi+ZIuh51k7EBND+4y2GjRR1gTE6o8xPX4MP
         xJcGzgk5EQ/NUIVjAjGRmY43ESFj2DZjvGyhJKSq/MarJNN94HJyoGZswxQpo46FjKUI
         AtakYeHwTvNlfRsaXVs1zXxdQ/3DORLZXZvc+SKaxbSe70yrBz47cQ6P/i7eXDy7IqQu
         846w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272638; x=1796877438;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f0cA7cUdXKPCDbpY8CThx3kFxXg3+5GOOvPGCpy6TUA=;
        b=rx9XCYnKdeA/dqTn6gO32ig48b+HyoB5oDUXnWG9t2LVZ2RaXhja05L3U2bIjHdSI+
         /nnFGDyPebkNMXh4rsYXaI30KgzoaKWo4I8briGYVUszVhcKif9O/stqrXsX0Xorns/N
         jLCkFpLtRpLxAT/WhoajumE4qKYna+4/gukOHS+u0wY9LBVaBoIqxLhDIg+244NNrfIR
         cOe2AnT1uvUkyHstgHUu8xMl1Cr8qxxc1fGsOI5oADMxp2esZMb0nJw8Xnj4aa2BIUCn
         sp/HaOi1Kw2FaOxJWh9A0OQRgsX/KIsHEex45ieYKqKo2hICO4B2KL51TQgigVvxwrQr
         q2bA==
X-Gm-Message-State: APuU4Z/o59qY0t4Qk4jshr7g/F1OZG+PQ+OtKfInwvuVMQyLhOXbRUVx
	gtXsgSUJTl9V20XCSo1jhf+8oBpQ30qE7HBflUaJm/OrWWWN6MPIz5OJ5cGKf+a37RiJgw1Jh8F
	onrg+MVQUu4B55hljQiLyIpls6V5qbojtw/NjG/6A0AeQNM+jk9b+2IFtjdfjDy2oEOgspA8N
X-Gm-Gg: AZFdTZdS/ywsA9QKDyDs/s8zkzYbg17zluqzlN7vsHQOQZY5Bw1isWxKvTZozLONdT4
	VndML2/sh6X5NW24FeuxmZ01mpW1ky9i3e/FNpi51QxwLn8JF0tEDLTw1Hi89Bc6rlQSfXkS4Z5
	z7ijikhk8SzCRcHi3WxzJ2/N4HMxtTX2bUcfE6QJdaTRhfeKJOsr9nkSvXGpgzOdUUjYMGt8JlS
	8cd/LUUZys4+YEI8H3U+btGgONxTNaD184M6GaAyD37Slb/lQybE79eNvwQpOnhud9jUZapUJhK
	KAb4ZjgK2z1iI37hZGmLVq4LcWIWsQXreXHPpPTpLXD3d3i/HMYzSCGkJqkoNeaJtBbdK5bVos8
	393In5snWHS4/mOVPWM4ENKS1KtxwVW3KP4zHK5fD76eyAQN2GBphnaqNhICmPON3CdVZV1kT+T
	qp1+nhyQroSFyiWECxMqpETs/IMPUTqbfyyHSDq9dSCWY8dsIwz6lft6YMRmf+nCcwlfiMZx1N9
	TClUhU=
X-Received: by 2002:a05:7300:cf8f:b0:386:a728:6c12 with SMTP id 5a478bee46e88-386a72873femr32171341eec.8.1796272638192;
        Wed, 02 Dec 2026 20:37:18 -0800 (PST)
X-Received: by 2002:a05:7300:cf8f:b0:386:a728:6c12 with SMTP id 5a478bee46e88-386a72873femr32171325eec.8.1796272637581;
        Wed, 02 Dec 2026 20:37:17 -0800 (PST)
Received: from hu-srirrama-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm138718953eec.21.2026.12.02.20.37.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:37:17 -0800 (PST)
From: Sriram R <sriram.ramachandran@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 03/10] wifi: ath12k: Add peer create confirmation event support
Date: Thu,  3 Dec 2026 10:06:58 +0530
Message-Id: <20261203043705.2936613-4-sriram.ramachandran@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
References: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: c3v4IeWjyT_z3sIUEyRAcch0THRS6RHq
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b10f1ff cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=rOhCCNw8LD3cZFIxhEIA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX55rmMPjioInP
 wFAl/bLPbh2PHwyt7fF6GH8+IhP3UAorqBJk53jawhpDN14k3VBzBWmEaeSeQ0I0i/HIm0cYkOJ
 ZuSYORxoUx7qRKPZhJRBEjfCtfzq1hSczbuMmjoFq6kA5CB01FfUHibPe5HgIMosyjvm289CRw6
 7Qp7ki6YrXCS/7JMKbHayZTov8wjtKvLsJU7z0V+ME866/cMnUcAyYYOPhwMwpVLioiYYVVviIh
 3BIV+nMZdVWcfYgYzW9ZUe4sjeGfwB5CjlNMTG7ySF2lmc/ZNO5xpp4zLjpfydaqPtN741Ilw8k
 seyF432rNH0ezdK8UyrM4vfcJGAZeg1IA1LigS3PEm1mGwa1lmNLV0s/JRy+PRweW4SypRDslde
 w/RQyZy+57NK5X9Blhk24qZsW/S4L5JR8B7UsWod9ayCwlSFhoMPWdAHI/CN+DXXOWOrudx38fQ
 09J5MOPLsIzIvV42H8Q==
X-Proofpoint-GUID: c3v4IeWjyT_z3sIUEyRAcch0THRS6RHq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX4uSuNArnHNPs
 I9mahdqgGCSMEOuBZSuC4Pv9p+8Dv0/ILh8N1EN/hJ9FvNxLbq3QaKxe1mqNaYwvrjdNcU4ODmL
 QADQdbRAfjV0rWvT0iJba9EHGjkYRLg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_203719_503641_B1BAA58D 
X-CRM114-Status: GOOD (  19.64  )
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

Wi-Fi 7 relies on the HTT peer-map event to confirm peer creation, but
Wi-Fi 8 firmware does not send this event. Add a WMI PEER_CREATE_CONF
event handler and a per-architecture map_event_required hw_param to
distinguish the two families.

Wi-Fi 7 sets map_event_required true and returns immediately after the
HTT peer-map event completes, since that is the exclusive confirmation
signal for this path. Wi-Fi 8 sets it false and relies solely on the WMI
PEER_CREATE_CONF event. Gate the PEER_CREATE_CONF event handler with
!map_event_required so Wi-Fi 7 devices do not process it.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.c     |  1 +
 drivers/net/wireless/ath/ath12k/core.h     |  1 +
 drivers/net/wireless/ath/ath12k/hw.h       |  1 +
 drivers/net/wireless/ath/ath12k/mac.c      |  1 +
 drivers/net/wireless/ath/ath12k/peer.c     | 33 +++++++++-
 drivers/net/wireless/ath/ath12k/wifi7/hw.c |  7 +++
 drivers/net/wireless/ath/ath12k/wmi.c      | 71 ++++++++++++++++++++++
 drivers/net/wireless/ath/ath12k/wmi.h      | 23 +++++++
 8 files changed, 135 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 6e0bb1fecc09..677eb6335008 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1567,6 +1567,7 @@ static void ath12k_core_pre_reconfigure_recovery(struct ath12k_base *ab)
 			complete(&ar->scan.started);
 			complete_all(&ar->scan.completed);
 			complete(&ar->scan.on_channel);
+			complete(&ar->peer_create_done);
 			complete(&ar->peer_assoc_done);
 			complete(&ar->peer_ext_event_done);
 			ath12k_peer_delete_wait_flush(ar);
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 5b9a247b8c40..ffe686f95864 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -693,6 +693,7 @@ struct ath12k {
 	u8 hw_link_id;
 	u8 radio_idx;
 
+	struct completion peer_create_done;
 	struct completion peer_assoc_done;
 	struct completion peer_ext_event_done;
 	struct list_head peer_delete_waits;
diff --git a/drivers/net/wireless/ath/ath12k/hw.h b/drivers/net/wireless/ath/ath12k/hw.h
index b8045b33ca0d..ad6f074a1a67 100644
--- a/drivers/net/wireless/ath/ath12k/hw.h
+++ b/drivers/net/wireless/ath/ath12k/hw.h
@@ -168,6 +168,7 @@ struct ath12k_hw_params {
 	u8 max_radios;
 	u8 max_htc_eps;
 	bool single_pdev_only:1;
+	bool map_event_required:1;
 	u32 qmi_service_ins_id;
 	u32 qmi_max_chunk_size;
 	bool internal_sleep_clock:1;
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 3baf317e375c..f494684d7eaf 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -15286,6 +15286,7 @@ static void ath12k_mac_setup(struct ath12k *ar)
 
 	init_completion(&ar->vdev_setup_done);
 	init_completion(&ar->vdev_delete_done);
+	init_completion(&ar->peer_create_done);
 	init_completion(&ar->peer_assoc_done);
 	init_completion(&ar->peer_ext_event_done);
 	init_completion(&ar->install_key_done);
diff --git a/drivers/net/wireless/ath/ath12k/peer.c b/drivers/net/wireless/ath/ath12k/peer.c
index a989981dd72c..982c62a208a3 100644
--- a/drivers/net/wireless/ath/ath12k/peer.c
+++ b/drivers/net/wireless/ath/ath12k/peer.c
@@ -182,11 +182,36 @@ int ath12k_peer_delete(struct ath12k *ar, u32 vdev_id, u8 *addr)
 	return ret;
 }
 
-static int ath12k_wait_for_peer_created(struct ath12k *ar, int vdev_id, const u8 *addr)
+static int ath12k_wait_for_peer_map_event(struct ath12k *ar, int vdev_id, const u8 *addr)
 {
 	return ath12k_wait_for_dp_link_peer_common(ar->ab, vdev_id, addr, true);
 }
 
+static int ath12k_wait_for_peer_create_done(struct ath12k *ar, u32 vdev_id,
+					    const u8 *addr)
+{
+	struct ath12k_base *ab = ar->ab;
+	unsigned long time_left;
+
+	/*
+	 * On devices that confirm peer creation via the HTT peer-map event,
+	 * peer_create_done is not used - the peer-map is the exclusive signal.
+	 */
+	if (ab->hw_params->map_event_required)
+		return ath12k_wait_for_peer_map_event(ar, vdev_id, addr);
+
+	/* On devices that use WMI PEER_CREATE_CONF instead of HTT peer-map. */
+	time_left = wait_for_completion_timeout(&ar->peer_create_done, 3 * HZ);
+	if (!time_left) {
+		ath12k_warn(ar->ab,
+			    "timeout waiting for peer_create_done peer_addr:%pM\n",
+			    addr);
+		return -ETIMEDOUT;
+	}
+
+	return 0;
+}
+
 int ath12k_peer_create(struct ath12k *ar, struct ath12k_link_vif *arvif,
 		       struct ieee80211_sta *sta,
 		       struct ath12k_wmi_peer_create_arg *arg)
@@ -221,6 +246,8 @@ int ath12k_peer_create(struct ath12k *ar, struct ath12k_link_vif *arvif,
 	}
 	spin_unlock_bh(&dp->dp_lock);
 
+	reinit_completion(&ar->peer_create_done);
+
 	ret = ath12k_wmi_send_peer_create_cmd(ar, arg);
 	if (ret) {
 		ath12k_warn(ar->ab,
@@ -229,8 +256,8 @@ int ath12k_peer_create(struct ath12k *ar, struct ath12k_link_vif *arvif,
 		return ret;
 	}
 
-	ret = ath12k_wait_for_peer_created(ar, arg->vdev_id,
-					   arg->peer_addr);
+	ret = ath12k_wait_for_peer_create_done(ar, arg->vdev_id,
+					       arg->peer_addr);
 	if (ret)
 		return ret;
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hw.c b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
index 978f2e0ce7e7..05cdb8e88827 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hw.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
@@ -418,6 +418,7 @@ static const struct ath12k_hw_params ath12k_wifi7_hw_params[] = {
 		.max_radios = 1,
 		.max_htc_eps = 9,
 		.single_pdev_only = false,
+		.map_event_required = true,
 		.qmi_service_ins_id = ATH12K_QMI_WLFW_SERVICE_INS_ID_V01_QCN9274,
 		.qmi_max_chunk_size = SZ_2M,
 		.internal_sleep_clock = false,
@@ -517,6 +518,7 @@ static const struct ath12k_hw_params ath12k_wifi7_hw_params[] = {
 		.max_radios = 1,
 		.max_htc_eps = 9,
 		.single_pdev_only = true,
+		.map_event_required = true,
 		.qmi_service_ins_id = ATH12K_QMI_WLFW_SERVICE_INS_ID_V01_WCN7850,
 		.qmi_max_chunk_size = SZ_512K,
 		.internal_sleep_clock = true,
@@ -616,6 +618,7 @@ static const struct ath12k_hw_params ath12k_wifi7_hw_params[] = {
 		.max_radios = 2,
 		.max_htc_eps = 9,
 		.single_pdev_only = false,
+		.map_event_required = true,
 		.qmi_service_ins_id = ATH12K_QMI_WLFW_SERVICE_INS_ID_V01_QCN9274,
 		.qmi_max_chunk_size = SZ_2M,
 		.internal_sleep_clock = false,
@@ -713,6 +716,7 @@ static const struct ath12k_hw_params ath12k_wifi7_hw_params[] = {
 		.max_radios = 1,
 		.max_htc_eps = 9,
 		.single_pdev_only = false,
+		.map_event_required = true,
 		.qmi_service_ins_id = ATH12K_QMI_WLFW_SERVICE_INS_ID_V01_IPQ5332,
 		.qmi_max_chunk_size = SZ_2M,
 		.internal_sleep_clock = false,
@@ -806,6 +810,7 @@ static const struct ath12k_hw_params ath12k_wifi7_hw_params[] = {
 		.max_radios = 1,
 		.max_htc_eps = 9,
 		.single_pdev_only = true,
+		.map_event_required = true,
 		.qmi_service_ins_id = ATH12K_QMI_WLFW_SERVICE_INS_ID_V01_WCN7850,
 		.qmi_max_chunk_size = SZ_512K,
 		.internal_sleep_clock = true,
@@ -906,6 +911,7 @@ static const struct ath12k_hw_params ath12k_wifi7_hw_params[] = {
 		.max_radios = 1,
 		.max_htc_eps = 9,
 		.single_pdev_only = false,
+		.map_event_required = true,
 		.qmi_service_ins_id = ATH12K_QMI_WLFW_SERVICE_INS_ID_V01_IPQ5332,
 		.qmi_max_chunk_size = SZ_2M,
 		.internal_sleep_clock = false,
@@ -1000,6 +1006,7 @@ static const struct ath12k_hw_params ath12k_wifi7_hw_params[] = {
 		.max_radios = 1,
 		.max_htc_eps = 9,
 		.single_pdev_only = false,
+		.map_event_required = true,
 		.qmi_service_ins_id = ATH12K_QMI_WLFW_SERVICE_INS_ID_V01_QCN6432,
 		.qmi_max_chunk_size = SZ_2M,
 		.internal_sleep_clock = false,
diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index f41138a7c68e..76f93a4f14b1 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -155,6 +155,8 @@ static const struct ath12k_wmi_tlv_policy ath12k_wmi_tlv_policies[] = {
 		.min_len = sizeof(struct wmi_vdev_start_resp_event) },
 	[WMI_TAG_PEER_DELETE_RESP_EVENT] = {
 		.min_len = sizeof(struct wmi_peer_delete_resp_event) },
+	[WMI_TAG_PEER_CREATE_RESP_EVENT] = {
+		.min_len = sizeof(struct ath12k_wmi_peer_create_conf_event) },
 	[WMI_TAG_OFFLOAD_BCN_TX_STATUS_EVENT] = {
 		.min_len = sizeof(struct wmi_bcn_tx_status_event) },
 	[WMI_TAG_VDEV_STOPPED_EVENT] = {
@@ -7998,6 +8000,72 @@ static int ath12k_service_available_event(struct ath12k_base *ab, struct sk_buff
 	return ret;
 }
 
+static int ath12k_pull_peer_create_conf_ev(struct ath12k_base *ab,
+					   struct sk_buff *skb,
+					   struct ath12k_wmi_peer_create_conf_arg *arg)
+{
+	const struct ath12k_wmi_peer_create_conf_event *ev;
+	const void **tb;
+
+	tb = ath12k_wmi_tlv_parse(ab, skb);
+	if (IS_ERR(tb)) {
+		ath12k_warn(ab, "failed to parse peer create conf tlv\n");
+		return PTR_ERR(tb);
+	}
+
+	ev = tb[WMI_TAG_PEER_CREATE_RESP_EVENT];
+	if (!ev) {
+		ath12k_warn(ab, "failed to fetch peer create conf ev\n");
+		return -EPROTO;
+	}
+
+	arg->vdev_id = le32_to_cpu(ev->vdev_id);
+	ether_addr_copy(arg->mac_addr, ev->peer_macaddr.addr);
+	arg->status = le32_to_cpu(ev->status);
+
+	return 0;
+}
+
+static void ath12k_wmi_peer_create_conf_event(struct ath12k_base *ab,
+					      struct sk_buff *skb)
+{
+	struct ath12k_wmi_peer_create_conf_arg arg = {};
+	struct ath12k *ar;
+
+	/*
+	 * Wi-Fi 7 firmware also sends this event, but devices that rely on
+	 * the HTT peer-map as the authoritative creation signal return here
+	 * and process the peer-map instead.
+	 */
+	if (ab->hw_params->map_event_required)
+		return;
+
+	if (ath12k_pull_peer_create_conf_ev(ab, skb, &arg)) {
+		ath12k_warn(ab, "failed to extract peer create conf event\n");
+		return;
+	}
+
+	if (arg.status != ATH12K_WMI_PEER_CREATE_SUCCESS) {
+		ath12k_warn(ab, "peer %pM create failed status %d\n",
+			    arg.mac_addr, arg.status);
+		return;
+	}
+
+	rcu_read_lock();
+	ar = ath12k_mac_get_ar_by_vdev_id(ab, arg.vdev_id);
+	if (!ar) {
+		ath12k_warn(ab, "invalid vdev id in peer create conf %d\n",
+			    arg.vdev_id);
+		rcu_read_unlock();
+		return;
+	}
+
+	complete(&ar->peer_create_done);
+	rcu_read_unlock();
+
+	ath12k_dbg(ab, ATH12K_DBG_WMI, "peer create conf %pM\n", arg.mac_addr);
+}
+
 static void ath12k_peer_assoc_conf_event(struct ath12k_base *ab, struct sk_buff *skb)
 {
 	struct wmi_peer_assoc_conf_arg peer_assoc_conf = {};
@@ -10410,6 +10478,9 @@ static void ath12k_wmi_op_rx(struct ath12k_base *ab, struct sk_buff *skb)
 	case WMI_READY_EVENTID:
 		ath12k_ready_event(ab, skb);
 		break;
+	case WMI_PEER_CREATE_CONF_EVENTID:
+		ath12k_wmi_peer_create_conf_event(ab, skb);
+		break;
 	case WMI_PEER_DELETE_RESP_EVENTID:
 		ath12k_peer_delete_resp_event(ab, skb);
 		break;
diff --git a/drivers/net/wireless/ath/ath12k/wmi.h b/drivers/net/wireless/ath/ath12k/wmi.h
index 843f1d11f9c8..ab39c33ef61a 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -791,6 +791,7 @@ enum wmi_tlv_event_id {
 	WMI_PEER_RESERVED9_EVENTID,
 	WMI_PEER_RESERVED10_EVENTID,
 	WMI_PEER_OPER_MODE_CHANGE_EVENTID,
+	WMI_PEER_CREATE_CONF_EVENTID = WMI_PEER_OPER_MODE_CHANGE_EVENTID + 3,
 	WMI_MGMT_RX_EVENTID = WMI_TLV_CMD(WMI_GRP_MGMT),
 	WMI_HOST_SWBA_EVENTID,
 	WMI_TBTTOFFSET_UPDATE_EVENTID,
@@ -1998,6 +1999,7 @@ enum wmi_tlv_tag {
 	WMI_TAG_PDEV_PEER_PKTLOG_FILTER_INFO,
 	WMI_TAG_SERVICE_READY_EXT2_EVENT = 0x334,
 	WMI_TAG_FILS_DISCOVERY_TMPL_CMD = 0x344,
+	WMI_TAG_PEER_CREATE_RESP_EVENT = 0x364,
 	WMI_TAG_MAC_PHY_CAPABILITIES_EXT = 0x36F,
 	WMI_TAG_PDEV_SRG_BSS_COLOR_BITMAP_CMD = 0x37b,
 	WMI_TAG_PDEV_SRG_PARTIAL_BSSID_BITMAP_CMD,
@@ -6579,6 +6581,27 @@ int ath12k_wmi_attach(struct ath12k_base *ab);
 void ath12k_wmi_detach(struct ath12k_base *ab);
 int ath12k_wmi_vdev_create(struct ath12k *ar, u8 *macaddr,
 			   struct ath12k_wmi_vdev_create_arg *arg);
+
+enum ath12k_peer_create_conf_status {
+	ATH12K_WMI_PEER_CREATE_SUCCESS,
+	ATH12K_WMI_PEER_BSS_PEER_EXISTS,
+	ATH12K_WMI_PEER_AST_FULL,
+	ATH12K_WMI_PEER_SW_PEER_ID_INVALID,
+	ATH12K_WMI_PEER_CREATE_STATUS_MAX
+};
+
+struct ath12k_wmi_peer_create_conf_event {
+	__le32 vdev_id;
+	struct ath12k_wmi_mac_addr_params peer_macaddr;
+	__le32 status;
+} __packed;
+
+struct ath12k_wmi_peer_create_conf_arg {
+	u32 vdev_id;
+	u8 mac_addr[ETH_ALEN];
+	u32 status;
+};
+
 int ath12k_wmi_send_peer_create_cmd(struct ath12k *ar,
 				    struct ath12k_wmi_peer_create_arg *arg);
 int ath12k_wmi_vdev_set_param_cmd(struct ath12k *ar, u32 vdev_id,
-- 
2.34.1


