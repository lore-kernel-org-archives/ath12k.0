Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1EE606A31D
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 23:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hxzxr77t;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E1NgwG8x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FL3oPrR0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:From:Subject:Cc:To:MIME-Version:Date:Message-ID:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=04Hvqok9qtQ2eVfb+3ZW/F1O6z5pn/5q3AK1yWv1j14=; b=hxzxr77t2rDpyNquLOyfQwUQf8
	eWspdLKD1elQBo+3uBKDmTzajKyN1M+ID0j7E7+NOFTtJfdBp9ZFBQYEEejUzQ38Yc6tQORbuHJja
	iTn0eE02+pG5XBme0I6P/DMkU8O6J2vWCBC58sJ2lFg04rdrGAxJR/K2GiBWjP9pBU9HEZHXWprKu
	yRSxj65aBOWDB6/I/hH654KCLWgqyHf8RZuDxwWw7FBdaDhGa/aAr6m80LX7jR9rLLK03G5jhlZD0
	3dVjd5toByyeLqsth26G0g1Ihtp/WrXWd/R4gtV0NiQpniTKeeQXu+IBegLoNVjRs/xlAD7+JmcUa
	06dN3tYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFSL-000000099L7-12jT;
	Mon, 14 Dec 2026 23:27:45 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFSI-000000099Jw-2XwR
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 23:27:44 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6u8H699736
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 23:27:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=04Hvqok9qtQ2eVfb+3ZW/F
	1O6z5pn/5q3AK1yWv1j14=; b=E1NgwG8xxI0FJ8H5HR229Cv5n1yfPq9P3p/9cu
	CvG0hpp+2fyWM+zGWR5kZp8yYbZXDFMjmSoS1PMD7Ut1DYkGAsWRw2TwBRJ4/nOz
	BJjmQzZEB4ojzIMQtIG0c1XYMJRK0OFRo3FmyEzmaj4c2keEH9x2u2AlpPT1HU78
	5R45PVyHtG9qXvuyeoMvEqTYqWQx+ANkoMhqGe3lH/mMAJnh+n2BH8SdSUiZeSVE
	cYHfs/4u475WMyUs9eVfqSzbR3vuWWOJuexGVrn+tc5FUK1eJe7MZWBAQVvQuEuM
	vPnZ07gRY+TSaHpKkYZ2/VlA/wGpAVZyIDs123e0rMnPldXg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd9bbph-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 23:27:42 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-375bac6bd21so109952eec.0
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 15:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797290861; x=1797895661; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=04Hvqok9qtQ2eVfb+3ZW/F1O6z5pn/5q3AK1yWv1j14=;
        b=FL3oPrR0RQwB5CjXye6RthJc8VquBZcxUShV+l5lBLUNYlwD+LEE6R3chpIwt8WwyB
         QF3/DKk0baqReZAQGaOb+nitBB5Ldd9o7vrWZPzcsWjS2lJ/SQ9tCu9wAAg54xIRx828
         GY7PqET0giSX5orGGwU03jPoZNS+3owFe5LLkCwdvzOxgspXGtNw3trZXgf5sK7pXVU7
         ZYLMRGjBBDhDxeWPy5uGxur32GYIa5NYKM8c/lbYJQJmhQOykv9Sw0Tr9zYIpnK9C+z7
         vrcCNTsQGyMjVwjjOEvdoKA3TA5fiVtk/rVdli6Rpdjer+zXdyYG7kPCeYDWK4DHhc+i
         fo5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797290861; x=1797895661;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=04Hvqok9qtQ2eVfb+3ZW/F1O6z5pn/5q3AK1yWv1j14=;
        b=EJRb0bj1Fqe5WWPEwu9ExLGqwTQbN3Q4eIou9GPeeRcoqkqbwy+xSzPcqfnM5Rn+ZP
         4pMrp/Qu9ATokWDkaQWC0rmQ2g5wMjZRDfXJ3v9ULAFBzJRlo+S22wHUOtxYFERRJsLm
         Bd52PnoG6tPgRlGh4b8D5RKmSDyHW7/empnkwHdCEhh/QOkysPr/U6GxLQTgVqMjxgoN
         cFf4S0/59GubPWVgtfRPpAp7VhMOXt12hRhNMKTClVN5IQy4K9xOg04jEqJPSwllz4m7
         pF/5k0GtjnQwAVP6Al/HRU56DXzMRmyoQ/B3x1Y1mTOdNMk6EeBDm2kNeTSdieeLHBxo
         vdAQ==
X-Forwarded-Encrypted: i=1; AL+hErGNChVBzEJevOv+vECuW+LLwGQ6K975NjOGTAnw4d/QedPVP6zlyteaGFrvXJgxfINGKD+jRko=@lists.infradead.org
X-Gm-Message-State: AB4q+uFU5z3RORecfWqrD4vHHMTyRUgxiU0PjaYsUnrxxayBizAqkZ1q
	VJaWurc0OfGmt5jSc3nJxGyCieUikgiQa+JaIcWA2I6Sl+PL0gbXoAjI09/b+UD8MeCuBhOUjUP
	A4bAX3yqnzw2d0lD4uv27+9CNnLHkxm6uTi133FwmUktz9ZbqSofTwkbZfWkpRCzi
X-Gm-Gg: AZFdTZdq14LK3rYcYcgCtO8PgmN9YVvF63GhBox3JD9xyKkbiVESEOLiMNFNaneicGq
	F8z2l91RfXQ9jZJxx2g8WIfwr5dwNxf+W3XG6GQM3L1IfVpH9wxyGWk0rwQDkrgkX1+marONOnd
	XS69JaHAYNbf/nkAk3/kBfCrAaHq7pOcQ4ALR5ZU7sRwhxBF1DnHPM+YJrCBwd0FtzB6VMe9ZtB
	FH7iIPqubj8fPJ1aCk3l/F6qSUKR5CIl1Zxli+ETCEindRLYoiYwFIjoeqZtVuTJMKh1edlnX/P
	byS3HgJfZTeBvpPHlLDOBgj90X2ZRTMxbmsiJpn+tHtRs9Z3oZ4RgUpmvWVn2Af52CAsWGQN4qG
	EPm6XyKEtVeFw29DPS5FnGbxPJZEjCIJqI11MycoPuEnjwiTpEIRkmoSdH07Jp0AGR/f6JtuNEI
	gozHJ/fG44g6Vy2V9XawY=
X-Received: by 2002:a05:7300:c39e:b0:38a:2384:ca9d with SMTP id 5a478bee46e88-38a3eca636dmr573148eec.19.1797290861133;
        Mon, 14 Dec 2026 15:27:41 -0800 (PST)
X-Received: by 2002:a05:7300:c39e:b0:38a:2384:ca9d with SMTP id 5a478bee46e88-38a3eca636dmr573130eec.19.1797290860511;
        Mon, 14 Dec 2026 15:27:40 -0800 (PST)
Received: from [10.81.91.45] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm292360eec.8.2026.12.14.15.27.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:27:40 -0800 (PST)
Message-ID: <dcbe5406-6162-4757-b37e-0ec0e6a012af@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:27:39 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>
Cc: ath10k@lists.infradead.org, ath11k@lists.infradead.org,
        ath12k@lists.infradead.org, jjohnson@kernel.org
Subject: pull-request: ath-next-20261214
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b207b6e cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=COk6AnOGAAAA:8 a=Msx5mZOcC9S2YtWDUiQA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: P-TyXqT_D6tWKQhFWiwWEoiNUID9pTTg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA5MyBTYWx0ZWRfXwHsDt8PpmcfL
 KDDffIZmxQ0HiUFLxNOZZFJMXP0UzBdfYm4DIEAVQ1zdqoovq/6N236fIVOmiiEXwFHApdnH3Ml
 Z4my1qpxiuT4cEEyjyKOPqDoTtDQkWbTF9DURs7PiP2T2tVJSWzq4FEU0uP2zpirzKodwxsquTb
 /qWK0ZK3xM898V1+2PRcCVcX66Ax7y62urCa9slzdXg+dKHS+sBKTtN7L0jRXUymTrKLjwFls/T
 B768YFJT0dt+MiJ4Wa+FlZyVjznExgCbSAKadS1FmNu0xGWKjFQtabmUJk4y+XGIvTJiUqkIIY+
 Lkc1wSdKz0YHF6PD7zhm3F9Scmh/so9sQ1FmBoHPdYTzA69Rb9Hyq5L5qwzdqP4VjXpfh2zoPog
 Pqec5Ux0bs2N6Yy7uxX2CiOr4mzWF3TLNWrLoYUdohxSlIuDIUTCh4Y4uMYkwl+6+xjaMrVqTOY
 EAaOLEpetogHTpXUPqA==
X-Proofpoint-ORIG-GUID: P-TyXqT_D6tWKQhFWiwWEoiNUID9pTTg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA5MyBTYWx0ZWRfX6oX5C7CW0l5K
 fUMppr+4sEG2zkPIr1T1PsAgicucVm0bEu5/XQkEVFxn0JHO6tdret3KMeeCeqCBn+kF02yVymC
 8gUbR3jXIX80P+4YK/7POzxTce+xdlk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140093
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_152742_676124_C5BD2E67 
X-CRM114-Status: GOOD (  15.95  )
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23:

  MAINTAINERS: wifi: add git tree for mm81x driver (2026-11-24 14:07:02 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git tags/ath-next-20261214

for you to fetch changes up to 07bef03ac183424011014ae0186214326d68f415:

  wifi: ath12k: don't count a vdev restart as a started vdev (2026-12-14 14:34:02 -0800)

----------------------------------------------------------------
ath.git patches for v7.5 (PR #2)

In ath12k, add initial scaffolding for the QCN9575 Wi-Fi 8 chipset. More
support will be coming during the v7.6 development cycle.

In .mailmap, continue adding entries to redirect e-mail away from disabled
quic_*@quicinc.com mailboxes.

And across all ath drivers, the usual collection of small bug fixes and
cleanups.

----------------------------------------------------------------
Aishwarya R (1):
      wifi: ath12k: add hash table for peer lookup in struct ath12k_dp_hw

Birk Skyum (1):
      wifi: ath12k: don't count a vdev restart as a started vdev

Chaitanya Tata (1):
      wifi: ath10k: disconnect stations on every firmware restart

Christopher Griffin (1):
      wifi: ath11k: read a station's TX rate and durations under base_lock

Faisal Hassan (1):
      mailmap: add entry for Faisal Hassan

Goran Sustek (2):
      wifi: ath12k: report size 0 for unsupported target memory types
      wifi: ath12k: skip unknown direct buffer ring module IDs

Guangshuo Li (1):
      wifi: ath11k: Fix potential SRNG configuration leak on init failure

Hongcheng Zhang (1):
      wifi: ath11k: add usecase firmware entry for QCA2066 hw2.1

Jeff Johnson (2):
      wifi: ath12k: Use bare functions for ath12k_hw_params::wmi_init
      wifi: ath12k: remove gfp parameter from internal dbring APIs

Karthikeyan Periyasamy (1):
      wifi: ath12k: Avoid using dev inside the HAL object

Madhavan Ganesan (15):
      wifi: ath12k: refactor PCI window selection to per-device layout
      wifi: ath12k: add extended QMI WLAN cfg for CE and service pipes
      wifi: ath12k: add QMI support for extended firmware binary download
      wifi: ath12k: add Wi-Fi 8 directory and base module scaffolding
      wifi: ath12k: add initial Wi-Fi 8 hw params and init helper for QCN9575
      wifi: ath12k: add Wi-Fi 8 HAL register table and hal init hook for QCN9575
      wifi: ath12k: add Wi-Fi 8 HAL ops and descriptor definitions for QCN9575
      wifi: ath12k: add unified firmware image support for QCN9575
      wifi: ath12k: add Wi-Fi 8 MHI config for QCN9575
      wifi: ath12k: add Wi-Fi 8 CE config and service pipe map for QCN9575
      wifi: ath12k: add Wi-Fi 8 WMI init for QCN9575
      wifi: ath12k: add Wi-Fi 8 hw ops for QCN9575
      wifi: ath12k: add and hook Wi-Fi 8 mac80211 ops skeleton for QCN9575
      wifi: ath12k: add Wi-Fi 8 PCI driver scaffolding for QCN9575
      wifi: ath12k: Refactor NSS handling to support firmware-advertised capabilities

Nagarajan Maran (1):
      wifi: ath12k: move arsta grouping from rhashtable to per-radio hashtable

Nihal Kumar Gupta (1):
      .mailmap: add entries for Nihal Kumar Gupta

Orel Fichman (1):
      wifi: ath10k: reset TXBF before taking the vdev down on disassoc

Prasad Kumpatla (1):
      .mailmap: update email address for Prasad Kumpatla

Raj Kumar Bhagat (1):
      .mailmap: add entries for Raj Kumar Bhagat

Ramya Gnanasekar (6):
      wifi: ath12k: Refactor peer handling for Wi-Fi 8
      wifi: ath12k: Introduce ml_ready flag for ML peer ID registration tracking
      wifi: ath12k: Prepare WMI to pass peer id and STA id for Wi-Fi 8
      wifi: ath12k: Authorize AP self peer and use correct peer auth mode
      wifi: ath12k: Add WMI peer assoc queue parameter support for Wi-Fi 8
      wifi: ath12k: Add dp peer assoc arch ops and mac integration

Shitalkumar Gandhi (1):
      wifi: wcn36xx: validate HAL message length in rx callback

Sriram R (3):
      wifi: ath12k: update peer index translation and ML peer ID allocation
      wifi: ath12k: Add peer create confirmation event support
      wifi: ath12k: Add CUMAC device configuration command support

Vitor Soares (1):
      wifi: ath12k: report TX status for broadcast and multicast frames

Yadu M G (1):
      mailmap: add entry for Yadu M G

 .mailmap                                           |   5 +
 drivers/net/wireless/ath/ath10k/core.c             |  17 -
 drivers/net/wireless/ath/ath10k/hw.h               |   2 -
 drivers/net/wireless/ath/ath10k/mac.c              |  25 +-
 drivers/net/wireless/ath/ath11k/core.c             |   1 +
 drivers/net/wireless/ath/ath11k/hal.c              |   6 +-
 drivers/net/wireless/ath/ath11k/mac.c              |  33 +-
 drivers/net/wireless/ath/ath12k/Makefile           |   1 +
 drivers/net/wireless/ath/ath12k/ahb.h              |   6 +
 drivers/net/wireless/ath/ath12k/cmn_defs.h         |   2 +
 drivers/net/wireless/ath/ath12k/core.c             |  83 ++-
 drivers/net/wireless/ath/ath12k/core.h             |  36 +-
 drivers/net/wireless/ath/ath12k/dbring.c           |  16 +-
 drivers/net/wireless/ath/ath12k/dp.h               |  92 ++++
 drivers/net/wireless/ath/ath12k/dp_cmn.h           |  20 +-
 drivers/net/wireless/ath/ath12k/dp_peer.c          | 210 +++-----
 drivers/net/wireless/ath/ath12k/dp_peer.h          |  46 +-
 drivers/net/wireless/ath/ath12k/fw.c               |   8 +
 drivers/net/wireless/ath/ath12k/fw.h               |   1 +
 drivers/net/wireless/ath/ath12k/hal.c              |  14 +-
 drivers/net/wireless/ath/ath12k/hal.h              |  11 +-
 drivers/net/wireless/ath/ath12k/htc.c              |  18 +-
 drivers/net/wireless/ath/ath12k/htc.h              |   8 +
 drivers/net/wireless/ath/ath12k/hw.h               |   6 +
 drivers/net/wireless/ath/ath12k/mac.c              | 454 +++++++++++-----
 drivers/net/wireless/ath/ath12k/mhi.c              |   4 +-
 drivers/net/wireless/ath/ath12k/pci.c              |  46 +-
 drivers/net/wireless/ath/ath12k/pci.h              |  11 +-
 drivers/net/wireless/ath/ath12k/pcic.c             |  27 +-
 drivers/net/wireless/ath/ath12k/peer.c             | 209 +++++---
 drivers/net/wireless/ath/ath12k/peer.h             |  13 +-
 drivers/net/wireless/ath/ath12k/qmi.c              | 485 ++++++++++++++++-
 drivers/net/wireless/ath/ath12k/qmi.h              |  73 ++-
 drivers/net/wireless/ath/ath12k/wifi7/Makefile     |   3 +-
 drivers/net/wireless/ath/ath12k/wifi7/ahb.c        |   6 +
 drivers/net/wireless/ath/ath12k/wifi7/dp.c         |   4 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c    |  98 ++++
 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.h    |  18 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c      |  23 +-
 drivers/net/wireless/ath/ath12k/wifi7/hal.c        |   7 +-
 drivers/net/wireless/ath/ath12k/wifi7/hal.h        |   9 -
 drivers/net/wireless/ath/ath12k/wifi7/hw.c         |  37 +-
 drivers/net/wireless/ath/ath12k/wifi7/pci.c        |   4 +
 drivers/net/wireless/ath/ath12k/wifi7/pci.h        |   8 +
 drivers/net/wireless/ath/ath12k/wifi8/Makefile     |  10 +
 drivers/net/wireless/ath/ath12k/wifi8/ce.c         | 404 ++++++++++++++
 drivers/net/wireless/ath/ath12k/wifi8/ce.h         |  13 +
 drivers/net/wireless/ath/ath12k/wifi8/core.c       |  31 ++
 drivers/net/wireless/ath/ath12k/wifi8/hal.c        | 435 +++++++++++++++
 drivers/net/wireless/ath/ath12k/wifi8/hal.h        | 171 ++++++
 drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h   |  88 +++
 .../net/wireless/ath/ath12k/wifi8/hal_qcn9575.c    | 124 +++++
 .../net/wireless/ath/ath12k/wifi8/hal_qcn9575.h    |  15 +
 drivers/net/wireless/ath/ath12k/wifi8/hw.c         | 250 +++++++++
 drivers/net/wireless/ath/ath12k/wifi8/hw.h         |  14 +
 drivers/net/wireless/ath/ath12k/wifi8/mhi.c        |  70 +++
 drivers/net/wireless/ath/ath12k/wifi8/mhi.h        |  10 +
 drivers/net/wireless/ath/ath12k/wifi8/pci.c        | 105 ++++
 drivers/net/wireless/ath/ath12k/wifi8/pci.h        |  11 +
 drivers/net/wireless/ath/ath12k/wifi8/wmi.c        |  57 ++
 drivers/net/wireless/ath/ath12k/wifi8/wmi.h        |  13 +
 drivers/net/wireless/ath/ath12k/wmi.c              | 590 ++++++++++++++++++---
 drivers/net/wireless/ath/ath12k/wmi.h              | 157 ++++++
 drivers/net/wireless/ath/wcn36xx/smd.c             |   5 +
 64 files changed, 4184 insertions(+), 595 deletions(-)
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/Makefile
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/ce.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/ce.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/core.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hw.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hw.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/mhi.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/mhi.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/pci.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/pci.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/wmi.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/wmi.h

