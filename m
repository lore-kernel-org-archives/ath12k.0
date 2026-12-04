Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A11A606A32C
	for <ath12k@archiver.kernel.org>; Fri,  4 Dec 2026 14:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DniF/49o;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A1NzpTql;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FRjCv4Il
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KqlOWUdjGqR15UA2ZbU9MTCCD9z3DNavcQfXGxqmp70=; b=DniF/49oTGwbYwUGLEbT6JYo6G
	8vcuc76gJ0psTCEuZVP4KfqFGg2XiFfEEkV16hdC8jHV8X7Z/uSy106VvRoLWzXlZ9jjOzEA45m1d
	Z5trS9xyp+7uixx9NmTRukarByrNj0R1YaZ+LYJDX8hyE6oBTCNf/0V3wL3Kt0RWMPN/DEgg0Oir/
	/urVOTR6jGmZHJAwilTrF0yuP0+IZYsUTQ7MD59tCUMd4wSZfkThsyOxLSXl9TWE73Wb3dTdzC/ph
	tgbrPhgCvOnoW5zBqU0N53ORhc559liDqNsjhPCmEXzC5Pt9zPT1yPPRJ9c0MKmotWi9NHWjOoLDo
	u4PDdWpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUWI-00000000eho-2dnz;
	Fri, 04 Dec 2026 14:44:18 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUVm-00000000ebK-1WXt
	for ath12k@lists.infradead.org;
	Fri, 04 Dec 2026 14:44:07 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQo1l1241328
	for <ath12k@lists.infradead.org>; Fri, 4 Dec 2026 14:43:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=KqlOWUdjGqR15UA2ZbU9MTCC
	D9z3DNavcQfXGxqmp70=; b=A1NzpTqlfLqK3BC6jWQoEFcQ3EEmJN/mvVO0cKwz
	TsrraAIiVT2WQTH3yGqpyaQOxm8TUMqBxvnnZvHzvKEaZ0MucYBPt9SmA/2HhQzL
	RwlQsS74Dqgzm6XIJsHfFWQsET4sZQBCEztXJkrD8Ao8USFiIV6SKvdbsOG/FWRD
	aXknVNRpzlHAAcZfS+ifGZrop6Oyc8nTkk0aMpYLxukGCRanILInguvVW5h6L4fF
	/nENfN/BfBwo1vKLUrV6ZrdnWteCnowZRmbGFbOf8zAXr8Q4VZ1I8PQGo9HBTANQ
	WcVd7lS5Kzuh4EZs3fEWFrZKmQgniOB5TEOEp1rQp81mrA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7psqa5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 04 Dec 2026 14:43:45 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94975041698so500560585a.0
        for <ath12k@lists.infradead.org>; Fri, 04 Dec 2026 06:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796395424; x=1797000224; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KqlOWUdjGqR15UA2ZbU9MTCCD9z3DNavcQfXGxqmp70=;
        b=FRjCv4IlzHIuUdVzL2R8BYHPhXN0j/clO2Q2uj89MYfHyBWEMpYc03QRzWJjSadZ4o
         tOqxZs2mo5F7EYacbiIrQAgj3yxIrvOdfQQI6FWrG4sY1r5XTFCLou/zUrA4QAMwvASd
         2hS1+n6+FmluKovT9zlsLTuQEBs9LKn3aBt5QGZcl+7Y6GH6b0NFhc2lXHyqDj0DQuqt
         5ZgeEqHNjJXhWQWegpEQReM4+iy+QSq6/Vb4SxrZ/xfu4hQRClDG4wGvWHjoQBTe7BpS
         KEGNeErH/Y1vh+Dj2gM/uhmCXwJT7fa8GJbujj+Bb94zB81hNhLFOYSmydp4/CJ1y+H3
         JHWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395424; x=1797000224;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KqlOWUdjGqR15UA2ZbU9MTCCD9z3DNavcQfXGxqmp70=;
        b=2xFux5IxoC2yQA0fVAVfD05xXGk6GEDooOX/CiMS3NEJusCRS962liYImQYoUCrY4Y
         urExmRqbyGCdVWBw5LsA8u5HtUnBp5Q4q1MZS0Lzfn9yFY+96/vQRNWmhGUzZxBvtm5q
         RrAsgquP1Ca+1bbKZC3lru18V6XYpGzMisWb4wiJ3RBWVAlYqoFtk+Fl7l6fEdRIqess
         oHC3NIIFleD9xyfAyvtgMGx2wKOhJEpLasdGDBpwijGvwWA/o1U2RG00C8HPqD1Y7ubf
         zOPgfysEJc60ZgMT8LvJ4kJppou0gOb5kl4UB2bLv67bNPnQqMHkdvqv3uPGrq7xm8Ua
         TplQ==
X-Forwarded-Encrypted: i=1; AL+hErFILY1ZpCkDUz34UY0vJ6rJSTaOqvjNnuD/UJ9SbGTXAO+qP5QDvU55rMgIpPPSCF0H6Q/+BD8=@lists.infradead.org
X-Gm-Message-State: APuU4Z/HO+VdZxyQzeFiyClaRD5WydXnE0WtVGEBzdp2UMGSBtOngRc7
	d4cMjn42lyf5f8nIwtBqlnvxFKPrQWa2hRtF2QjPXG81f9xyq9nLM4defrVySKcRwpEuZ6qod4t
	rDRO13Hm7gN4cRg+jmj+FP4LJ3nFd+5Y1n+wrwzzCkyUQ5lBe7YQ7p4ZvLCwfGzJz
X-Gm-Gg: AZFdTZe1rNsNkk5xFYCg3EV81Prgr8gMHZb3x/DJtmzFjJxbnCdoWyUvUkvt56i8PPi
	21PQ2oZcJXFcb8WV9fYAz/D4c/lBx3mra7D/Ap76ZxfhZaHNbE/JZyu5awtBpWgVTAtHQ84YUNT
	AU0elTmk20ugxJJ3l5s7utmdN74mTMWXifj9xTV+xs+6PAkfJ4QkPcosM5dycHe2s4Z35VHxQ+e
	88i4/H84ued5Xci/zDEEjRG3gDxfIW3u5ojW7wt/WZ2qk1cSVyjBI0bifuc8pV5x0f+FIeYc+ED
	uR+JJCuVEsGvV6j23g+fNuCI6rDYy1N1fgFEj9JTjR0MO/YpfTAco0gZ1Swt+jgLsuNnXDqOMsG
	P4AqnAfkcKCtxKoaGYQdsjJ28C1awZUkFk5iK45Cde9CG33EZtD3gFj4Hllvmnw==
X-Received: by 2002:a05:620a:6e82:20b0:94a:7620:2b91 with SMTP id af79cd13be357-94a762036e2mr543970385a.34.1796395423368;
        Fri, 04 Dec 2026 06:43:43 -0800 (PST)
X-Received: by 2002:a05:620a:6e82:20b0:94a:7620:2b91 with SMTP id af79cd13be357-94a762036e2mr543966285a.34.1796395422612;
        Fri, 04 Dec 2026 06:43:42 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380acfsm126319966b.27.2026.12.04.06.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:43:41 -0800 (PST)
Date: Fri, 4 Dec 2026 15:43:41 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org
Subject: Re: [PATCH ath-current v4] wifi: ath12k: fix DMA direction for
 re-injected Rx buffers
Message-ID: <axLRnLqrYOX34xnQ@lore-desk>
References: <20261115-ath12k-fix-dma-mapping-for-reinject-packets-v4-1-27efef2890f8@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Dlm3l+ocw/dOCERS"
Content-Disposition: inline
In-Reply-To: <20261115-ath12k-fix-dma-mapping-for-reinject-packets-v4-1-27efef2890f8@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX/1MpSp57w1Rr
 zkZbS0AWsYbSOZGQNHwxhjTqZjagpJXB+6gZ2ls0BIZ2t+KKR6Y4ai7zrswoPFtF7dlzH6P8qR9
 BGo/RCzjnCuIebz+U/kbXsF93M4HgcxFWW/puI/5EDadF0m7ttGer+yKdUKnEnhZieQquzyJPvr
 BPCFI4SUcSMLCFmvxVEzPFZ9keCg4+BhEPeRGvn23/8MGYQti62E6cCAomyCuwh371ieDJlemzI
 gUpFpbPc8b6ABl+7LWB1sd/ez5PtXMvHdaiNgVcXbDgna69iqi2Fswn58JFgMcRHnYyR+bKGdsQ
 B4qYmVSTTk6uTCs32IyYI+by2qJfu7UjxNxpbqw6RXW94eB4graahAFXR80EL9aHcNeV1K8ijb4
 Vppd6rZ8/SKY7j+d+PGIKS0Nnz9nTPukm4wfzW6ab0+ybQWRgp28dVycEocN0R4tQfTXcVUodMS
 HTCngt6XXug6/T8F4iw==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b12d1a1 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=gruNMq5QYqUpZysPOzoA:9 a=CjuIK1q_8ugA:10
 a=YWxQxsnP8eegJHUgrdAA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX/F2O5J2HvQ32
 YncH7liA4s6Gvu7bQSLZYY/v/CbJdPysrn2SxoKRwxLoDO+K2RKIcCGV/esIVJIluKKEktL7hAH
 rxnrOK2CrwP1DrsiTj3c7Z9pj94aMb0=
X-Proofpoint-ORIG-GUID: tbS7aWvVpzbmoaqVjBGaBWjGsH8ogZgh
X-Proofpoint-GUID: tbS7aWvVpzbmoaqVjBGaBWjGsH8ogZgh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_064359_998837_11E9CABA 
X-CRM114-Status: GOOD (  29.38  )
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--Dlm3l+ocw/dOCERS
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Defragmented MPDUs that are re-injected into the REO are mapped with
> DMA_TO_DEVICE, but all the Rx reap and teardown paths unmap them with
> DMA_FROM_DEVICE. The DMA API requires the unmap direction to match the
> map direction, so this violates the contract.
>=20
> The mapping actually spans both directions, since the host has written
> the buffer before the REO reads it and the buffer is read back by the
> host afterwards, so DMA_BIDIRECTIONAL is the correct choice.
>=20
> Add a common ath12k_dp_unmap_rx_buf() helper that selects
> DMA_BIDIRECTIONAL for re-injected buffers, identified by the existing
> ath12k_skb_rxcb::is_frag flag, and DMA_FROM_DEVICE otherwise, then use it
> in all the Rx reap and cleanup paths. Map and unmap the re-injected buffer
> with DMA_BIDIRECTIONAL consistently.
>=20
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_S=
ILICONZ_UPSTREAM-3

Hi Jeff,

do you have any update about this fix? Thanks in advance.

Regards,
Lorenzo

>=20
> Fixes: 33322e3ef074 ("wifi: ath12k: change DMA direction while mapping re=
injected packets")
> Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> ---
> Changes in v4:
> - Rebase on top of ath-current branch in order to fix conflicts.
> - Link to v3: https://lore.kernel.org/r/20261023-ath12k-fix-dma-mapping-f=
or-reinject-packets-v3-1-443f9e13bbc9@oss.qualcomm.com
>=20
> Changes in v3:
> - Set ATH12K_SKB_RXCB()->paddr before err_unmap_dma condition in
>   ath12k_wifi7_dp_rx_h_defrag_reo_reinject().
> - Link to v2: https://lore.kernel.org/r/20261023-ath12k-fix-dma-mapping-f=
or-reinject-packets-v2-1-9f436a26dd72@oss.qualcomm.com
>=20
> Changes in v2:
> - Rely on ath12k_skb_rxcb is_frag field and drop reinjected one.
> - Link to v1: https://lore.kernel.org/r/20261017-ath12k-fix-dma-mapping-f=
or-reinject-packets-v1-1-b94860e18ba4@oss.qualcomm.com
> ---
>  drivers/net/wireless/ath/ath12k/dp.c           |  6 ++---
>  drivers/net/wireless/ath/ath12k/dp_mon.c       |  5 ++--
>  drivers/net/wireless/ath/ath12k/dp_rx.c        |  3 +--
>  drivers/net/wireless/ath/ath12k/dp_rx.h        | 11 ++++++++
>  drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c | 17 +++---------
>  drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c  | 37 ++++++++------------=
------
>  6 files changed, 31 insertions(+), 48 deletions(-)
>=20
> diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/=
ath/ath12k/dp.c
> index 83f9edfabf69..5ef4cf8b9b39 100644
> --- a/drivers/net/wireless/ath/ath12k/dp.c
> +++ b/drivers/net/wireless/ath/ath12k/dp.c
> @@ -5,6 +5,7 @@
>   */
> =20
>  #include "core.h"
> +#include "dp_rx.h"
>  #include "dp_tx.h"
>  #include "hif.h"
>  #include "hal.h"
> @@ -1003,10 +1004,7 @@ static void ath12k_dp_cc_cleanup(struct ath12k_bas=
e *ab)
>  					continue;
> =20
>  				if (!ATH12K_SKB_RXCB(skb)->unmapped)
> -					dma_unmap_single(ab->dev,
> -							 ATH12K_SKB_RXCB(skb)->paddr,
> -							 skb->len + skb_tailroom(skb),
> -							 DMA_FROM_DEVICE);
> +					ath12k_dp_unmap_rx_buf(dp, skb);
>  				dev_kfree_skb_any(skb);
>  			}
> =20
> diff --git a/drivers/net/wireless/ath/ath12k/dp_mon.c b/drivers/net/wirel=
ess/ath/ath12k/dp_mon.c
> index ae14e118fe36..3d9092ff9353 100644
> --- a/drivers/net/wireless/ath/ath12k/dp_mon.c
> +++ b/drivers/net/wireless/ath/ath12k/dp_mon.c
> @@ -5,6 +5,7 @@
>   */
> =20
>  #include "dp_mon.h"
> +#include "dp_rx.h"
>  #include "debug.h"
>  #include "dp_tx.h"
>  #include "peer.h"
> @@ -558,9 +559,7 @@ ath12k_dp_mon_parse_status_buf(struct ath12k_pdev_dp =
*dp_pdev,
>  		return 0;
>  	}
> =20
> -	dma_unmap_single(ab->dev, ATH12K_SKB_RXCB(msdu)->paddr,
> -			 msdu->len + skb_tailroom(msdu),
> -			 DMA_FROM_DEVICE);
> +	ath12k_dp_unmap_rx_buf(dp, msdu);
> =20
>  	offset =3D packet_info->dma_length + ATH12K_MON_RX_DOT11_OFFSET;
>  	if (ath12k_dp_pkt_set_pktlen(msdu, offset)) {
> diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.c b/drivers/net/wirele=
ss/ath/ath12k/dp_rx.c
> index 36be543b7c50..7853d215d81b 100644
> --- a/drivers/net/wireless/ath/ath12k/dp_rx.c
> +++ b/drivers/net/wireless/ath/ath12k/dp_rx.c
> @@ -185,8 +185,7 @@ static int ath12k_dp_rxdma_mon_buf_ring_free(struct a=
th12k_base *ab,
>  		/* TODO: Understand where internal driver does this dma_unmap
>  		 * of rxdma_buffer.
>  		 */
> -		dma_unmap_single(ab->dev, ATH12K_SKB_RXCB(skb)->paddr,
> -				 skb->len + skb_tailroom(skb), DMA_FROM_DEVICE);
> +		ath12k_dp_unmap_rx_buf(ath12k_ab_to_dp(ab), skb);
>  		dev_kfree_skb_any(skb);
>  	}
> =20
> diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.h b/drivers/net/wirele=
ss/ath/ath12k/dp_rx.h
> index 82700474548a..7e1f12c68316 100644
> --- a/drivers/net/wireless/ath/ath12k/dp_rx.h
> +++ b/drivers/net/wireless/ath/ath12k/dp_rx.h
> @@ -187,6 +187,17 @@ void ath12k_dp_extract_rx_desc_data(struct ath12k_ha=
l *hal,
>  	hal->ops->extract_rx_desc_data(rx_info, rx_desc, ldesc);
>  }
> =20
> +static inline void ath12k_dp_unmap_rx_buf(struct ath12k_dp *dp,
> +					  struct sk_buff *skb)
> +{
> +	struct ath12k_skb_rxcb *rxcb =3D ATH12K_SKB_RXCB(skb);
> +	enum dma_data_direction dir;
> +
> +	dir =3D rxcb->is_frag ? DMA_BIDIRECTIONAL : DMA_FROM_DEVICE;
> +	dma_unmap_single(dp->dev, rxcb->paddr, skb->len + skb_tailroom(skb),
> +			 dir);
> +}
> +
>  void ath12k_dp_rx_h_undecap(struct ath12k_pdev_dp *dp_pdev, struct sk_bu=
ff *msdu,
>  			    enum hal_encrypt_type enctype,
>  			    bool decrypted,
> diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c b/drivers/net=
/wireless/ath/ath12k/wifi7/dp_mon.c
> index 1e29c13ad66d..2327ac05e073 100644
> --- a/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c
> +++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c
> @@ -2722,10 +2722,7 @@ ath12k_wifi7_dp_rx_mon_mpdu_pop(struct ath12k *ar,=
 int mac_id,
>  				drop_mpdu =3D true;
>  			}
>  			if (!rxcb->unmapped) {
> -				dma_unmap_single(ar->ab->dev, rxcb->paddr,
> -						 msdu->len +
> -						 skb_tailroom(msdu),
> -						 DMA_FROM_DEVICE);
> +				ath12k_dp_unmap_rx_buf(dp, msdu);
>  				rxcb->unmapped =3D 1;
>  			}
>  			if (drop_mpdu) {
> @@ -3135,9 +3132,7 @@ ath12k_wifi7_dp_rx_reap_mon_status_ring(struct ath1=
2k_base *ab, int mac_id,
>  				idr_remove(&rx_ring->bufs_idr, buf_id);
>  				spin_unlock_bh(&rx_ring->idr_lock);
> =20
> -				dma_unmap_single(ab->dev, rxcb->paddr,
> -						 skb->len + skb_tailroom(skb),
> -						 DMA_FROM_DEVICE);
> +				ath12k_dp_unmap_rx_buf(dp, skb);
> =20
>  				dev_kfree_skb_any(skb);
>  				pmon->buf_state =3D DP_MON_STATUS_REPLINISH;
> @@ -3148,9 +3143,7 @@ ath12k_wifi7_dp_rx_reap_mon_status_ring(struct ath1=
2k_base *ab, int mac_id,
>  			idr_remove(&rx_ring->bufs_idr, buf_id);
>  			spin_unlock_bh(&rx_ring->idr_lock);
> =20
> -			dma_unmap_single(ab->dev, rxcb->paddr,
> -					 skb->len + skb_tailroom(skb),
> -					 DMA_FROM_DEVICE);
> +			ath12k_dp_unmap_rx_buf(dp, skb);
> =20
>  			if (ath12k_dp_pkt_set_pktlen(skb, RX_MON_STATUS_BUF_SIZE)) {
>  				dev_kfree_skb_any(skb);
> @@ -3292,9 +3285,7 @@ ath12k_wifi7_dp_mon_srng_process(struct ath12k_pdev=
_dp *pdev_dp, int *budget,
>  		}
> =20
>  		rxcb =3D ATH12K_SKB_RXCB(skb);
> -		dma_unmap_single(ab->dev, rxcb->paddr,
> -				 skb->len + skb_tailroom(skb),
> -				 DMA_FROM_DEVICE);
> +		ath12k_dp_unmap_rx_buf(dp, skb);
> =20
>  		end_reason =3D u32_get_bits(info0, HAL_MON_DEST_INFO0_END_REASON);
> =20
> diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/=
wireless/ath/ath12k/wifi7/dp_rx.c
> index a32c804403e8..f9abcd047a8a 100644
> --- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> +++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> @@ -741,11 +741,7 @@ int ath12k_wifi7_dp_rx_process(struct ath12k_dp *dp,=
 int ring_id,
> =20
>  		list_add_tail(&desc_info->list, &rx_desc_used_list[device_id]);
> =20
> -		rxcb =3D ATH12K_SKB_RXCB(msdu);
> -		dma_unmap_single(partner_dp->dev, rxcb->paddr,
> -				 msdu->len + skb_tailroom(msdu),
> -				 DMA_FROM_DEVICE);
> -
> +		ath12k_dp_unmap_rx_buf(partner_dp, msdu);
>  		num_buffs_reaped[device_id]++;
>  		dp->device_stats.reo_rx[ring_id][dp->device_id]++;
> =20
> @@ -761,6 +757,7 @@ int ath12k_wifi7_dp_rx_process(struct ath12k_dp *dp, =
int ring_id,
>  		msdu_info =3D &desc->rx_msdu_info;
>  		mpdu_info =3D &desc->rx_mpdu_info;
> =20
> +		rxcb =3D ATH12K_SKB_RXCB(msdu);
>  		rxcb->is_first_msdu =3D !!(le32_to_cpu(msdu_info->info0) &
>  					 RX_MSDU_DESC_INFO0_FIRST_MSDU_IN_MPDU);
>  		rxcb->is_last_msdu =3D !!(le32_to_cpu(msdu_info->info0) &
> @@ -906,10 +903,12 @@ static int ath12k_wifi7_dp_rx_h_defrag_reo_reinject=
(struct ath12k_dp *dp,
> =20
>  	buf_paddr =3D dma_map_single(dp->dev, defrag_skb->data,
>  				   defrag_skb->len + skb_tailroom(defrag_skb),
> -				   DMA_TO_DEVICE);
> +				   DMA_BIDIRECTIONAL);
>  	if (dma_mapping_error(dp->dev, buf_paddr))
>  		return -ENOMEM;
> =20
> +	ATH12K_SKB_RXCB(defrag_skb)->paddr =3D buf_paddr;
> +
>  	spin_lock_bh(&dp->rx_desc_lock);
>  	desc_info =3D list_first_entry_or_null(&dp->rx_desc_free_list,
>  					     struct ath12k_rx_desc_info,
> @@ -927,8 +926,6 @@ static int ath12k_wifi7_dp_rx_h_defrag_reo_reinject(s=
truct ath12k_dp *dp,
>  	list_del(&desc_info->list);
>  	spin_unlock_bh(&dp->rx_desc_lock);
> =20
> -	ATH12K_SKB_RXCB(defrag_skb)->paddr =3D buf_paddr;
> -
>  	ath12k_wifi7_hal_rx_buf_addr_info_set(&msdu0->buf_addr_info, buf_paddr,
>  					      desc_info->cookie,
>  					      HAL_RX_BUF_RBM_SW3_BM);
> @@ -995,8 +992,8 @@ static int ath12k_wifi7_dp_rx_h_defrag_reo_reinject(s=
truct ath12k_dp *dp,
>  	list_add_tail(&desc_info->list, &dp->rx_desc_free_list);
>  	spin_unlock_bh(&dp->rx_desc_lock);
>  err_unmap_dma:
> -	dma_unmap_single(dp->dev, buf_paddr, defrag_skb->len + skb_tailroom(def=
rag_skb),
> -			 DMA_TO_DEVICE);
> +	ath12k_dp_unmap_rx_buf(dp, defrag_skb);
> +
>  	return ret;
>  }
> =20
> @@ -1298,7 +1295,6 @@ ath12k_wifi7_dp_process_rx_err_buf(struct ath12k_pd=
ev_dp *dp_pdev,
>  	struct ath12k_dp *dp =3D dp_pdev->dp;
>  	struct ath12k_hal *hal =3D dp->hal;
>  	struct sk_buff *msdu;
> -	struct ath12k_skb_rxcb *rxcb;
>  	struct hal_rx_desc_data rx_info;
>  	struct hal_rx_desc *rx_desc;
>  	u16 msdu_len;
> @@ -1328,11 +1324,7 @@ ath12k_wifi7_dp_process_rx_err_buf(struct ath12k_p=
dev_dp *dp_pdev,
>  	desc_info->skb =3D NULL;
> =20
>  	list_add_tail(&desc_info->list, used_list);
> -
> -	rxcb =3D ATH12K_SKB_RXCB(msdu);
> -	dma_unmap_single(dp->dev, rxcb->paddr,
> -			 msdu->len + skb_tailroom(msdu),
> -			 DMA_FROM_DEVICE);
> +	ath12k_dp_unmap_rx_buf(dp, msdu);
> =20
>  	if (drop) {
>  		dev_kfree_skb_any(msdu);
> @@ -1379,7 +1371,6 @@ static int ath12k_dp_h_msdu_buffer_type(struct ath1=
2k_dp *dp,
>  					struct hal_reo_dest_ring *desc)
>  {
>  	struct ath12k_rx_desc_info *desc_info;
> -	struct ath12k_skb_rxcb *rxcb;
>  	struct sk_buff *msdu;
>  	u64 desc_va;
> =20
> @@ -1410,9 +1401,7 @@ static int ath12k_dp_h_msdu_buffer_type(struct ath1=
2k_dp *dp,
>  	msdu =3D desc_info->skb;
>  	desc_info->skb =3D NULL;
>  	list_add_tail(&desc_info->list, list);
> -	rxcb =3D ATH12K_SKB_RXCB(msdu);
> -	dma_unmap_single(dp->dev, rxcb->paddr, msdu->len + skb_tailroom(msdu),
> -			 DMA_FROM_DEVICE);
> +	ath12k_dp_unmap_rx_buf(dp, msdu);
>  	dev_kfree_skb_any(msdu);
> =20
>  	return 0;
> @@ -1998,12 +1987,7 @@ int ath12k_wifi7_dp_rx_process_wbm_err(struct ath1=
2k_dp *dp,
>  		}
> =20
>  		list_add_tail(&desc_info->list, &rx_desc_used_list[device_id]);
> -
> -		rxcb =3D ATH12K_SKB_RXCB(msdu);
> -		dma_unmap_single(partner_dp->dev, rxcb->paddr,
> -				 msdu->len + skb_tailroom(msdu),
> -				 DMA_FROM_DEVICE);
> -
> +		ath12k_dp_unmap_rx_buf(partner_dp, msdu);
>  		num_buffs_reaped[device_id]++;
>  		total_num_buffs_reaped++;
> =20
> @@ -2017,6 +2001,7 @@ int ath12k_wifi7_dp_rx_process_wbm_err(struct ath12=
k_dp *dp,
>  		}
> =20
>  		msdu_data =3D (struct hal_rx_desc *)msdu->data;
> +		rxcb =3D ATH12K_SKB_RXCB(msdu);
>  		rxcb->err_rel_src =3D err_info.err_rel_src;
>  		rxcb->err_code =3D err_info.err_code;
>  		rxcb->is_first_msdu =3D err_info.first_msdu;
>=20
> ---
> base-commit: b1ed5a45b994a6473ca1cf34f35a1bf87f1d8e2a
> change-id: 20261014-ath12k-fix-dma-mapping-for-reinject-packets-2eab34ca5=
acc
>=20
> Best regards,
> --=20
> Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20

--Dlm3l+ocw/dOCERS
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxLRnQAKCRA6cBh0uS2t
rDl4AP9kRU/UPyxxgxPa432skV1Cbg5p6BUqtO3Zc5bIcsCxUgD+NOv8GkjmU1by
tv0mLyb78sfGYecJTjyvyZMI+YsCOAQ=
=lcd4
-----END PGP SIGNATURE-----

--Dlm3l+ocw/dOCERS--

