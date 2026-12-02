Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D63FB606A31A
	for <ath12k@archiver.kernel.org>; Wed,  2 Dec 2026 07:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TDBUtCy5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1o1dHjg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ry66AGvM4eqdL7UuNUOygnpJrWk++WSo++zr6yQPjh0=; b=TDBUtCy5QpeXZXDo2fa5cIbUna
	6cQO4lKyCYuPDqRsV0+NfLehclwuPHZoIu3y7mKo6ygMLQB+wKT4jMHH0tPjktcaBRz6k3KEcGSkT
	w99Tvbq1yDuWz8nJfaObUtLMQqqAOQcQV9ajWHtMyDqjUA7xvkFtpQ2MlyP03cv9hoGvpgiaLo4/Y
	KDAAuBjEiHgfkSMwtN7U5r2Xs6vY8G1Vr0Fd+ICCEK4QLlVVvf+7GMmL0LHwBb9bsXQsFamREZh7Q
	xEUbdNCacYMu7hMNFfP4m6zXyK1onGIQi1XiZCko5PK8oh61SNDAHFjCNKhcZRL3QVmZzc1Pw1dY+
	zHLvDQlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYexf-0000000AZ2G-0a7E;
	Wed, 02 Dec 2026 07:41:07 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYexc-0000000AZ1s-00LW
	for ath12k@lists.infradead.org;
	Wed, 02 Dec 2026 07:41:05 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f0426a65e0so71396685ad.3
        for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 23:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796197263; x=1796802063; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ry66AGvM4eqdL7UuNUOygnpJrWk++WSo++zr6yQPjh0=;
        b=a1o1dHjg31o7KsM/WY32EnNZYOKobl5ZlWIBTH4GnDu7vyWQTHZQfXPS39wGkt66Y0
         24L7mzrfwoWpvqkKacWE08Lzd06W9eBYDnj3V/lOaG/h5TAc338hM74eZ/iLEOI14peZ
         7kdKdnxfcyjTxpEWybi0kE9URnjuC3f8lVS+m3EsOMnd88ZniZ52aMYRnDCwZsYQDOFk
         ktt58RZpd2FkcxemmBFBjhPTI617poHGiD7fJt49BDS5LhWtXJZoIDjSBiNwsH68mBFf
         vZpT3LpSQ5ZsSU7SKWuFBXg1tZXzl8s8ltaKtwE/OSgM9V2pCS3FXt3tH1PDn5OkZehT
         6SxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796197263; x=1796802063;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ry66AGvM4eqdL7UuNUOygnpJrWk++WSo++zr6yQPjh0=;
        b=hMZDtTO0JhrOtVnK7rDzP/ECw7maWRIVChrWbzgkw7sTufewQCJ//BOnCq2AVDQIxo
         An5w7oBNkbJ+YdC/XzrGnC9JBTqx4j7eKSALIF0USE4Klv8nvD3f+M45Y8O8joKV5T4Y
         PxVr5cQoJDOicVcgl8kDSenVyDZE9Uv4Fi24TdH0lrTEV79iR1Bx9JehonyidZYIZaQk
         ARMdNWsy23n8/glZoOeiqHCZIbFxLF/Rq4jI34xyw1PM6ypj+82T4mOK9ChG0bCEPg/D
         lWNSFgl3p6uaD4OBIS2ONcTvZlSe2NyL2CFN274Acpd1gbXfYLo74Kg/oLhhvmwTMEmG
         yYhw==
X-Forwarded-Encrypted: i=1; AL+hErGR+2HR7ofzRMrjzupfu14NNw+WkGBX1nI15WAG6/+52VuoWQ/oR+LhzKtD8if9eyPWomXsHsg=@lists.infradead.org
X-Gm-Message-State: APuU4Z+Pf9LwdS5c469L1khxg6M20++cG2cTbq0y1aBmbR5MG5VjosiS
	iKTzuxEpZTcN+6kAvbu/qXIbLlg+TSXddCZ2EzmGwct9wLNWAHwXEZyQ
X-Gm-Gg: AZFdTZcdtJ4kXNdgvDc2hVZaBRjK8a1glJWavUbVh14gBZJNq+6TSIrOHH2srK7Pa0d
	OiIYPVQIiUc8WWoMGUHNa/8VC7vGzLIAExPDIa09PF2lyHBhV7abpX5LKTQFG2aFGDqogmV2SCZ
	FdpK/9gqzORcOgD/V56TpsOA6xDtl4vxDUmIv6XWjt7owwEi4OsUzTNHKm4uASPM74wxxeedc62
	fWG1AbFrdwg+0AKF1+WxQG7wFgEATFJ7Ef3mb8CH/CheQHn1HDzSOqvc2e2qakYTPT8KDiMuywZ
	mIYC0649VDFGCRlqtWcj7/YEEtwcLhtK0GlHHojd0Vk92Duea7Bu5fEUDP/gbRD9rT6BBP4ZAXt
	srirDv8Rvad5HRrNJu8uxN/yVeSeYzdQWYhBTTA3FODxxSVjK/NLJiJ2JDBZMcDGvl1G3YQkfdc
	/dTrY2pPH6DUgcxZwYtgdCUVPmgrckWYS1EN/MJAdsEisPYkpIQXHkP+iOuaxOmnVLL2JHqYmaS
	GCpo7N64HuXbZudTT5GL6SAx7F5/9C5mHwLXLxs92UUEdL8Qgyc8tG0h29Njf84VHtsZuHY1c9q
	thbQUq8nrF1Um1yLvFKtYaQcTMqWBCyHBgIf3CrsWimR8EIzNGNT6W6H4lgqFOl4PbRJJ82+SA=
	=
X-Received: by 2002:a17:903:2f90:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f03f2158a7mr359481995ad.34.1796197262751;
        Tue, 01 Dec 2026 23:41:02 -0800 (PST)
Received: from lenovo.localdomain (211-23-53-87.hinet-ip.hinet.net. [211.23.53.87])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c42a6sm198620915ad.23.2026.12.01.23.41.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:41:02 -0800 (PST)
From: Yu-Hsiang Tseng <asas1asas200@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Jeff Johnson <jjohnson@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Yu-Hsiang Tseng <asas1asas200@gmail.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	ath12k@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH ath-next] wifi: ath12k: hold RCU read lock when dumping vdev and beacon fw stats
Date: Wed,  2 Dec 2026 15:40:58 +0800
Message-ID: <20261202074058.87337-1-asas1asas200@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_234104_040081_AC9695A1 
X-CRM114-Status: GOOD (  13.27  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 4498664e2d58 ("wifi: ath12k: use lockdep_assert_in_rcu_read_lock()
for RCU assertions") changed the assertion in ath12k_mac_get_arvif() from
WARN_ON(!rcu_read_lock_any_held()) to lockdep_assert_in_rcu_read_lock().
The old check was also satisfied by any non-preemptible context, the new
one only by rcu_read_lock().

ath12k_wmi_fw_vdev_stats_dump() and ath12k_wmi_fw_bcn_stats_dump() call
ath12k_mac_get_arvif() from the debugfs fw_stats open handlers with the
wiphy lock and ar->data_lock (spin_lock_bh()) held, but without
rcu_read_lock(). On a !PREEMPT_RT kernel with CONFIG_PROVE_RCU=y, opening
fw_stats/vdev_stats or fw_stats/beacon_stats is therefore expected to
trigger the WARN_ON_ONCE() in ath12k_mac_get_arvif(). PREEMPT_RT is not
affected, because spin_lock_bh() takes rcu_read_lock() there.

The warning is a false positive: link vifs are only torn down under the
wiphy lock, which both paths hold. Take the RCU read lock in the two
helpers anyway, as ath12k_mac_get_arvif() documents and as all its other
callers do.

The two callers were found by code inspection, following up on an
automated review of the above commit [1]. An AI coding assistant was
used for the analysis and to draft this patch and changelog.

Compile tested only.

Fixes: 4498664e2d58 ("wifi: ath12k: use lockdep_assert_in_rcu_read_lock() for RCU assertions")
Link: https://sashiko.dev/#/patchset/20260422180814.1938317-1-asas1asas200%40gmail.com [1]
Signed-off-by: Yu-Hsiang Tseng <asas1asas200@gmail.com>
---
I don't have access to the WCN7850 machine at the moment, so the splat
itself is not reproduced; the analysis is from reading the code. I'd
appreciate it if someone with hardware and a PROVE_RCU kernel could
confirm.

The review in [1] also claims a use-after-free in the fw stats RX path
on PREEMPT_RT. I don't think that one is real:
ath12k_wmi_tlv_fw_stats_data_parse() takes rcu_read_lock() around its
use of the arvif.

Build tested on x86_64 with CONFIG_PROVE_LOCKING=y and
CONFIG_ATH12K_DEBUGFS=y, W=1, no new warnings.

 drivers/net/wireless/ath/ath12k/wmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index f41138a7c6..942a3a6cf0 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -8038,6 +8038,8 @@ ath12k_wmi_fw_vdev_stats_dump(struct ath12k *ar,
 	u8 *vif_macaddr;
 	int i;
 
+	guard(rcu)();
+
 	len += scnprintf(buf + len, buf_len - len, "\n");
 	len += scnprintf(buf + len, buf_len - len, "%30s\n",
 			 "ath12k VDEV stats");
@@ -8116,6 +8118,8 @@ ath12k_wmi_fw_bcn_stats_dump(struct ath12k *ar,
 	u32 len = *length;
 	size_t num_bcn;
 
+	guard(rcu)();
+
 	num_bcn = list_count_nodes(&fw_stats->bcn);
 
 	len += scnprintf(buf + len, buf_len - len, "\n");

base-commit: 92adc530e9b0c1f680a3b78326e069b55ccf2029
-- 
2.56.0


