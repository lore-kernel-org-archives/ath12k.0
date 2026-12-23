Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADFA606A31A
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LAvdrPpY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=LPTMaOEH;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=stc4DxyR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hzu6ffbw2Z8ivhAZZOAqJAIXf+jUq2yT6YkIkxS9ugI=; b=LAvdrPpYAX8DKU
	JrchgDW4vDaQm4zwYNS60elKpHkiAjUgGQ7YCzcP0vfFIa3W6n5x6+pqkPHJcf1eYEMIQS1pMzeQ/
	t8JHteVJmlcMqy6BeDePjhriGoGEuQz5VQs9SkFlvlgwtSkLY0kWWnK1oI2bbmgs2ofpVwG/efBdY
	AIiIsSoGEOJq3Rupk42mYc/ZtF78iXvPqpzM9GprfCDo1ESA1fhAmjknmKaUZuyymlodNDZ7pA69b
	hxsH/hwYLjiHj/ox3wj6DQBqbLeU8TIalAZEEAD3Yh390SH5G/zevXx1orQ3Wb0jBzLMArViQhVbv
	OhtPqsQHjQedgOQrZI8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLov-0000000DNEr-25Ls;
	Wed, 23 Dec 2026 12:51:53 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLon-0000000DNBL-21Is
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:51:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=hzu6ffbw2Z8ivhAZZOAqJAIXf+jUq2yT6YkIkxS9ugI=; b=LPTMaOEHDBfiJ+10dEq0KWe7W4
	nUbYnPCYQnSGMYh7sa6iylrPi+7D73OGJc5nbQ9MrOfC5D4qHPddJseQsiY6d+Mlkvz0F1W+SFkjL
	IU8ZbtcwERcZ5t8rhzFLlYWrd5cXHZp4UwSuL57iuxhzAXBH0DFgN7byaCN3jBpaSypJqSrEi+jQ9
	vlc8b2uquU0DD346l/V4Xky7Rka+KUKdtLDUEIQ++ekpUxztKOP5T3JyUa/9R3L0dPUpQjomm65OR
	TbrfhNbhExUDVUCfN7mdfQGVSdkVyk8kiopwHp0pTxEyrLfIOX2Ii9B2hhHo3zPdppAH4A4yW8b1l
	EP8htExQ==;
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLof-0000000CEso-0sp4
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:51:44 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso2049956a12.2
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798030289; x=1798635089; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzu6ffbw2Z8ivhAZZOAqJAIXf+jUq2yT6YkIkxS9ugI=;
        b=stc4DxyR9CixaC4l9YAyOGm/aKjnlXfuhy3REwrpFkAg5GvzZwAXcxJNywldS4Skkf
         AhRfXPPtEroP1XWqqrhXtbLrVMjGaLVc0z5L3+GVkT3+6pe3Gbonh7BJ9VagtBl8ikpn
         PLnx5tJ7doOOn4i4jVH9zzwoYhK3INcqhwnVympO8U62fScQS1W6+xe9o5JLFxy2sAtu
         2kU1XPZU3bt9Pm7cqUivXvSgtEnvxv3I2cLxluCE/0kFf4szLqCK3aXhXpnBFg8Dh27F
         mvef7UCIl3k3JMVA0WxMDkcSHQvbEvcrLQighDJkW1mwl2t0LsgtJQ4FM2OhWUMMgD+x
         3IpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030289; x=1798635089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hzu6ffbw2Z8ivhAZZOAqJAIXf+jUq2yT6YkIkxS9ugI=;
        b=RVgLGcqf/PbLta3UUv8fZJfEcfX6w+MvIppSb7qBj5b/n5l6vppvJOyrXzJdTaKwJv
         4H+bWBAyCgC0qG39jU1ygDUiq4EuI4+nzE3aT4pDqELxqS7p6SgyG3ZB+nJ5IBzIpgbk
         GxJmJ3FQFP22itQT2hXKLL5sykFh7v5xDPOp77swpAOMgLxemIiPUo+SvByZpgihGwZp
         DMj1W2K4M7/yeA1n/tweDsBKqMJr4CrgG/zZzcxtjZjoOnYGUT+k39qEv6508tJoKFVu
         J1OJ9CRxuodQgL/4g3UWd81ZjWF3UBVxDcY/zcPmlQipPpU7RTrcfYLk6v5/RRJLxaWI
         jfvQ==
X-Forwarded-Encrypted: i=1; AL+hErG3SFYopFLWJLL/xG/EdYCPLS9MjZYlDyKOHR6X49ppEH91Fz/HPJrzSSFEeMqh+KXSiRS9e64=@lists.infradead.org
X-Gm-Message-State: AB4q+uEG0DJCB0OC7YpjvWARBZhsAYJiOVAknjUbU93FBb/2pEpbXX6C
	tPtM9f+33Lzu7bRsXPa1gjvQ8QroAL0WQgT/7+kmAhXMHL0JTdUYcrvvF8Xuj++0f+S+FBA/yqC
	nszrtTZcs
X-Gm-Gg: AZFdTZf5pfG1ySEhr4v9v/VWXV42RCnd4eKgoBT62Vc1cFw3nko8OKbQSgVr6Peq9Xl
	DMqvPYOVQzG3hH0wbjFw8ATCyc+X1gzN9Z1C6s5rzJIMXSEoP1/qv0FIeU+QJHe7pQTsqHAu+ts
	ONN2niPbQySvYINp7W079r2/oKK8K2wLgs8Xm4nuSkNFJQmYRbdE0TzFhO7AGn+wz+UQQCCn4+i
	Nwt2DwQV4J2uM2/npMYzPx3Rh9ohpLj/KBiCInlNBQbEl0Zk87sL6/z8U2u8uQWczLlBdTlwEOE
	xXBTVB69mhTLu+iuHORtI4sfW79MGL7poT8smyZ7r9g6LAEqar64Y42pdS5v3G2JcQoscdnQ21c
	zShswksbLpy+KcPVtN5Tp0tAjrCs6KmciTrSItW1s7E3FG6atXVpaFs+GfVS+8GG+TOfLuQbjVr
	uKPhVr/LIjoqD7pGIFnpmnWvnEckC0Q2VsaqQneN+3UWKm3HNiAHjdI1c175UX7h7XVl66FEZxN
	TSx0Q2qPPECnkHKDbmmp6XEg8RAiBQytKzeOS+WTT4XRpWV8QrPx21TTz+2XsddcYLAgsXBCA6c
	rYb+ODkq+M2rXjTkTO8lKXZPf4hI2FS34bqVz2MvyWSOIemGpkNM4Dtll3CDd8g0S1zE62PT03w
	LV1otmnFh2ivj/rZNUyPa6DXV97IZAZ66HcJQtX0FGlybA01BtZ8oYOnOgZ69ou5paFtKU42qAf
	g2FKk41XA4gISYoRInXd8KSllQOQ8NSv14D+9UPDrdGJ4x+W0XNsdUJJS8Pm5C1T29o8x+3E9oV
	P4wdtY5RmpXQlcDXCXHWbNXrfagivYS8eVhVXqYgGIHx6o2l+jkeXBRnNRCpRa2G9i0MYJRlO2o
	f4mGZ+bhbS5nhKRJFQ+C58w2+oz5ePcn2w==
X-Received: by 2002:a05:6402:1d48:b0:6bb:6a9:b1b7 with SMTP id 4fb4d7f45d1cf-6d2fce4b3camr3433043a12.6.1798028512147;
        Wed, 23 Dec 2026 04:21:52 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:50 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 6/6] wifi: ath11k: do not advertise broadcast TWT in AP mode
Date: Wed, 23 Dec 2026 13:21:38 +0100
Message-ID: <8ecbd69728f65feb928fc2434392d2edaddc740d.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_125140_728110_39C6043B 
X-CRM114-Status: UNSURE (   9.88  )
X-CRM114-Notice: Please train this message.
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

The firmware sets Broadcast TWT Support in the HE MAC capabilities, and
ath11k copies it into the capabilities of the AP interface. hostapd puts
them into beacons and association responses, so stations are told that
they can join broadcast TWT schedules.

ath11k never enables broadcast TWT in the TWT enable command, and it has
no code to announce a schedule. On IPQ8074, the firmware also refuses a
broadcast dialog when the command enables it. Clear the bit for AP
interfaces, as ath12k does since commit cfe8af4b5626 ("wifi: ath12k:
Disable broadcast TWT feature in HE MAC capabilities"). Individual TWT
is not affected.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 9f056ed8ee01 ("ath11k: add HE support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index f254b9b3086cf..30ba5f7130425 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6009,6 +6009,8 @@ static int ath11k_mac_copy_he_cap(struct ath11k *ar,
 
 		switch (i) {
 		case NL80211_IFTYPE_AP:
+			he_cap_elem->mac_cap_info[2] &=
+				~IEEE80211_HE_MAC_CAP2_BCAST_TWT;
 			he_cap_elem->phy_cap_info[3] &=
 				~IEEE80211_HE_PHY_CAP3_DCM_MAX_CONST_TX_MASK;
 			he_cap_elem->phy_cap_info[9] |=
-- 
2.53.0


