Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307E2606A322
	for <ath12k@archiver.kernel.org>; Fri,  4 Dec 2026 15:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QZAONPj7;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CXr5NMmf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UhtKmxXr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vpMuE83eHrYGFKykc7PklAntCSG5nSIzWXk0TuVQyhU=; b=QZAONPj7Owd3FeiI9SRIwh6HmX
	OEQ+4Rx1lTCV7GQxnxCv3eD43UXMBvjLu4AytX9lJcL+MeJgKcBMp2cR1ErY93LQUFBqh3md4JGvS
	du0q3yWWP5cNNMEuwunOBF4+AJJ0U/K6PCSvAPN590VLiG/1rr1KNlOV3559Ndjp8kFaDVKEifdjJ
	IHUSNJJ7R9X5fKfx7Taqd1OA5JDWmTr+Fkq92+nk2ITAR1/mO8NC3Ev9YyTliEZFnm5RgGb627JVS
	De4hnUeCiREwSs3u8f8RhDd7pVwsSCZV+uqBaXucyk7t4RG/QJ9eqPF4BuexDT6sspLStAw9wjMTN
	w+7BiUCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZV9X-00000000kZ3-19Qr;
	Fri, 04 Dec 2026 15:24:51 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZV9P-00000000kYB-0wha
	for ath12k@lists.infradead.org;
	Fri, 04 Dec 2026 15:24:44 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4ER2sV3960711
	for <ath12k@lists.infradead.org>; Fri, 4 Dec 2026 15:24:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=vpMuE83eHrYGFKykc7PklAnt
	CSG5nSIzWXk0TuVQyhU=; b=CXr5NMmf/pIR11cLeSWoCB+yWvrMaUU6abNlRnjw
	xaOG2bGMdDv8kQinYIoMZNTvMGzBt6A/Y5EHDX+LLoo6d3k76Nne5DJCivU9UqjU
	4IXzbyiw7qC/Xie99fNI+/zlVZ7bd3JO3/wFeXpt630epJL10D6Pcn/FboMJt6PM
	m31lERKoX/5wlTuH41w/CdwF68aV20FWddZ4uwAw/lTf3vlthE5WHLD2aBBaKoCu
	YpS70PepWk2afGfMDSusAxb+vR0IV+HujmH/rfh5B7ld3vem9XKj5jL22XpSWjfd
	0T7xfHeptFT5cBer62lsLBBtFiDWC00Kd/U8qlxMSKcsIw==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s1va6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 04 Dec 2026 15:24:42 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67dcb5f084cso1838993d50.1
        for <ath12k@lists.infradead.org>; Fri, 04 Dec 2026 07:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796397881; x=1797002681; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vpMuE83eHrYGFKykc7PklAntCSG5nSIzWXk0TuVQyhU=;
        b=UhtKmxXrh5zbJWtTO2Um5BpxKh2eby0sVBNIPBWdd8/tuSnLKvxrHDqXahbkIfvrMx
         WMdpzAJzKyxq1ayBn4S7k+8CWv6KVVucRZVcX2LazoXJ1ZROl038oNO30v8r2f1yJfYN
         4tBqHNQkZGhfZ8iz4NPtMFy0owc37asEvUjLvDooU1iXSiXiw/6qzqymGNgXpmbA8hX/
         /7rsOQnZ6xBIjIyhKTN1N2PdTXYQ7itVQobXISc+4ipy/0kvfyqPf3h45ywNG/3KyKTm
         xlLbb9mCL9JYYwWSoi/PW9IOmkJdIYIasR0En1I4WdGCh+9sX78zX+neyNR4OMWI7Bos
         wR+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397881; x=1797002681;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vpMuE83eHrYGFKykc7PklAntCSG5nSIzWXk0TuVQyhU=;
        b=Y0CpZ5ykkNiQAOufyDAVqKWTUZMKYC8pkdRYs6oqxisNIoMMKQpE0gFFTnAYG2CM3l
         lp0nlormWAG0nREzA1z2B9siLYEj9EjfF8zi8YX2QffYT5E8lQPWXNvNoloXXUTTJcPb
         ptvt5MurUNmXH4nSCnJ2HGnVvdmfB5Iw5+24QfNgf55vwqj58ZP3B/bFJ1ykD9EBc5mS
         eEzSkgP2aMn8mPzk2kXOfhBgIolgzLfTNWY+QixRlXh5W2UpPg6QQSvqoiDmZdAAHbif
         2E8a2e7PONDK1z3YMnZ5YTUKycT/9ngRKFzLdX/RM2oNYxXbGA47jhRTzgnruXQp6JVp
         ViVQ==
X-Forwarded-Encrypted: i=1; AL+hErFpu1mtp2IXi1hAg3dKZ6ZcmvFg64EJ5r31hKTO3uDR3FyVvHi75C2ccjn9lMKXF7RmBKv/yAs=@lists.infradead.org
X-Gm-Message-State: AB4q+uGLDWqZVBnMje8hlIxUPUDpAkAeh0OJZCUwKIquMUEn3Xk/DkPn
	e1SCSddR5+L5GnalPVvEXBURqdcfTIF+gae1PCefLUH3NzhD4wZAvuhx8LxpctItVnPdY9wJU+i
	2mWc4l4fx8aK0fGePYH45kAB2CuPOJEnqgyvm7oYpCIe/tkqdkTwevtUD8V0FBOo4
X-Gm-Gg: AZFdTZc8PyiRxQywqbeBKWVQd1FYelFP9WRsmt5wfw7AD0exr4veQPkHUai+11DHebA
	7zmYd2bb3VwrGl1skFHfUwa6IE31eGu7wSF3XMYcJyaAVktE38HcjczPyvsvm3KvuA7YH9p9mCn
	qPR9BiauTZmM09eaGCV13I9j5trl+5Os1i73NCDVCJ8N9GIU80QsjzQZ4P1PRWz9isaJXUSPg77
	Hh5FY4UbwvamoeYue63vf/Hpdz+6xY1iHeRTgxD25s1Gx7dsZQsCoVkDEF07oIs/i/gqA0BoYXF
	Og1h1xcn2xIjaNfxDKhcTcYo+/wAMT8mBoSPv+bG92MeaY9CQsyt0NGndQaarN99aDz1wxAcmrh
	pzeNsewLNM1YZ+fLLmRLzMw/QBx1KBrXZAlxu/6+Mnsm6ijByCww/+YFT9dp5dQ==
X-Received: by 2002:a05:690e:4006:b0:67e:58f:5736 with SMTP id 956f58d0204a3-67f6eca41eamr927933d50.77.1796397881139;
        Fri, 04 Dec 2026 07:24:41 -0800 (PST)
X-Received: by 2002:a05:690e:4006:b0:67e:58f:5736 with SMTP id 956f58d0204a3-67f6eca41eamr927911d50.77.1796397880452;
        Fri, 04 Dec 2026 07:24:40 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2acc6esm65276305e9.14.2026.12.04.07.24.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:24:39 -0800 (PST)
Date: Fri, 4 Dec 2026 16:24:38 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
Cc: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Carl Huang <quic_cjhuang@quicinc.com>,
        Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
        Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
        Karthikeyan Periyasamy <quic_periyasa@quicinc.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>,
        Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
        Wen Gong <quic_wgong@quicinc.com>,
        P Praneesh <quic_ppranees@quicinc.com>,
        Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Subject: Re: [PATCH ath-next v2 4/4] wifi: ath12k: use ieee80211_rx_list() to
 deliver packets to mac80211
Message-ID: <axLbNqRL6dqaarFS@lore-desk>
References: <20261113-ath12k-rx-avoid-realloc-v2-0-46d186f8688b@oss.qualcomm.com>
 <20261113-ath12k-rx-avoid-realloc-v2-4-46d186f8688b@oss.qualcomm.com>
 <8f3969c6-3f95-4251-a628-c8239578d7d5@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="YveFCg1vkwcuAoYF"
Content-Disposition: inline
In-Reply-To: <8f3969c6-3f95-4251-a628-c8239578d7d5@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MSBTYWx0ZWRfX/ZYRMjmfrKt9
 eTkNJzTuc2BL6Fos1k7NYr/EwytqUk6cxNQEwTS5W3fOwvRsmn80zjVWrwJBSOEgxfyV6M6yfKz
 AYAJ+R1fQmdEloauinZ0v+DyCepfMgdFnoy92/nqQ1hqENxsRcLZLZ8Go6MFtDHtXtvW4qESGPJ
 aXXdwZ8cHnuH5zB37atb4h/yh/yxbuIP+EnHEqGjG28+CWwdIDo/driyVLgh1MJC7iZw6Dsez8B
 AfFbYS4B0NtI3AB2O4jHTuG7XYnJRp0psP9BLYtLAKehkQ25QZE48gmW2uqzn0BZ/4YIwWHeKbV
 BDhD1/Hc/vc3Iyv0+t19uLhbTSewuHbU7oD0o32zD04lrPEzKRrYlDTxdv/u7/kAPqJqjbjqTyV
 seuoHK7Lndj8QDtRpwd6dSFFzik+/0l+Qm/DEkgGSot1ZV/aMRgZ5tKLZwUdmItX45jXJMAfI5b
 r1Me20Ql7hhzGIj/VLA==
X-Proofpoint-ORIG-GUID: QYeIQ7ip98iJyY8fHcTl0WwD0-8bKhLz
X-Proofpoint-GUID: QYeIQ7ip98iJyY8fHcTl0WwD0-8bKhLz
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b12db3a cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=VKocS1VX_NnpdBhnEqcA:9 a=CjuIK1q_8ugA:10 a=nnwUs0Bb4toIsA4c468A:9
 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MSBTYWx0ZWRfX9feUddsj39R5
 LTXtakaKKREm+IaDNiPe/Chv61tUVnXpMUOha/eh9b1pkmFPrEvWqKMvkBzKWjam6m7+qjFqA7R
 PXfz74dmxEuhhjbpqZ48V8YTBfHSEUw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_072443_385816_375C8258 
X-CRM114-Status: GOOD (  32.66  )
X-Spam-Score: -1.5 (-)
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

--YveFCg1vkwcuAoYF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

>=20
>=20
> On 13-11-2026 20:21, Lorenzo Bianconi wrote:
> > Currently the regular rx path hands MSDUs to mac80211 one by one through
> > ieee80211_rx_napi(), and MSDUs spread over multiple rx buffers
> > (MSDU_CONTINUATION) are first linearized by
> > ath12k_wifi7_dp_rx_msdu_coalesce(), which may require a
> > pskb_expand_head() reallocation.
> >=20
> > Rework the receive path to collect processed frames on a list and
> > deliver them to mac80211 as a batch with ieee80211_rx_list(), feeding
> > the result to napi_gro_receive() once the received packets have been
> > processed. Delivering frames in batches improves the icache footprint
> > and lets GRO process more frames together.
> >=20
> > While at it, drop the linearization for multi-buffer MSDUs: chain the
> > continuation buffers on the head skb with frag_list and deliver a single
> > (possibly non-linear) skb per MSDU, running the per-frame processing
> > (h_ppdu, h_mpdu, link station lookup and rx_status copy) only on the
> > head.
> >=20
> > Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0=
_SILICONZ_UPSTREAM-3
> >=20
> > Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> > ---
> >   drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 257 +++++++++++++----=
---------
> >   1 file changed, 126 insertions(+), 131 deletions(-)
> >=20
> > diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/ne=
t/wireless/ath/ath12k/wifi7/dp_rx.c
> > index f151f7de5554..c51faac4eb20 100644
> > --- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> > +++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> > @@ -441,114 +441,28 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath1=
2k_pdev_dp *dp_pdev,
> >   	return 0;
> >   }
> > -static int ath12k_wifi7_dp_rx_msdu_coalesce(struct ath12k_hal *hal,
> > -					    struct sk_buff_head *msdu_list,
> > -					    struct sk_buff *first, struct sk_buff *last,
> > -					    u8 l3pad_bytes, int msdu_len,
> > -					    struct hal_rx_desc_data *rx_info)
> > -{
> > -	struct sk_buff *skb;
> > -	struct ath12k_skb_rxcb *rxcb =3D ATH12K_SKB_RXCB(first);
> > -	int buf_first_hdr_len, buf_first_len;
> > -	struct hal_rx_desc *ldesc;
> > -	int space_extra, rem_len, buf_len;
> > -	u32 hal_rx_desc_sz =3D hal->hal_desc_sz;
> > -	bool is_continuation;
> > -
> > -	/* As the msdu is spread across multiple rx buffers,
> > -	 * find the offset to the start of msdu for computing
> > -	 * the length of the msdu in the first buffer.
> > -	 */
> > -	buf_first_hdr_len =3D hal_rx_desc_sz + l3pad_bytes;
> > -	buf_first_len =3D DP_RX_BUFFER_SIZE - buf_first_hdr_len;
> > -
> > -	if (WARN_ON_ONCE(msdu_len <=3D buf_first_len)) {
> > -		skb_put(first, buf_first_hdr_len + msdu_len);
> > -		skb_pull(first, buf_first_hdr_len);
> > -		return 0;
> > -	}
> > -
> > -	ldesc =3D (struct hal_rx_desc *)last->data;
> > -	rxcb->is_first_msdu =3D rx_info->is_first_msdu;
> > -	rxcb->is_last_msdu =3D rx_info->is_last_msdu;
> > -
> > -	/* MSDU spans over multiple buffers because the length of the MSDU
> > -	 * exceeds DP_RX_BUFFER_SIZE - HAL_RX_DESC_SIZE. So assume the data
> > -	 * in the first buf is of length DP_RX_BUFFER_SIZE - HAL_RX_DESC_SIZE.
> > -	 */
> > -	skb_put(first, DP_RX_BUFFER_SIZE);
> > -	skb_pull(first, buf_first_hdr_len);
> > -
> > -	/* When an MSDU spread over multiple buffers MSDU_END
> > -	 * tlvs are valid only in the last buffer. Copy those tlvs.
> > -	 */
> > -	ath12k_dp_rx_desc_end_tlv_copy(hal, rxcb->rx_desc, ldesc);
> > -
> > -	space_extra =3D msdu_len - (buf_first_len + skb_tailroom(first));
> > -	if (space_extra > 0 &&
> > -	    (pskb_expand_head(first, 0, space_extra, GFP_ATOMIC) < 0)) {
> > -		/* Free up all buffers of the MSDU */
> > -		while ((skb =3D __skb_dequeue(msdu_list)) !=3D NULL) {
> > -			rxcb =3D ATH12K_SKB_RXCB(skb);
> > -			if (!rxcb->is_continuation) {
> > -				dev_kfree_skb_any(skb);
> > -				break;
> > -			}
> > -			dev_kfree_skb_any(skb);
> > -		}
> > -		return -ENOMEM;
> > -	}
> > -
> > -	rem_len =3D msdu_len - buf_first_len;
> > -	while ((skb =3D __skb_dequeue(msdu_list)) !=3D NULL && rem_len > 0) {
> > -		rxcb =3D ATH12K_SKB_RXCB(skb);
> > -		is_continuation =3D rxcb->is_continuation;
> > -		if (is_continuation)
> > -			buf_len =3D DP_RX_BUFFER_SIZE - hal_rx_desc_sz;
> > -		else
> > -			buf_len =3D rem_len;
> > -
> > -		if (buf_len > (DP_RX_BUFFER_SIZE - hal_rx_desc_sz)) {
> > -			WARN_ON_ONCE(1);
> > -			dev_kfree_skb_any(skb);
> > -			return -EINVAL;
> > -		}
> > -
> > -		skb_put(skb, buf_len + hal_rx_desc_sz);
> > -		skb_pull(skb, hal_rx_desc_sz);
> > -		skb_copy_from_linear_data(skb, skb_put(first, buf_len),
> > -					  buf_len);
> > -		dev_kfree_skb_any(skb);
> > -
> > -		rem_len -=3D buf_len;
> > -		if (!is_continuation)
> > -			break;
> > -	}
> > -
> > -	return 0;
> > -}
> > -
> >   static int ath12k_wifi7_dp_rx_process_msdu(struct ath12k_pdev_dp *dp_=
pdev,
> >   					   struct sk_buff *msdu,
> >   					   struct sk_buff_head *msdu_list,
> > -					   struct hal_rx_desc_data *rx_info)
> > +					   struct hal_rx_desc_data *rx_info,
> > +					   struct list_head *list)
> >   {
> > -	struct ath12k_dp *dp =3D dp_pdev->dp;
> > +	struct ieee80211_rx_status *rx_status =3D IEEE80211_SKB_RXCB(msdu);
> > +	struct ieee80211_rx_status *status =3D rx_info->rx_status;
> > +	struct ath12k_skb_rxcb *rxcb =3D ATH12K_SKB_RXCB(msdu);
> > +	struct sk_buff *last_buf, *frag_list =3D NULL;
> > +	struct ieee80211_link_sta *link_sta =3D NULL;
> >   	struct hal_rx_desc *rx_desc, *lrx_desc;
> > -	struct ath12k_skb_rxcb *rxcb;
> > -	struct sk_buff *last_buf;
> > +	int ret, msdu_len, rx_desc_headroom;
> > +	struct ath12k_dp *dp =3D dp_pdev->dp;
> >   	struct ath12k_hal *hal =3D dp->hal;
> > -	u8 l3_pad_bytes;
> > -	u16 msdu_len;
> > -	int ret;
> > -	u32 hal_rx_desc_sz =3D hal->hal_desc_sz;
> > +	struct ath12k_dp_peer *peer;
> >   	last_buf =3D ath12k_dp_rx_get_msdu_last_buf(msdu_list, msdu);
> >   	if (!last_buf) {
> >   		ath12k_warn(dp->ab,
> >   			    "No valid Rx buffer to access MSDU_END tlv\n");
> > -		ret =3D -EIO;
> > -		goto free_out;
> > +		return -EIO;
> >   	}
> >   	rx_desc =3D (struct hal_rx_desc *)msdu->data;
> > @@ -557,56 +471,131 @@ static int ath12k_wifi7_dp_rx_process_msdu(struc=
t ath12k_pdev_dp *dp_pdev,
> >   	ath12k_dp_extract_rx_desc_data(hal, rx_info, rx_desc, lrx_desc);
> >   	if (!rx_info->msdu_done) {
> >   		ath12k_warn(dp->ab, "msdu_done bit in msdu_end is not set\n");
> > -		ret =3D -EIO;
> > -		goto free_out;
> > +		return -EIO;
> >   	}
> > -	rxcb =3D ATH12K_SKB_RXCB(msdu);
> >   	rxcb->rx_desc =3D rx_desc;
> > +	rxcb->is_first_msdu =3D rx_info->is_first_msdu;
> > +	rxcb->is_last_msdu =3D rx_info->is_last_msdu;
> >   	msdu_len =3D rx_info->msdu_len;
> > -	l3_pad_bytes =3D rx_info->l3_pad_bytes;
> > +	rx_desc_headroom =3D hal->hal_desc_sz + rx_info->l3_pad_bytes;
> > +	/* When an MSDU spread over multiple buffers MSDU_END
> > +	 * tlvs are valid only in the last buffer. Copy those tlvs.
> > +	 */
> > +	if (rxcb->is_continuation)
> > +		ath12k_dp_rx_desc_end_tlv_copy(hal, rxcb->rx_desc, lrx_desc);
> >   	if (rxcb->is_frag) {
> > -		skb_pull(msdu, hal_rx_desc_sz);
> > -	} else if (!rxcb->is_continuation) {
> > -		if ((msdu_len + hal_rx_desc_sz) > DP_RX_BUFFER_SIZE) {
> > -			ret =3D -EINVAL;
> > -			ath12k_warn(dp->ab, "invalid msdu len %u\n", msdu_len);
> > -			ath12k_dbg_dump(dp->ab, ATH12K_DBG_DATA, NULL, "", rx_desc,
> > -					sizeof(*rx_desc));
> > -			goto free_out;
> > -		}
> > -		skb_put(msdu, hal_rx_desc_sz + l3_pad_bytes + msdu_len);
> > -		skb_pull(msdu, hal_rx_desc_sz + l3_pad_bytes);
> > +		skb_pull(msdu, hal->hal_desc_sz);
> >   	} else {
> > -		ret =3D ath12k_wifi7_dp_rx_msdu_coalesce(hal, msdu_list,
> > -						       msdu, last_buf,
> > -						       l3_pad_bytes, msdu_len,
> > -						       rx_info);
> > -		if (ret) {
> > -			ath12k_warn(dp->ab,
> > -				    "failed to coalesce msdu rx buffer%d\n", ret);
> > -			goto free_out;
> > +		if (!rxcb->is_continuation &&
> > +		    msdu_len + hal->hal_desc_sz > DP_RX_BUFFER_SIZE) {
> > +			ath12k_warn(dp->ab, "invalid msdu len %u\n", msdu_len);
> > +			ath12k_dbg_dump(dp->ab, ATH12K_DBG_DATA, NULL, "",
> > +					rx_desc, sizeof(*rx_desc));
> > +			return -EINVAL;
> >   		}
> > +
> > +		if (!rxcb->is_continuation ||
> > +		    msdu_len <=3D DP_RX_BUFFER_SIZE - rx_desc_headroom)
> > +			skb_put(msdu, rx_desc_headroom + msdu_len);
> > +		else
> > +			skb_put(msdu, DP_RX_BUFFER_SIZE);
> > +		skb_pull(msdu, rx_desc_headroom);
> >   	}
> > -	if (unlikely(!ath12k_dp_rx_check_nwifi_hdr_len_valid(dp, msdu,
> > -							     rx_info))) {
> > -		ret =3D -EINVAL;
> > -		goto free_out;
> > +	if (!rxcb->is_frag && rxcb->is_continuation) {
> > +		unsigned int frag_len =3D 0, truesize =3D 0;
> > +		struct sk_buff *skb, *last_frag;
> > +
> > +		/* The MSDU is spread across multiple rx buffers */
> > +		msdu_len -=3D (DP_RX_BUFFER_SIZE - rx_desc_headroom);
> > +
> > +		while (msdu_len > 0) {
> > +			struct ath12k_skb_rxcb *cb;
> > +			int len;
> > +
> > +			skb =3D __skb_dequeue(msdu_list);
> > +			if (!skb) {
> > +				WARN_ON_ONCE(msdu_len > 0);
> > +				goto free_frag_list;
> > +			}
> > +
> > +			cb =3D ATH12K_SKB_RXCB(skb);
> > +			if (cb->is_continuation)
> > +				len =3D DP_RX_BUFFER_SIZE - hal->hal_desc_sz;
> > +			else
> > +				len =3D msdu_len;
> > +
> > +			if (len > DP_RX_BUFFER_SIZE - hal->hal_desc_sz) {
> > +				dev_kfree_skb_any(skb);
> > +				goto free_frag_list;
> > +			}
> > +
> > +			skb_put(skb, len + hal->hal_desc_sz);
> > +			skb_pull(skb, hal->hal_desc_sz);
> > +
> > +			if (!frag_list)
> > +				frag_list =3D skb;
> > +			else
> > +				last_frag->next =3D skb;
> > +
> > +			skb->next =3D NULL;
> > +			last_frag =3D skb;
> > +
> > +			msdu_len -=3D len;
> > +			frag_len +=3D skb->len;
> > +			truesize +=3D skb->truesize;
> > +			if (!cb->is_continuation)
> > +				break;
> > +		}
> > +
> > +		if (frag_list) {
> > +			skb_shinfo(msdu)->frag_list =3D frag_list;
> > +			msdu->data_len =3D frag_len;
> > +			msdu->len +=3D frag_len;
> > +			msdu->truesize +=3D truesize;
> > +			msdu->next =3D NULL;
> > +		}
>=20
> nit: This multi-buffer MSDU processingt and frag_list preparation along w=
ith
> the clean ups can be better done in a separate function?

ack, I will fix it in v3.

Regards,
Lorenzo

>=20

--YveFCg1vkwcuAoYF
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxLbNgAKCRA6cBh0uS2t
rHk+AP9eBbLibzTg59F8yBjLl90WQdrKrZgiy/txZmY4VDCIGAEAgcTSOqLtO1ut
M2O8cVQor8POgh0HCriOFo73n0pxGwA=
=ayLZ
-----END PGP SIGNATURE-----

--YveFCg1vkwcuAoYF--

