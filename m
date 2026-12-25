Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F59606A690
	for <ath12k@archiver.kernel.org>; Fri, 25 Dec 2026 04:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D0cGHoqR;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e0tfrRb0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bG9izP1/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=G2D0imelfjgjj9j6dGNqhUpVYaF4w+Z1EomJr5E/QYo=; b=D0cGHoqRkRKAINad1Nl1h8BZ+e
	q9OND7lZFLm/9ryUXXu0fvRulxq8jgu1tdXuR2xedjEKBECAhsGbJFNnlVdz4e3WNvr7tD1jBJeLI
	sROr0RSxTrVCDRVnPZ5Qky1l8zzqS2I5xOGRTMzYd4MGqp15cE28lvjxLKbDwMCJjk6CpMKq/e2j0
	3j7WjgYEHEnBi2FJXrX9RiWdD2zHDnNPGNuJ6uGXJG02abodMt2O37+F0/H1ba1Q+XqSTwgDY5BVL
	POmU3ON2A62zVNsxoZ7a43g4/QvJSEMZJ4ERbUp1RKNBAHTk2IMYG+u8QzN7sS/MD6+6Dlwl/894I
	dx6s/wqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgx3N-0000000Fytw-0nT9;
	Fri, 25 Dec 2026 04:37:17 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgx3K-0000000Fyt2-0iHT
	for ath12k@lists.infradead.org;
	Fri, 25 Dec 2026 04:37:16 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP418pM2452905
	for <ath12k@lists.infradead.org>; Fri, 25 Dec 2026 04:37:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=G2D0imelfjgjj9j6dGNqhUpVYaF4w+Z1Eom
	Jr5E/QYo=; b=e0tfrRb05/NSD+/tjfpg+BLVQ7S09VLQT1InqKduVZkDCE677CP
	6VHlG1NgFvEsmMr0zMLmt4EHw3ZekyOclUWHpfGAe2P9B/AqWorm8RIByhTFyZd3
	A+JJDiAth5nJfx9yIcPkDjZ08v/QvIlSQD3s6CI4z5UKs80Tegyin+eVxUqFn3h1
	kzDONWuUbAtUeRkeG5NI7eXRi28Jn42t8EZU9e+cBKbCxuv6+Ya1Y8+HqDl5dH/m
	ZHxGTKfSi79w9icrquWxyA3L1Ttxs4vWfEyLOHA12XwHCt4mtYMjAV/5qAd+zoTc
	BkwMB++0XaROKiQOGuFAru3JgTmgkDFvUyQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js9g00wf9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 25 Dec 2026 04:37:11 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1a8a7930cso2100144a12.2
        for <ath12k@lists.infradead.org>; Thu, 24 Dec 2026 20:37:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798173431; x=1798778231; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G2D0imelfjgjj9j6dGNqhUpVYaF4w+Z1EomJr5E/QYo=;
        b=bG9izP1/kx5K4HGvSe28pnGp0CoQR6bMDEs7m+ojjobaanbP5UVheUdvHCodsqTKRY
         AZH8wiJUen6SqirfLjKSheD7hFKTPKqtXeycjJXTH9NgITIhQTPrPz7WHzXUPpoirqey
         weQWBUGobGihoYEiy+JctO0tb4rcJDVE301hmT9AQRx2S7YrQpPxqadiKRpYL12ay4sW
         hWDdGq7MAykauvRQ8Sj1iNxuEd9LbDTXxvzeWfbyxwtM9eIBn0iOrtWNTvmW5Sc3fKqW
         VEB9hR1cotNTgor9FqcqWLtsPZ1gT7ZcNmF8D4F74OnAMK2KFf8A1uEEvgeHrgnsv3Vr
         60EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173431; x=1798778231;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G2D0imelfjgjj9j6dGNqhUpVYaF4w+Z1EomJr5E/QYo=;
        b=V6vHWr7rsSay10yrfHVqAE1NW6kwEgTgvm7say1278W50bXXZUzCPXuKSD2NqMG5ww
         0GLXwWfaRxkJo3coFYDVKnR0/cTk4/1kgl19rMLC6pyBwbAPEHKqmdbPzPYjXkjc4D/s
         ayXgCrnV3zNI+v5EbjxTNVx1bzSJsSg6zpyZfMmHYpZyNVOanoVGnhQxVHltYBZuwPOK
         A8OVrd73vUh3Vx/5vgFiCf29ffQVfkq7HP77W89CfpTUA7MLG+5BBB6ZmrX7rTGSP/f2
         IHtgSrJS7OrtSX9c1515Ad0pAUYp83lmovrFzTCO1RBmZva59PHt30TXVxeejQfyRlkr
         0uxg==
X-Gm-Message-State: AB4q+uG0zOoZWP2f3qh10/KJRU+rNuD/XhHJsotqhxx/0vksTnHsuvoh
	GlZ94x3GLuCu7oKY7hkirDo6f20c0wRFFsr7zEJLXvdAhIOKE2cs3Sc96rL5D7aeId3bKcLeJfn
	uKFRbXLBK/bgKsVrPHeroUyLHniPkTfW2wK+cMivM55s3fAUb2JtVUjm1RJRHlJtu
X-Gm-Gg: AZFdTZcTUGkl+8D7R1+veIRI7cAYQ40u7hKWlmsB5hk0yrGdkEJA22bBR/1ebvtR5uK
	LZ2JevoDmpLjnTkNFlKdMSqrXS150iVeihRznGbD0nPm+cU3HmDYU7D4jpVt3okv5+6YwKMk2SI
	uzGgrJW/Q7bO8NjO4UCI8GOOAAfMaAG//h3cIhMxPn6jQA1vWSJavyTQkoS3uGAY4PLcReiH3yS
	lPdp/q2cxrTqSSxOF7fS1Ag8hLdMCl+3xjIs+iH9hI0Ava18Bf+GGAIM4wcjiV1GF3DWQ3MpmxU
	+YJG6J2qF8PdTdKbYYHaKxfkysm3Nf+NCfRUhMw7UCCjkYwnQ7YDBww6DDxnQrY/n3w2J2BSWCq
	0ZQLsJy8UbjhmKuwSayukzPxusYKLLnZxC/7YWZENYKOiLMqcR27eVYWCTzR8YXCVGSi86qXEXc
	3b1fu/qS9DcwPgmPA10u6DxqmKHcV8yD5+SxEP0X2PWw==
X-Received: by 2002:a05:6a21:32a0:b0:42f:cdd0:a000 with SMTP id adf61e73a8af0-430dc83fc61mr11059158637.19.1798173430714;
        Thu, 24 Dec 2026 20:37:10 -0800 (PST)
X-Received: by 2002:a05:6a21:32a0:b0:42f:cdd0:a000 with SMTP id adf61e73a8af0-430dc83fc61mr11059141637.19.1798173430177;
        Thu, 24 Dec 2026 20:37:10 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457d9a571sm4382275a12.24.2026.12.24.20.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:37:09 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v4 0/7] wifi: ath12k: fix MLO active-links handling
Date: Fri, 25 Dec 2026 12:36:57 +0800
Message-Id: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfXzxL5xWmsw4wr
 g7cMvTN/eljwf85ReUt+oP+He5VwBH2Q6tiZlLeEumMVBSHMKgpp9cPJjMPHpFdTy5YL2SByBJq
 Jcec1pqwpmnQlAmqczLRbZhs+BDsM7A2XOl1s2ae3At5axm8AeCfq0gMcjbp2FguvU+gVyIV3+H
 73W1kcFrrdK3hnt3nchSZ4F7Lcg9me+T5lLltgUTPLs002wlIDIW7ijz1a+lChk18LqwJ909QiN
 B3y8J0E3F1QqpH3+YmMkq/c5hXNIcFu4D5gYrOaRR8eX+J94GEfqdDe6iwNdwEE5aPG4lgGTmom
 dBHMLieaVrj3ks9AjHNKWUh/89yq5Jz5FGuztW30Chjg3p8+lqjr7VaoV6WPaQgDP4l9hPKstE+
 /OXNH2b9QoA3fSz0iJbcc4E4lk24HtXdgrb0WkaKLBZZiDbSixZb/qJLIiVkyi70hJ1i1f//RBG
 T351r7G6IqRMqqUg23g==
X-Proofpoint-GUID: 3gVRxYdCxbTk-eo6tb2GmjRN3stXc-07
X-Proofpoint-ORIG-GUID: 3gVRxYdCxbTk-eo6tb2GmjRN3stXc-07
X-Authority-Analysis: v=2.4 cv=E7ZYNqdl c=1 sm=1 tr=0 ts=6b2df2f7 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=fkgzQuIk9O01Wrf_ePYA:9
 a=e532BspN-N3sN62R:21 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX1i3uIlcGJssI
 KF9qfwuPsGsR7zhle2m6QOfWEQYoAtx8kxXakA7BSIqCZ/9LmqP6Bjm9yo7xwIfxieBOb4o8qPr
 qG1YYiEFjgfpK4S2KDjXF9CC/a24SSE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_203715_175057_4139AD93 
X-CRM114-Status: GOOD (  23.08  )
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mac80211 calls drv_change_vif_links() and drv_change_sta_links() for
both valid-links and active-links changes. ath12k does not distinguish
between the two, causing WARN_ON/incorrect teardown in change_vif_links(),
inconsistent vdev state in the chanctx callbacks, and silent
firmware miss in change_sta_links().

This series derives link object lifetime from vif->valid_links and
sta->valid_links, which mac80211 updates before calling the driver,
instead of from the active-links sets. A STA link vdev keeps running when
its link is deactivated. A STA also keeps the link vif of a link removed
by ML reconfiguration until disconnect, as firmware does not support
deleting the vdev of a single link while the ML association is up. The
active/inactive link state is programmed to firmware with
WMI_MLO_LINK_SET_ACTIVE_CMDID, sent to each device that holds vdevs of
the STA, and only when it differs from the state last programmed.

Patch 1 adds WMI infrastructure: the response event struct,
WMI_TAG_MLO_LINK_SET_ACTIVE_RESP_EVENT tag, and the event handler
registered in ath12k_wmi_op_rx(). The handler only parses and logs
the event at this point; delivery to the waiter is wired up in patch 7.

Patch 2 sets CTRL_F_OVERWRITE_FORCE_ACTIVE_BITMAP and
CTRL_F_OVERWRITE_FORCE_INACTIVE_BITMAP for FORCE_ACTIVE_INACTIVE, so that
firmware replaces the force bitmaps instead of accumulating them. It also
copies the AP MLD address into the command, and fixes the
CRTL_F_DYNC_FORCE_LINK_NUM typo.

Patch 3 fixes ath12k_mac_op_change_vif_links() so that link vif lifetime
follows vif->valid_links. A link that is only deactivated keeps its link
vif. For a STA, a link removed from valid_links keeps its link vif as
well: ML reconfiguration deactivates the link first, so the removal is
not reported to the driver. A disconnect (valid_links == 0) removes all
remaining link vifs. Links that are not in vif->valid_links have no
bss_conf and are skipped in the change_chanctx iterators.

Patch 4 makes ath12k_mac_get_vif_up() skip links without a channel
context. A deactivated link keeps its vdev up in firmware but has
released its channel context, so it must not be used to derive the
target pdev. The WARN_ON() in ath12k_mac_get_target_pdev_id_from_vif()
is kept.

Patch 5 stops clearing is_started for a STA vdev in
unassign_vif_chanctx(). The vdev is not stopped there, so the flag now
keeps matching the firmware state. assign_vif_chanctx() then compares the
new channel with started_chandef: if it is unchanged nothing is done.
Otherwise the vdev is restarted on the new channel, or stopped and started
if it is not up. Station removal clears is_started once the STA vdev has
been stopped, so that a reconnect on targets with vdev_start_delay starts
the vdev again.

Patch 6 fixes the bounds checks in ath12k_mac_mlo_sta_set_link_active().
The vdev_bitmap and inactive_vdev_bitmap arrays are sized by
WMI_MLO_VDEV_BITMAP_SZ, but the checks compared against
WMI_MLO_LINK_NUM_SZ. Both are 2 today, so there is no functional change.
The checks now use the constant of the array they guard.

Patch 7 makes ath12k_mac_op_change_sta_links() create link STAs for
sta->valid_links that are not yet in links_map. Link STA removal is
still left to STA removal, as firmware does not support it. Once the STA
is authorized, a link holding a channel context is active, and a link
with a link STA and link vif but no channel context is inactive. Links
that are no longer in vif->valid_links are left out. The result is
compared with ahvif->fw_active_links and ahvif->fw_inactive_links, and
WMI_MLO_LINK_SET_ACTIVE_CMDID is sent only when it differs. It is sent
to each device that holds vdevs of the STA, with that device's links,
and the driver waits for each device's response, except in the
INACTIVE_LINK_NUM case, which is sent without waiting. Before anything
is sent, all devices are checked. If a device holds some of the STA's
links but none of them is active, firmware cannot deactivate all links
of a device, so the update is skipped without sending any command to
any device, and the cached state is left unchanged. If the device
crashes while a request is pending,
ath12k_core_pre_reconfigure_recovery() releases the waiter before it
takes the wiphy lock.

Patch 7 depends on patches 1, 2, 3 and 5: it needs the response event
from patch 1, the ap_mld_addr argument from patch 2, link vifs that
survive deactivation from patch 3, and a STA link vdev that stays
started across deactivation from patch 5. Patches 1-6 each apply to the
base on their own, and the whole series applies in order.

Changes in v4:
 - Patch 5: rebased onto the latest ath-next, resolving a conflict with
   "wifi: ath12k: don't count a vdev restart as a started vdev". That
   commit makes ath12k_mac_vdev_start_restart() skip num_started_vdevs++
   on a restart, so the context of the is_started change was adjusted.
   No functional change.
 - Patch 7: rebased onto the latest ath-next, resolving a conflict with
   "wifi: ath12k: Introduce ml_ready flag for ML peer ID registration
   tracking". ath12k_mac_op_change_sta_links() now checks
   !ahsta->ml_ready instead of ahsta->ml_peer_id ==
   ATH12K_MLO_PEER_ID_INVALID. No functional change.
 - Patches 1-4, 6: no changes, rebased onto the latest ath-next.

Changes in v3:
 - Patch 3: for a STA, keep the link vifs of links removed from
   vif->valid_links until disconnect. ML reconfiguration deactivates a
   link before it removes it from valid_links, so the removal is not
   reported through change_vif_links(). v2 removed the stale link vif
   on a later, unrelated active-link change, deleting the vdev of a
   single link while the ML association was up. Also skip links not in
   vif->valid_links in the change_chanctx iterators, and correct the
   commit message: old_links/new_links are the active links also for a
   valid-links change.
 - Patch 7: leave links that are not in vif->valid_links out of
   ath12k_mac_mlo_sta_sync_active_links(). A removed link has no
   channel context and was counted as inactive, which could make the
   sync skip the update.
 - Patches 1, 2, 4-6: no changes, rebased onto the latest ath-next.

Changes in v2:
 - Patch 7: in ath12k_mac_mlo_sta_sync_active_links(), check all devices
   before sending any command. If a device would be left with no active
   link, skip the whole update, log it, and return 0 instead of failing
   with -EOPNOTSUPP. v1 checked each device while sending, so devices
   handled before the failing one had already been programmed, but the
   cached state was not updated.
 - Patches 1-6: no code changes, rebased onto the latest ath-next.

Miaoqing Pan (7):
  wifi: ath12k: add WMI response handling for MLO link set active
    command
  wifi: ath12k: send overwrite flags and AP MLD addr in MLO link set
    active
  wifi: ath12k: fix ath12k_mac_op_change_vif_links() for active-link
    updates
  wifi: ath12k: skip links without channel context in
    ath12k_mac_get_vif_up()
  wifi: ath12k: restart STA link vdev on chanctx assign if channel
    changed
  wifi: ath12k: use WMI_MLO_VDEV_BITMAP_SZ for vdev bitmap bounds check
  wifi: ath12k: handle MLO active link updates

 drivers/net/wireless/ath/ath12k/core.c |  15 +
 drivers/net/wireless/ath/ath12k/core.h |  25 ++
 drivers/net/wireless/ath/ath12k/mac.c  | 362 ++++++++++++++++++++++---
 drivers/net/wireless/ath/ath12k/wmi.c  |  54 +++-
 drivers/net/wireless/ath/ath12k/wmi.h  |  11 +-
 5 files changed, 432 insertions(+), 35 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.34.1


