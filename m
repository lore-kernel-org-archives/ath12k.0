Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12D1606A32D
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 06:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nMXxlcvp;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=RHqF/xFK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=91QvSos4VAetDZuMpHXrTnXFj4AYBXrGx2wZ1jEwC54=; b=nMXxlcvprf/XL3
	TFgd3IlJY/drSoS5qqjVNpKQsTli38fTDZPCCebFkBEXl0VV3kTaugqdv6OzJ93X951Ou1Idj5G4X
	La7gQvcrnW8EX0iwDIkkj9huGPK6P0yM2bqNx9qla07U9jFiwtzVhKgwyL4hs2RkVAY5In/D0hMHf
	qycg0mX3k+WPl7aBbLPJHBDdmuVNTcpx9lOsfYz4zXTiHKmSYkWzCbCdSSaM66ryQiqW0l7RrAYYO
	RStt4Bfe/KQRz30HV6w/RyzWuYB7jtQdkr4DZjYeO3usz1Xmq97LyMdwiOobY8oUMPiZxGovz6mfJ
	YEafwa41yxSMcLF27p+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUg-000000048cL-3SRQ;
	Sat, 19 Dec 2026 06:00:46 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUI-000000048Hj-18YV
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 06:00:17 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c5198302d38so415616466b.0
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 22:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660008; x=1798264808; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=91QvSos4VAetDZuMpHXrTnXFj4AYBXrGx2wZ1jEwC54=;
        b=RHqF/xFKDMGvJN1kNBC7B266b1VbUBKUDAFAcA1cFjFOX5EZcZcWSSJ8/cBxbzm2t/
         4JgtyJnovzuv3d7gwnHatUStxWN0Yn/veuEQHM4uKEhk5xVznloU4FaCdliflKMrKoln
         48VjukCV63gq8tTxhwjKoOQfywaeFSmwlGM/VwsJeMF0CY/vkufj9GJKo6VHxt6Xts7W
         YlPckfRe2dZNy00+LZbZD1XLWncu8tEjJgZ8LIA/Xn+cKXCxYKChHW+bPkK4OhJla79R
         hfYAwtN/lSnDjzRzMomNo1bVDTfiwKefETrvj59MvoAgi3+kjzzKi6a0GCrmRgf0Q5J4
         52lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660008; x=1798264808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=91QvSos4VAetDZuMpHXrTnXFj4AYBXrGx2wZ1jEwC54=;
        b=V0UBF6MVAikZ0dQALKpVzC2O15Dk9UFWLyKHAmz7DuzhF71O/4HvIi7vDnv5Ff/Rej
         b4//epVkcE0n7NJvrGcs8v0sq/v/5rpkhazVzDLbzrsgf3UOCgspx+61TBlXQ2z0E2WC
         V+NaontFd4DVsDRmrxN3PxNnpoKQq3nXEwUry5/og82ClWOH/qgOSqHsvlm/JWy+gVVm
         jNZzjwjr10z/S+P91l1lkoVug3jtduRBEFKT7nb2EWndtM4OIgnF866DEdurlFg98L0D
         0CMcCdVhmEuaQp3sVAFRFo6Mzx1X4zP76kwINnF68b3DMpzWNKT6coL6Ua/dmCxC0Y2P
         t6gw==
X-Forwarded-Encrypted: i=1; AL+hErFmCtrMyin8iWcUBQnSRnfqzpyTjAB/ycowPWX50MC00zsfBCodVIM4grrjEQ9J6jl8Muh+eEQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uH8hlw49HMo6a8hNMa3NbqXB7+pf3qzxA7QBnuxdAe42Vj+TqgO
	qcwEVX7734syMtJtQ9GJwmPWO4gpEGeIlH/bcKfG84vE+/QDPOG9sxb84656oOb4Lg==
X-Gm-Gg: AZFdTZf8o3ey6IwfvdR1Qvqjck4cJm21d62tSvyqn4c4ltgKNo6DSOyj4bEBRLnQbb6
	aBLyOuC3Tkz/KrEVNrPwB7poNRuxcubgOKWWTrJoStupf4UheSFiwj2C0oUVowJalTErRdtGJyj
	YqxP+NWgw3VG706l9l5NuIrZqigA1fP8uKQ43sOV1yw8zQWshHa3qYo2kRoXtDwm30+nyQdX5r6
	av7lL8OwU0bH0RT9ATYbOYvo/kz9jQN6w6wKrs6tr8yodA7E1Xrtkis5KnFiW93uKfx78x6yjwL
	q6OXbzwBeR3FAl4dvsB46NLweWiTivkwjWN8WnFHyPUzRZNeHFSgHfLidajZUbhCVJJJ7nE3KYd
	bDlZUN3cs4Z6+xsK1aiJa/JYC7EalMafR4/ZYpIupnRCoERuFKXAQ49EiXX9pFAiiLaTzrGY2RG
	pDzY+dE8mbVl73AetEn27z3uoQkYDw0N43j7WBMNZU9/Psn6ZQqBbpa/TWnCzsVfKGJZJf7eAcs
	Yj1yk+u1aXQLyWVg1QpuVAqV1hHB5mpGdIQj34d2edq0Fs3bblD51E+CmR+63BSz40gygAtU9dW
	dlJRLTX7hBlLSvGh33Dt+oDg4tw/utq9oev8npZuGQ9FkY6R6ktp2X1r1lGVIeQOOyuR6AAtfLU
	LpLCMpUwCPBXwGnbx2EPqS2B8f/eOYJU8S7kTAdXm0mcHOlLt6rwT/EiAJVpB0Nb2SC0hvmd7A4
	deTwnMyjWqEzap+2Ylqatx5nAO6nnW4hMqI7zKMVhTmheJtW6n2Pek1rvc0+JqvplDhyh2TIp2u
	Dr3g2adRKXn9DMyJkMYZXpKK8pVwUG9izZVGw6UwVHrhMDx90Y1YfFTxfTZdKaHJs0LSpvB+Je0
	xJjhe8GEaHh6QLRRgDcMycOeuPu/Bw1oMw==
X-Received: by 2002:a17:907:2dab:b0:c55:93b8:9deb with SMTP id a640c23a62f3a-c599c656a52mr32379066b.20.1797660008347;
        Fri, 18 Dec 2026 22:00:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:07 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 05/15] wifi: ath11k: clear is_reset before a reset ends
Date: Sat, 19 Dec 2026 06:59:46 +0100
Message-ID: <20261219055956.3803827-6-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_220010_757715_734D8C25 
X-CRM114-Status: GOOD (  10.43  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_mac_op_reconfig_complete() ends a reset by decrementing
reset_count and completing reset_complete, and only then clears
is_reset. A firmware crash reported in between queues a reset that finds
reset_count back at zero, does not wait, and sets is_reset; the late
store of the ending reset then clears it again. The new reset runs with
is_reset clear: ath11k_mac_op_start() does not wait for its firmware in
ath11k_mac_wait_reconfigure(), and ath11k_core_restart() treats its
restart as one without a reset and never ends it.

Clear is_reset and update fail_cont_count first, and order those
stores before the decrement with smp_mb__before_atomic(). The
atomic_inc_return() in ath11k_core_reset() is fully ordered, so a reset
that sees the decremented count also sees is_reset cleared, and its own
store wins.

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: was 9/13; moved ahead of 7/15, whose locked end of a reset
    replaces the barrier, and applied to ath-next's reconfig_complete().

 drivers/net/wireless/ath/ath11k/mac.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..432abb6f5956f 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9288,10 +9288,18 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			 * the recovery has to be done for each radio
 			 */
 			if (recovery_count == ab->num_radios) {
-				atomic_dec(&ab->reset_count);
-				complete(&ab->reset_complete);
 				ab->is_reset = false;
 				atomic_set(&ab->fail_cont_count, 0);
+
+				/*
+				 * A reset that starts once reset_count is
+				 * down sets is_reset; order the stores above
+				 * before it. Pairs with the
+				 * atomic_inc_return() in ath11k_core_reset().
+				 */
+				smp_mb__before_atomic();
+				atomic_dec(&ab->reset_count);
+				complete(&ab->reset_complete);
 				ath11k_dbg(ab, ATH11K_DBG_BOOT, "reset success\n");
 			}
 		}
-- 
2.53.0


