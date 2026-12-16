Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357EB606A320
	for <ath12k@archiver.kernel.org>; Wed, 16 Dec 2026 19:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jySTGhH8;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okGgxTdT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YLUD0GY0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Sldnzx4NZMbD8/ErdlwZQ/L7AcmvGopFE/ZcMrHBbDk=; b=jySTGhH8/2ATOX
	NiXXPJUuxfL2Kpylb+hpe1PchzrfHBJm8SNob4pWA5a7H9N1VRkaHtz03KOl3nKVCm3cB/Sx+ECEb
	IfcbJgO3G7ECeyHtPjnK/TtJkaVHFDrcm5Y1kjDxUBFhKwApFSR+btfQNPmlleYVLYxUFMpBvaA2d
	cojaFcyP93DojeryeZzjo2iLnQ9+WKcI/rnthuW11SgSRuvqFHDoQ6YSJ2kcxLbS8Nsbns8H9fhJU
	ZG9UowE5TCG4LChab0H4xYA8/hWy70f4IPDwnSQ6sU87kl5d9t/uGDHC9QZgoCY7mQXFCENkN6Jy8
	sxD6JSJHBrAKITtBloqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduX7-0000000Esgc-3yYr;
	Wed, 16 Dec 2026 19:19:25 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduX3-0000000Eses-0vvB
	for ath12k@lists.infradead.org;
	Wed, 16 Dec 2026 19:19:22 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpDH72019194
	for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 19:19:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Sldnzx4NZMb
	D8/ErdlwZQ/L7AcmvGopFE/ZcMrHBbDk=; b=okGgxTdT1pnA32absycr+02HFt1
	pKGWuv2wZm5JXMN7tYJsgw2EWFtZeP24tYwQxE9ligpXh5yDhqwAkFaWbHuZ48j6
	80QtMV7DwA5tll5EVtd0xsDcM98A15muuVibdackZZDqe3na+oZ1LJjup2/7yRcC
	7Trltel3pqHJO9LV2WrqyDOKxZlxS2l7Uh4nPGhn/sUf2aMW2iV4C88akcuj96ne
	0ZnzIJrhV9T+GaAF75yucFY+/q1+56Re4fam6w1R5nAuOvBhrAegkpIcSNHonZmg
	BCZ1VkOKXKsXe/SErplwRWcQF/Tp3XibUqFSDlAia+bR6usDORdqsCRMcmw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse723xw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 19:19:20 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f20fbb4420so3428985ad.1
        for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 11:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797448759; x=1798053559; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sldnzx4NZMbD8/ErdlwZQ/L7AcmvGopFE/ZcMrHBbDk=;
        b=YLUD0GY0cu3sjYwPs0hi5WrhOk5rJWCq1IqhAm1QjeJiFVv6cFeTZxcyd5nKKCuF0e
         byW9m67oTfiOU/Yp+h30/w1Zdee1DH7lZQ/d02NrWGiODVwS1QJn/4vRRurmePjt2KFS
         NcJiciDHfNRfxIlRytclrDsRuvOcct8n0aNc+R3FQB0bhAlTDk8vATg3bs/aexZbjclm
         xCKlsH4fmyCfVTzPTR+6S0bOAbdx+jjgKO4Ucd2pwNRuDQNTcjCAVil0hDqYAKf15tIB
         boa3NwyZNI7Ckrwvvf3FRRs3Ci0Oz2gZ/dUckJZlqg5sZ0T8hft/0JghtOXLRajX0pIL
         0tAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448759; x=1798053559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sldnzx4NZMbD8/ErdlwZQ/L7AcmvGopFE/ZcMrHBbDk=;
        b=RINeA/SisRNm0SvPAyJMP39blh73CSYiY7W+h5IrYRNtCqP6unhIe6JJnQL0dius2e
         Kt6vpL2fVJ94+JcAYIa6ITfaAeSnKeC7WLrG7KXXp44KZvjLNzX0foaTktx3H17BpTXh
         F5ljt+MKFsYg1l+VCkxme3RrZaCdBB5/F5qRIFdxGAr+K2cKnhdXmRyMP+eqJRcmkx/s
         ELDG+aRNfrsQcxh5ZCAMtMvOFo+qiDOozUGtc3cFuprH5J2lyuM6Prbs0Qq7sRqxmQWH
         afjgXGkIvj/N++dKCJWYtHc7b1nN90+yDvq6s3igBktcImiuzGUYtBGVB+XDedfGKBk0
         9Mlg==
X-Gm-Message-State: AB4q+uHvj41HmxsTdfz0/aqKbM2eCj4tDfXRVE4Fl0gL4eEemy9dRH0K
	yE7RxXQMvhBV4IbYiJRQfSoSeUtr8L+AfofV/TQrPT5/hPhxLkaH9C5fyHcq9cNFLonoVDLskBY
	5G/VSCnt58ynoMfIEVZOwEPNi6rRQDX/ywST3fZlU77Bi8mPsCw2paP1Bi1deWsiVxA+MhPRL
X-Gm-Gg: AZFdTZe0wz8ospDZNqEnKw0p3LefVBv7wETjzUHVepiR1iEIUHFtHXJfXmQlyYhGOBY
	O1ZcB4vV4vWDo1QJ13RXD4PMWbIqqfI+0EBaoSRN5cVo1L9e8V+9RjjfbMB+AJY0mDgVz0EPE4E
	Jq/OVQuzSgZesNlDAfriwC+L0oQ/6/aHIBmSwEK99BwoveAIV/0XcvvJ4lBoKeSx0ez+nZ4DJ1s
	zTNuYDQPsyOJrQInyL7NMfDmXPme/VhiLnEWZoMBjOCtcqM/uR0Hju1roUd4FJW7mxF5d6JIVMZ
	6eaVhPoFlSKidwiPkb09mKWIbilp/mrKuBm8vnpxoViBy6WKDYs9AkUn49QeJMy7xUZhWeOjtjt
	0aqvTb0VpzeOJ3IoO7GA8uyP2rGO3KJ5rWhy1pjkUEzb8NMr9WKEyY/sJUdobOTts8GolP7r+o0
	0iF56Xf+nzQlsFJ/rSw46oj/zTWx0WHFnDRLHbWv3F+c23p/1RUbTjXvxcNxdwSiDWVvlhQ4U8W
	mSK
X-Received: by 2002:a17:902:e74e:b0:2f0:d976:655a with SMTP id d9443c01a7336-2f53b353e7amr7749585ad.9.1797448759171;
        Wed, 16 Dec 2026 11:19:19 -0800 (PST)
X-Received: by 2002:a17:902:e74e:b0:2f0:d976:655a with SMTP id d9443c01a7336-2f53b353e7amr7749485ad.9.1797448758671;
        Wed, 16 Dec 2026 11:19:18 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9cac2sm54593575ad.50.2026.12.16.11.19.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:19:18 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 2/2] wifi: ath12k: clear group registration state on MLO setup failure
Date: Thu, 17 Dec 2026 00:48:58 +0530
Message-ID: <20261216191858.3801329-3-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216191858.3801329-1-praneesh.p@oss.qualcomm.com>
References: <20261216191858.3801329-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX+dj1WtaFM3Gs
 O5Y39oB6qnyJzvd9a+VWhsvT256muvRo9Sth6Ogey1y5SyPW5ZUKrx/i+HTDlMd/KwMaIbX3VSW
 G27GoNO8pirzquFuf/GkBVeehXj1pqk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX7kY8b5Q+8kSU
 tAVYLBWtUmkw60KrOm8OsDPvKifnICrOxNRaLQLTnfBpsaTiwS9kmMWjPKkrxLD+dEPmshvC75p
 fkkl4bRPNN0fFLyzzj8+jRScnLyHF2BDBkhuQ+WCOAWFhhoW3OwTKxJrfDa4K5QjsExqnf+p4BV
 Mx4p7GzLKVeutBaU3CIfVpAJyBlycH3sVYFfzUQejsnvpm0n4HtBCLfD/Y9sykj4ky50D+XjG29
 OW6x8cz18XN94A4Z8V9XtSL7bfUlHJuGN+MKvpr+tNg4ZCmeOEmNkdEHnMsRcR8Mv7OzU3fZrFv
 AI8IyVRRColKEKFAFFdmmxo9QTuOZ8Yo2XvFPNYzxw4zMHr1CpkupMsSka36lOkUXLiVd8/4JTp
 t+5mIw++nnNTmRj0JGExHXbrjGN9kRcS9TPFt9zLZwE8uaG6iuUfiJ+EqBYqtR2j6huZHCoBtRH
 2bBG2QqrkiTe0y5Bu2g==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b22e438 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=flUWxrl_P6eLalRZYOIA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: qWsAMmYsdeBdXNgNYytaXYZyv3b_VPlH
X-Proofpoint-GUID: qWsAMmYsdeBdXNgNYytaXYZyv3b_VPlH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160076
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_111921_373313_CDCD1775 
X-CRM114-Status: GOOD (  11.49  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During recovery, ath12k_core_hw_group_start() reuses the registered MAC
hardware. If MAC MLO setup fails, it unregisters and destroys the MAC
hardware but leaves ATH12K_GROUP_FLAG_REGISTERED set. The flag then
describes hardware that has already been destroyed, so later group
startup can incorrectly skip MAC allocation and registration.

Clear the registration flag before unregistering the MAC hardware on
MLO setup failure. Preserve the original setup error and the existing
destruction path.

Leave the CUMAC configuration failure path for a separate change so
this fix can be backported without requiring the Wi-Fi 8 CUMAC support.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Fixes: f33a8e418268 ("wifi: ath12k: Set up MLO after SSR")
Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 65cc8ba2342c..291c2be0c8a7 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1261,6 +1261,7 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
 
 		ret = ath12k_core_mlo_setup(ag);
 		if (WARN_ON(ret)) {
+			clear_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags);
 			ath12k_mac_unregister(ag);
 			goto err_mac_destroy;
 		}

