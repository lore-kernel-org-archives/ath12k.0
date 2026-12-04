Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5EFC606A338
	for <ath12k@archiver.kernel.org>; Fri,  4 Dec 2026 16:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X+zJFOMj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=JeOUH+JT;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ai3ElCxG;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B7ZD+qjI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Kxf5ogwyESpq7DJ75e9rVLFXANle6/KzCJcW4GsBJ/0=; b=X+zJFOMjMeNHfuMw2rhLByKj8A
	3nMQ1y3eLcFKYySByVgBbCDBl35YM6q384/U2BKWlsQvhNA/bUZL0iwyAR/DyMZbGdlQykaLOc/Vp
	rqx2St2mKlyb+yrF05oSK7jx2/J9KLUTzJ3KRxvMMUzJrSKrBNQSglINuf4smWyd0CZNw33hIKPss
	5M7XLP9aagJmjEyUsl41iBLMAzUXpJSQDzR+B1qm0yfji+S/1fDTggC5zLOT9klHsRmDX6ZpPocy7
	IJwuc3dnvgJu8NcI32j1LE+K3agcsRLGrun5wcYaKCoaey+/Bn4hw7Rekk2gbS7w3iM+xfc4VcMXP
	BYg1u7Ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVkq-00000000rWY-3RMS;
	Fri, 04 Dec 2026 16:03:24 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVkZ-00000000rSr-0NPt
	for ath12k@bombadil.infradead.org;
	Fri, 04 Dec 2026 16:03:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-Id:Date:Subject:From:Sender:Reply-To:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=Kxf5ogwyESpq7DJ75e9rVLFXANle6/KzCJcW4GsBJ/0=; b=JeOUH+JTJdEalxoCBvyZTDIN5L
	aU8RbUf0gY4hy1+YbIUzSgAdot9V/9G1KWzcnF60Nld9p/e282mtBt7rjK07fLsPtrRJs+6t1Fpu8
	cIh0sUmLU4gIjYOgFzptU+f4KToqWAxWWuBkV1eoJu/atLr+7ZW1Csrrae0EWasOgWUFLlAWOQEjb
	2eo+Ol/3KihtptwLMSw9BjhkpCcvwiIY1+ueV1CQc0YGzlNiosNBlFfntA0NJA2+WfBJtVbUeCSba
	oELuWrLlknI7dVHc33gP1+ZWKebE4U9+H9tepw+ycm9TJabKMVa6w4YQzH1na61wdN/H5Wq/LKaX8
	IzAC0NSg==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVkT-0000000EYgZ-2u6P
	for ath12k@lists.infradead.org;
	Fri, 04 Dec 2026 16:03:06 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQmXb2725448
	for <ath12k@lists.infradead.org>; Fri, 4 Dec 2026 16:03:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Kxf5ogwyESpq7DJ75e9rVL
	FXANle6/KzCJcW4GsBJ/0=; b=ai3ElCxGsMhxQ8zkxLOkSjJaAEevNe/chFzvfG
	UT0DzXJwvgUhgEoa7Ji7o8cVbNMNjwou5ivp1usShRqX5k44wEsqAJCOFQh+YGtN
	5vxzigAAr8xzLgzJiu3zHY0R8XOzty4wpyxWUz2lpI4S/jSqCsfOHjr3/B6lO8YJ
	uvJiClxeoHm97H+s2XUkr4uI0DNgPWZ+MogpIx3rIcRjXX9ueI/zTQkyL/J/rtf6
	BAyu+x1B2dXn9eCRsBsk7YnlM6ALbI19nIvxkKw/b6Lqo8mU22nkdq9t5W66g9BO
	jEWvuBZJP7L2aU5WVbo1hWdwFB17IOKtNNHUsTs+NBiospIQ==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8nhyru-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 04 Dec 2026 16:02:59 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67e05bd44faso1552520d50.2
        for <ath12k@lists.infradead.org>; Fri, 04 Dec 2026 08:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796400179; x=1797004979; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Kxf5ogwyESpq7DJ75e9rVLFXANle6/KzCJcW4GsBJ/0=;
        b=B7ZD+qjIoh6Vx7zpKd650xWqHftb1meKaHB/NSU99nGwFP7fKfaxkC6KM83meAWlI3
         LO+1c56SHEgkLRyIFvlLNHtzSlT2hHF6fFVLc9F/6lGzd7qMsUfL3gmFTmJYaAEvALdK
         PNx2HXdFhkKseAlEGcw0qPEhmLf6od3QWW7b6l+v/h8Jow1MPUszV8cpSQdbRxzs2p14
         vPlUr4hLDZG5ZHOBRAWaEOIoNG8SPUycGGzKimYBiIvt7MeSl5h4n1chMTK1/7hlbB82
         iOVqroMN4lp/9cnv9wEV3WJyQaO4Ezn/6+n1hJr4n9BGoD8VdtiMli1impp2gXItHfuM
         Qj1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400179; x=1797004979;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Kxf5ogwyESpq7DJ75e9rVLFXANle6/KzCJcW4GsBJ/0=;
        b=E7q7S2Or3Q6XqSL/ZETZ2i/OfYVYgVlbizOFUa+vjrE2W8qoRdDUv554bLxhr5t7po
         WVb/ZKagP+Qcwr4wDrp68+Gd9uslsreV0goQLIY0k0G5Vz0/PT8mCuk/KW8fkEg9AdyZ
         3MVuPS+49ki1J5yb9+E32cPKvZJ7S01nUArm7efI1SK7mkgMpqCnDTWn6ZlFP6m8bFgX
         bBEW6pU1PHIwEnjphxdvcX4Nx/eBFWyfoUmTU2UHKhyDpwjRMoBQRxZZg2rF6vWSRDxD
         MgvdsM4CRnrzWdmMJX5WPxe5Py2yXUKOLKMkj+mKuT7wKMcAP2TE0Be66iU4uOwlD9GG
         YM1g==
X-Forwarded-Encrypted: i=1; AL+hErFeoABvl9qPsCKV1rF2FE/A2Rn2NbyNrm4fUTblorrqWt/r92PvfOn6b5/VNn5HOtepHJQESp4=@lists.infradead.org
X-Gm-Message-State: AB4q+uHJHFK684GlQzj2j5FeYAhqh9C0LyH4Z6JcNkYdKDPI9oJAgxei
	L2iyiaKgAkBjZquApKH1F9JSmEIF9E6NSwWKB+dUYMEAYJmvrmU8x9nHMsZeOtf7B0KtImdCC9F
	hAcuUf5QSsSFSBrMUcKlcDIE2T7oybl1LXNGYUHFdEXi6Ya0Wp6p2bv4xg7IHAA++
X-Gm-Gg: AZFdTZfyAzUBKETWPWw2sPAzPM751wH6l4xPLD/K7DqsfN7154fUqjfd4KPM6WlA/22
	Aoe8uRDgsi12Y02sYRyxqXnqVGChOgCjiOgCHKgNLUj7RWdWNNpHN5bXX50qsKqkNGKZFi2lxDH
	/wtDjdB8WfiaT5ScFHMBUk23A/KSI2doSVc+7UHKAtu/vkZVSGmbM2lcm/X0vzyylzowZ+NkwZH
	HwAtLzaHsUFqVgY5Y8FYKtK8nILAaqsPHaocbi0pBWl4psp8cabnOUSAjC29GOoklbdXwhzxdtz
	xPt+7ssrmwMvhgJ4l5VE4XTHeFUziXslHfgqiZC5nUSuhzBEDZcqHFrZTi+6VuhEktxWTR/JQcr
	KFrEH/DAMEDopi9CYIzAfozGaQDyqXTKoWm6xS1iX3Zjt9uKDDGu+uSMNwxldMnY=
X-Received: by 2002:a05:690e:11cc:b0:679:a252:70e7 with SMTP id 956f58d0204a3-67f6ec4b3b0mr1270023d50.22.1796400176506;
        Fri, 04 Dec 2026 08:02:56 -0800 (PST)
X-Received: by 2002:a05:690e:11cc:b0:679:a252:70e7 with SMTP id 956f58d0204a3-67f6ec4b3b0mr1269685d50.22.1796400173080;
        Fri, 04 Dec 2026 08:02:53 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00daf7fsm177091715e9.13.2026.12.04.08.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:02:52 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH ath-next v3 0/4] wifi: ath12k: rely on ieee80211_rx_list()
 to send rx packets to mac80211
Date: Fri, 04 Dec 2026 17:02:35 +0100
Message-Id: <20261204-ath12k-rx-avoid-realloc-v3-0-d98c7fa283ef@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XNQQrCMBBA0auEWXckk2qIXXkPcRGTqQ22jSY1V
 KR3F4rgRtcf3n9B5hQ4QyNekLiEHOIIjagrAa6z44UxeGgEKKk0SSK0U0fqimlGW2LwmNj2fXS
 onXHnmmtFegeVgFviNsyrfAQ7dTjyPMGpEtCFPMX0XJeF1v7R9V+9EEqUjrXz+733u/YQc97cH
 7Z3cRg2Lg4rXdSXI6r/cwolbrUno1ujjTn/4JZleQMa38AIHgEAAA==
X-Change-ID: 20261011-ath12k-rx-avoid-realloc-6c8cb3e32165
To: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        P Praneesh <praneesh.p@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: x_t55kNW5ZV0rwYMIwMXnSs6Y69cQ1Xw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MyBTYWx0ZWRfX7Tt94tn8io2H
 9wpmsDmxgZ8kRoup3fWlJHaTuPG11TpEP0EONMxe54Sgp3uDLabaLuKoGuCTIzwG2MKIqtRnDew
 qTe7sDofrygm/lSSsTdG6ZHAor/W5H8=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b12e433 cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=TPqliz6P2RGULaa1akoA:9 a=QEXdDO2ut3YA:10
 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MyBTYWx0ZWRfX9VrCLNpfy6mS
 E8Q41K8c9UNUMWTC9LRfz0nCUy65r6caBvhzwAYdKYCqVnngJLaGfT+ZQk+rUkA5FskNkasdg68
 5aZt0CIs6h2ULdsYiZTRNmjC4xj5V9xSf3bsZ0Q2g0IrH4x3jWGoRbUmqZqN0HWsVrWueXRztHi
 oaHxd2UgqfNuwY3P6i7HmD7CwX9/cfVR/qnchITBoAlEbGYuhaBP1Qb/pZx4y/IJD5gw5ZoEKeg
 jJugKVzYo7I6aEBXQ7CqzAfL4pxeDjBLDZEYsycSse4v6T9y5lq6QU1dRvni8VuMDQMQbUvRrK1
 LZkQf8PS98kDJVoILX8l3lPcgwP2QZwC2V+EX9U6GRog2QmSfKA5KbuyC6U43KVwKop7u63EE4b
 y9tQjbC3uUSTZyTtfYa3MfL7o6mXWvn4YskngAd9Z6Mc9AC8pb+r21UQhYsKzBCv/PO+Zkn7+be
 e957PvYt7IcR1QfTGcQ==
X-Proofpoint-GUID: x_t55kNW5ZV0rwYMIwMXnSs6Y69cQ1Xw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040063
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_160304_330290_CDF6C696 
X-CRM114-Status: GOOD (  10.75  )
X-Spam-Score: 0.3 (/)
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rework the receive path to collect processed frames on a list and
deliver them to mac80211 as a batch with ieee80211_rx_list(), feeding
the result to napi_gro_receive() at the end of the NAPI poll.

---
Changes in v3:
- Move defrag code in ath12k_wifi7_dp_rx_msdu_coalesce().
- Link to v2: https://lore.kernel.org/r/20261113-ath12k-rx-avoid-realloc-v2-0-46d186f8688b@oss.qualcomm.com

Changes in v2:
- Check skb length before running skb_trim().
- Move MICHAEL_MIC_LEN fix in a dedicated patch.
- Link to v1: https://lore.kernel.org/r/20261016-ath12k-rx-avoid-realloc-v1-0-0ce6cd99dd5f@oss.qualcomm.com

---
Lorenzo Bianconi (4):
      wifi: ath12k: validate RX frame length before undecapsulation
      wifi: ath12k: use MICHAEL_MIC_LEN for the TKIP Michael MIC
      wifi: ath12k: rely on pskb_trim() to trim the received skb
      wifi: ath12k: use ieee80211_rx_list() to deliver packets to mac80211

 drivers/net/wireless/ath/ath12k/dp_rx.c       | 113 +++++++----
 drivers/net/wireless/ath/ath12k/dp_rx.h       |  10 +-
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 269 ++++++++++++++------------
 3 files changed, 231 insertions(+), 161 deletions(-)
---
base-commit: 22fcab4cdf8e8dba61b7e601046cff2c67f2c075
change-id: 20261011-ath12k-rx-avoid-realloc-6c8cb3e32165

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>


