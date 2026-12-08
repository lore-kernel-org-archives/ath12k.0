Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61338606A31D
	for <ath12k@archiver.kernel.org>; Tue,  8 Dec 2026 12:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ts39G9r5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HRConLJ9Hbokt2GlVH6kUlUSZr6rKCtzgMBaLr5mN/M=; b=ts39G9r5wyTa4tWHHGRY4UpS0Q
	NdeZT3CMMH29hvzN+zyZkwYaedJ9q+Jser/wB+yvOWyPsn2ab19RYZrKHz24xFb6X8u0Fq8rIaKyJ
	aY4+goleLv6VYgbKDCWBJBavaP7pWMCjPbGgexI7mUIYwT7w//wI9Hhb1lNpzQnyaHmgnuw4Cu+kG
	sOSVg07tdlhTpWZVqXf2xeZ9ocob6hZEX1Uuj5lL2oUftGIctGkdmyOi4h586sdjg7O+hZJ5Gk5oC
	o7M9oO2uSOozhrTsOSA53IqiS3m0Jpm7Be81iwHrCDw+Ps/fF/DZPAY++WQItvqZC9FULGKmRDkKq
	ffMoU4tA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaufX-000000090cx-1eVy;
	Tue, 08 Dec 2026 12:51:43 +0000
Received: from mail-ot1-f42.google.com ([209.85.210.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaufU-000000090ZS-0ne4
	for ath12k@lists.infradead.org;
	Tue, 08 Dec 2026 12:51:42 +0000
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-862df509ccbso2715335a34.2
        for <ath12k@lists.infradead.org>; Tue, 08 Dec 2026 04:51:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734294; x=1797339094;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HRConLJ9Hbokt2GlVH6kUlUSZr6rKCtzgMBaLr5mN/M=;
        b=RcpsXS+Kd80Q6b8jkCOTsUU+y5+kIwQln6ZYMelO5zh/QDTgBTsvgL9SEbyeTiOTn8
         bDhUUDXj4f0GK0dWuCX1B7bESqo58GwEcutj9bWKkNW8P8gYR2CuBBWcsEOTWYEPWX21
         VCjQsGPcsPHL291i7SD964xWwbmOopj1fTGXpqH9s2sRYvbUCa9Jt7kyrR+1Q6Ig9308
         hyilRM8iqbsTVgkLzJA8+08LBDsPbENkiXKr8i3k7cHigOtcifG3V6vp83zB0EIcYk3c
         2UGspMSEST8fjKITtxnccUj5h0vX4RVVP+ixQMOrcfOnAdlWQnfb/9h5yegbla0jHZ8c
         z9kw==
X-Gm-Message-State: APuU4Z9wb0e9EI/xXPS5E9/hRHruz8ApvCm4rvGx0zGxZkOvlUaARfpw
	/KYCMYddY7VEqQePAPy0jlprGbokVahTwTM2epRIC7i+xceiauJU6f3QHibrBv+YR4I=
X-Gm-Gg: AZFdTZcE/qwP8RS2zbn7ClusgGC2AHuQanZg2rn9IcybM0F4VI8PBvKiMQQe8oTCJc7
	AhZa+2I0AXkue6YHsqun5hQ9qrr759MsqFbZX0XPrYdMXlZzwMtvtzXnCNBohdKp/AOVOQPCsKh
	NVWK6P4r7zuns3f1CPMf1ZlecArb0qKBOu/7+E1vBLl5a9ftQ9f5mTnHxOKO7UzPLNeqnjLUlRh
	L6sj+u/F61dX0QpJ/grTsKnsX4++3mTz7owMSpfTkGaOhnwetjJSQGZU0PNpr1sH0WR4niRYfUf
	9hEkr19+/3fx84vUlQwEGYU9yNjZOZN0WfvmdXpZzMF9zroPREyoYCdUWRZTGxhjnQQ4SUwAZI7
	8A2Z2l4hqJYSdRqpo2L8Op56kCxxbi2H/OpRsXSAnrTGZs2BlfbK5+nUZ1etqwKjXp7CG7s4GXL
	cTTflUz2TO4nBUh2AQ4pUh44y67l7majQo0UuBDOWJ7fRJw4GCk8bleOa+GMUdVGyv0Wwl+i+ac
	Lptk3SMXXn3pQBtpiugkZ2zmicBK78BQj7NOhnJnet9iZ9Oq2wfXcGr1P/fi7wYOlLxwjTMT9LP
	aiU8PtAX+tNSKWA8VjwGnE8mwcLktIFaRTSsQrf/mVQt0S9YmjF5UDy3Lz0PLw8yfHvGiCmF/UI
	pBHy2sS+cZtJXoVrAQ1u2+Wn44d42rf+deLQFxgcfOeg9y0BNR9eCtEr8+1mCNgBlFA==
X-Received: by 2002:a05:6830:4422:b0:863:161f:266b with SMTP id 46e09a7af769-863f89cfb05mr13572174a34.6.1796734294661;
        Tue, 08 Dec 2026 04:51:34 -0800 (PST)
Received: from pliny.home.devrandom.net ([2600:6c4a:6b00:2a30:3b38:38d7:e028:75b3])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fbe50sm12858155a34.12.2026.12.08.04.51.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:51:33 -0800 (PST)
From: Uriah Welcome <uriah@uriah.dev>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Max Honcharov <max@honcharov.dev>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Uriah Welcome <uriah@uriah.dev>
Subject: [PATCH] wifi: ath12k: set cmd->scan_priority in ath12k_wmi_send_scan_start_cmd()
Date: Tue,  8 Dec 2026 07:51:30 -0500
Message-ID: <20261208125130.274961-1-uriah@uriah.dev>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_045140_751586_1B45B9A4 
X-CRM114-Status: UNSURE (   7.05  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 591de41d7008 ("wifi: ath12k: add 11d scan offload support")
updated arg->scan_priority in ath12k_wmi_send_scan_start_cmd() so that
host hardware scans use WMI_SCAN_PRIORITY_MEDIUM when 11d scan is
running, preventing the firmware's MEDIUM-priority 11d scan from
preempting or canceling the host scan.

However, that commit accidentally removed the assignment to
cmd->scan_priority. Because ath12k_wmi_alloc_skb() zero-initializes the
WMI command buffer, cmd->scan_priority is always sent as 0
(WMI_SCAN_PRIORITY_VERY_LOW).

As a result, when ath12k_mac_initiate_hw_scan() triggers a host scan and
immediately calls ath12k_mac_11d_scan_start(), the firmware's 11d scan
preempts the host scan and delays even single-channel quick scans (such
as iwd's autoconnect_quick) by ~7 seconds on boot, resume, and after
disconnect.

Restore the assignment of cmd->scan_priority from arg->scan_priority.

With this fix on WCN7850 hw2.0 PCI (Microsoft Surface Laptop 7,
firmware WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3,
iwd 3.12), post-resume autoconnect_quick scan time drops from ~7.58 s to
~0.42 s and PM suspend exit to Wi-Fi connected drops from ~7.94 s to
~0.70 s.

Fixes: 591de41d7008 ("wifi: ath12k: add 11d scan offload support")
Tested-by: Uriah Welcome <uriah@uriah.dev>
Signed-off-by: Uriah Welcome <uriah@uriah.dev>
---
 drivers/net/wireless/ath/ath12k/wmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index b0610ce7d..5c79b8e33 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -2704,6 +2704,7 @@ int ath12k_wmi_send_scan_start_cmd(struct ath12k *ar,
 		arg->scan_priority = WMI_SCAN_PRIORITY_MEDIUM;
 	else
 		arg->scan_priority = WMI_SCAN_PRIORITY_LOW;
+	cmd->scan_priority = cpu_to_le32(arg->scan_priority);
 	cmd->notify_scan_events = cpu_to_le32(arg->notify_scan_events);
 
 	ath12k_wmi_copy_scan_event_cntrl_flags(cmd, arg);
-- 
2.47.0

