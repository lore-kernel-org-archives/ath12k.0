Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F167606A32A
	for <ath12k@archiver.kernel.org>; Wed,  2 Dec 2026 07:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ypZ93uHA;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EyotP73A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YNrjITJ8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bZa0CiG9gTr0wJAy14yef9q2+qqh3/NRE/JOfgYCcK8=; b=ypZ93uHAVdTGutLjSpa/Yw59RM
	YoOjK16k9GsZ4OP51iGolFRPEk3I9TTe7zfSmU/OssnkxKEqcNjJfyL430dz9pQaI37ZFHaHUYZpb
	1wEssp3R3sD45uvPs4Vblt0ki+Afxo8LYQ14oB6op95m4LAd0Id5a96/mRS5yzeXdcX12Ab0Ggr1t
	8yZ64ALOoqeBgpkzgiWS1EhadmZHZaagvKwPg6/HPnXl38cigDFtAc4InbuBaPN4NfEGDDrGMDL+m
	wboLK05zusYni24lNRiQpaTotuOZhR/GRoIGGdcdsGXd758stCWSnBlhSxteQ3fLJqWC7y6aSdNTb
	9QzQ0JGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfF3-0000000Aaps-1JFd;
	Wed, 02 Dec 2026 07:59:05 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfEz-0000000AaoP-2XnS
	for ath12k@lists.infradead.org;
	Wed, 02 Dec 2026 07:59:03 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p21C3576110
	for <ath12k@lists.infradead.org>; Wed, 2 Dec 2026 07:59:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=bZa0CiG9gTr0wJAy14yef9q2+qqh3/NRE/J
	OfgYCcK8=; b=EyotP73AlI4WBrKE9hZ9QmGmTuXzh4zYIVcFozOtz43KTBH51l7
	5Sd7IhpHlYmLUbTV8wNfmVa8P7NFRKmcgO0fSI+pafl2RY0Qtne363Qox8Ttg276
	m7fpS3VbeoeRUXMuZI5LFlElRuNtG36xPMK+Jm9N76sXvWmoDFWRom5udrlp4/fa
	av/VR2bRm3RglghBtObvk2bPaG1IWk4h3vOD+r21VurSW3m8El8qxKqpu08WSjLt
	68PRjHFEeXIInC87ELUiqdceaCz+GFNlrWHfI546Pz2+9Jgh2MlEBK1ptKPgmzZk
	bqcRvDZVSWo8NvQNBCTK3bMmQhoLbjiki1w==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj2tcx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 07:59:00 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdea3a64d1bso6898261a12.1
        for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 23:59:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796198340; x=1796803140; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bZa0CiG9gTr0wJAy14yef9q2+qqh3/NRE/JOfgYCcK8=;
        b=YNrjITJ8ty9391vaq532gTLr1MtFfhBsSfOM0pyiBOfthMUl0YTvV4QUsvatlUVeIp
         Yfpy2in1+yr4GAHZ84Lk99oTHQk6f0uZENnbwf42jJ+K+NHZ/zwwf9NUahZ90WY1ouIR
         I71a7LCRCXVtAuhY8Tdbh4cSLk/Q2vZOKDD4EP9mJuMDl30U8Zyls0GJc4urawVEFbEZ
         lKxqt80iIOqKJIKjsZizl3qc/wL8W1y+L4JiWTmd4XjK9xUloAr+/HEf+nWI1gbLsffg
         MVzYbPy1WBGeqXl5+AM6lMp4BEXleDqWYosOHKd1mCvaAG/zYX2UL77f1uw28GZVAy+H
         wyfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198340; x=1796803140;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bZa0CiG9gTr0wJAy14yef9q2+qqh3/NRE/JOfgYCcK8=;
        b=KVm70BaUEn40WQuLzvAhkeDjliW+Z1DdF1AvvQajCcS85Q1Ng71UtIpcnfeoZ4gTou
         8pDY6TnT9y8pFpb3v9Vbwk7eX3RlYPe2yz4oeP5TFRS19e/Mo/lAfI2m7n4WUMq2Gymv
         BMj5TAyN7n1wdRamM/smnLQL8YJAbd5ScXmi44u2+dXGXK88GJgO7Ll0UDJ1sqUSgPRu
         bv/5OLhSicZ8lDKwYvHkD/mfsIfrCUEyLNg/J0FYPopPvu+g6iN6xaQCSA6JlcehkHZ0
         olVS4gemTy9EnvE/jE5bru7KKa0KfOSA2pt7qGN0Iu0Q2OKu/0++W4LIBCX9Vy4UUAfJ
         nuLg==
X-Gm-Message-State: APuU4Z9wKwhGPc9nQZnbro1y6Wy35HNjzChnzw00wsUcF9uQigljKUj0
	r2suAm4hyWBUGH6E85W64WkmyYP8gV0wUnYZER2MGjAKlMvt+63nebWHVvNWQjivvXDlSSdnSHr
	88Mzznv6VKdyurOWgHkc6+a7wzz1+AVpn0a/ePgo95RpLZH7NVNz6BPu5co5EjQch
X-Gm-Gg: AZFdTZfk5+TD6LvtfOtLiHNkG7TTT6TiCHR6nAgiV/XgaqcOY7omw1EuvdzYs77IVhL
	BxxvwdZMyqAGL5IfbEhEKRaWCFU/wMX1cKSwiXp8DkUbvGkfd/ssXN+pwvadytVrgdGpwismPcT
	rq9raLJP+z+HVNnSINSbYWfYpiQEJC4zh4Utqa7kcYGtC5O0sZBCWqy0IfG8bbSvXtbvsUXfw5G
	iun/HBh++KGF90/gKPBv6uny2oRRe5CwPr3FtTfQhqw2g6vXaeOGKY/29iIkNIinzzRTpc8Kw0J
	YFu7wSTHcjfZr+AQlo6OBFiHOzKcCioCjTbiEkrfQapcZjfthNykmkDKlAX5rSaUSHK/rvmPsgV
	rguQnao+QFXABYjYD+8oQQHkLpvy/pTjtzCgmQggCTyODyxxR5NHC5xFuzA4tWBmW2+MJn/prgS
	RCUxXk0YqVol4EO6hS4IoM76Sak0LnLC0=
X-Received: by 2002:a05:6a21:170f:b0:3e2:5624:6938 with SMTP id adf61e73a8af0-4014c34f664mr45038140637.42.1796198340063;
        Tue, 01 Dec 2026 23:59:00 -0800 (PST)
X-Received: by 2002:a05:6a21:170f:b0:3e2:5624:6938 with SMTP id adf61e73a8af0-4014c34f664mr45038126637.42.1796198339606;
        Tue, 01 Dec 2026 23:58:59 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde9bb05981sm15810382a12.26.2026.12.01.23.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:58:59 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v3 0/7] wifi: ath12k: fix MLO active-links handling
Date: Wed,  2 Dec 2026 15:58:47 +0800
Message-Id: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fcfc4 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=5UYtzITceXm5FbEoGMEA:9
 a=e532BspN-N3sN62R:21 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: 5ITpM5k8FMF8NYvkA8ghy9Z0Mokj6F6C
X-Proofpoint-ORIG-GUID: 5ITpM5k8FMF8NYvkA8ghy9Z0Mokj6F6C
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfXz1k81m7u17l9
 PI9jZ/q7IuvQ0DE0zU3Ci01pldvUBrZVT/ruE8+NCsjQI4I34UxIgOMmKUnVkcKrx3vt/X92FOG
 lvTRl4/zFzANps4eF/44RaFqIkEQ+50=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX8pZBfXQ17bdQ
 jy6kMCi3ykz+9nYnRFbHwFmjtYVpAJpJubaJu2QRll4gFrgTp825pC1RAbLrzUpV8oDR414vKmi
 IzL94h85L4qMg1zbIdUbfpsdC65n8hrDc5BG+IA3ujVLmFAhi+K1izLQdK6ajxqxOwBrhu/3zmW
 DKWIWpL/uObC4Mvp5YZhhN0FwskYk9UECVDs2zoCYbKCcx3NUmTvpl+/gt8qXHGDNW5lBx8+u6i
 JZm5k5KtGX6Ts1RJCkdva+/Be9zmSx9e5YNXqItrR3qSnBjj200gGR47sr8CzxvIN7MXVfDqCp5
 vlJJTgFdhC7avVYznC81GvZJ8JnVqt2hOQ32um0bIXuBSOKpf1Cn/xXYWzvpCAOVHKV6gkjUDf0
 u6O2/aPbkTnliG8Xnv9tc36P2t89CChfM+HYsLKoI6UgB8MLiuisOqrLppYIJb8bWCxq2gP9cpc
 nf1ckxbvCwew+Bni4Ag==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020031
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_235901_669663_0C3E8084 
X-CRM114-Status: GOOD (  23.94  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


base-commit: 92adc530e9b0c1f680a3b78326e069b55ccf2029
-- 
2.34.1


