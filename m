Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F19B606A697
	for <ath12k@archiver.kernel.org>; Wed, 16 Dec 2026 20:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rBE+t3Vq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dD6hOs/o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SdFNqZd9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KwNOCxhWrZ0Hqr8LE00+/Jy+ibNiJO+PWEvdQhoQtZ8=; b=rBE+t3VqnIVXnY
	9TI/9Mw+rPPMJhdCx950LB9DUolHn1QTZnvVf4b5hILN4/kfRg7t9RHJOGj3MBU0kyW/oxZnNu+oT
	koI3j94vwV/yebzSYwiOSTEX1279VQDSKCs7fFOcd3tlKviVYIOJQ21VvQi2lJ++DTNClTF5FXi4O
	sO8WpL4SE65BEkE7W4jBYGZLtaKpItDsmygs77XLB/62V3osZ9TyHq5iroyR5sxQcWptEeN+dsn8H
	YPwTGiOea0R+4Thb2yMusFo91HVyKVU4YALUdkVdJJpY3I+sXyiw0Czfg7eacS/B2MgcAoQ4wlrBd
	gBDM0jQEvkoAJ8LSM+Sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvLi-0000000F3cX-0uOF;
	Wed, 16 Dec 2026 20:11:42 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvLf-0000000F3c9-1YR0
	for ath12k@lists.infradead.org;
	Wed, 16 Dec 2026 20:11:40 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6xIJ2040079
	for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 20:11:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KwNOCxhWrZ0Hqr8LE00+/Jy+ibNiJO+PWEvdQhoQtZ8=; b=dD6hOs/oR68Bs/G5
	c9l3QFAL5uAzwmHnAlqUaEeqBxJ1EXnDx1Tvt19wiZ/YgfRrsZqXTe/fSkvRu/X9
	K2J4r2YRHV/nUPe6my6yaEoNJdgmejyGgTZ9hImF8O3Rh7Klwlci8mzg6QcPW7uK
	YSm9ucJaYc4BEHFSpCTbIQDy6DCo+kdCow8TWISpfss2+5oOuPit+FTDkYWBD+Qs
	tewKZbrMb4HisDZzr97ndH7pyMRt98UZYOoIfbLp7hjywKUmblWlK+k2zM7K1XX/
	PAxMbINGme7OFoZESm6kJ7GuveCmirxiLB6qB+fZKR+vTTULORwARaGiLqyNOg8g
	CayofA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01c8e12-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 20:11:37 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so2166076eec.0
        for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 12:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797451896; x=1798056696; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KwNOCxhWrZ0Hqr8LE00+/Jy+ibNiJO+PWEvdQhoQtZ8=;
        b=SdFNqZd9RFRKc3wK2z4caO1y5F24VKlB4p9LtG8ORcWudGAVJEeBZsTXNSkcnYHFE2
         M42pv9oANkQxXfbjx7FHPcgrVBnu/ltxf8HlnDBCI6sf+itBdGBOCqdUIHt0PVe3SwqX
         1yeRfOJ6DDN8518vbiXFBf8K1vw/0/MiGWqFgQH5y01nCSIG75gvz6csOpzS1vGRvvLP
         RtXpIQoAP6Dj6X2zvFD9LwffX+skvAVa+8AztuuRY+nhhdX9YzmdLIvyKkh/D6Epgaij
         +hoaJRMRNtf7CbWE0XJ7XgxKE3cfcD4rQ7X6yM3EjDl+HCH69eAfdKlZWwD84TXGLpWM
         WZCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451896; x=1798056696;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KwNOCxhWrZ0Hqr8LE00+/Jy+ibNiJO+PWEvdQhoQtZ8=;
        b=pxsW9k9sjm8dwE5GLBZyfdeLs+ZIPQK8mlHA6OS1y+/4aaexO6QRRwLE70xXc1iHNM
         JS9qn+dt83UvgvZUvXg2OZdSSNNiVTiP+shs2Xrz8Zr8OoM41JrOT5vZmDhLFUyMy/bZ
         0I/VILERkmL/MHGi736SAjIfdXiP44c7gEH/Z6ic4TRu7Krmqcol0d0PNrxRmvUEUhJF
         bjeo8lkp7s7Of0D/iEk/RHYBeYRoDombTRv80V5ulcoMF7QHhIE04GTwbI7QnQrM31oa
         iNynGopL4cOHk0Yfb6A0pa4hk8xFm+xrJVX4bvhobh2MO5dc8skfvldcOtEzVkYXm7Ur
         KhUg==
X-Forwarded-Encrypted: i=1; AL+hErHaCyNywwa/waGyJe/TyHu6MjwdbwV+NeMU3UUdVFiuL+xKBJ5mxj/AyOOpaiM0DEWG84jT0+0=@lists.infradead.org
X-Gm-Message-State: AB4q+uGERZYb3lz3plcwMWOsiBGUHr5oBiClsX5OPIO0E1aGNTMUO3Ii
	mjAM7llgrNdaUuHlxwcik3qYc7g1kube0BRe+UuiMaHb405G+3VGVQOpPRv8KMV7L3gT/XNRmkX
	hY+Pt/BiWtwdDuBQAnghxzxlC60d0z+pevK0NDA0jireyPDFrrnSgMP5JORtSe+7H635JC3Pl
X-Gm-Gg: AZFdTZdjbs8xBuumshTiv+x5QKKgLlUbVtLcMarDoszIq+EtSsWm9B0+RpR9Z8aOXiz
	NrxSnPnjV03qi7ufS+aTihefeNIk8bYC+uGhymthjr9gwFqF7K45TgACAM2pIc1s7j76MyAf2vU
	L17IkXMW2RBGIvw6gYZ7MooHKWMDZeeXd8kjwCYDAffAEZcnCUUzDkiPndmwls8KocCvkJYPUFn
	ah5Cb2/tpfW3OPU0Odfn/sAFXCNAM5noRM0gJAvKPSiRMgJWuq+DByqQhUeRz9eQKyWw+T2clyo
	Hnq3hlqP3EYeHwxjAKu0BbPIdB2yVSzVzs9vxgowLJa47ZgeaoIuyOg4KKQk7U91kHy6ZG5/t1W
	QueCkd++C185LseJ8SOeCgBHjICkHTeCKiIg8kky4o2R0i3lUvJ/iIMVW4aTmo5cCRgZYLZtoob
	W0S9I6GWo7p7TgIvks+w+WgSZkEM+MCI8huZ0H7ycsqNrH
X-Received: by 2002:a05:7300:f691:b0:378:314:4042 with SMTP id 5a478bee46e88-38a57663874mr4475818eec.14.1797451896351;
        Wed, 16 Dec 2026 12:11:36 -0800 (PST)
X-Received: by 2002:a05:7300:f691:b0:378:314:4042 with SMTP id 5a478bee46e88-38a57663874mr4475783eec.14.1797451895672;
        Wed, 16 Dec 2026 12:11:35 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5fd0a24fsm4304210eec.16.2026.12.16.12.11.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 12:11:35 -0800 (PST)
Message-ID: <e89c50bb-7075-4a5b-9474-04423b2d8a72@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:11:34 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next] wifi: ath12k: Avoid unnecessary reference of hw
 object from ath12k radio object
To: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261212023521.570304-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261212023521.570304-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: W6TFcDtjc5cNcjb4Q-1wNMcnG3sVDoTt
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b22f079 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Jz05plQ0Ym8rbQgmYxQA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MCBTYWx0ZWRfX0HwqYw0dWKJn
 8+umCoOIge1ztS+hrf5cpZ7oqjabwtWBxEQw0DXaVYzzdsoOO+KvYXdpR777XoerTeCOYbeWOd9
 fpSnmRUZYqF+xkqVmrNfpNU6N7jj8B0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MCBTYWx0ZWRfX1RVP4VftlvP4
 7YkSf3IhTISq4vwffbw6TiYMoEnhuI89+EqKynEGkUUrBHJJV7gMT40kSbJ22xmNtOfyeVSHr+2
 DpETLba6lDEtk//r+JCOIPvzq1/9ElTggHmtq3EjWx8GVc8VwD9MvqC9SHXafruk8WF0EsQV2pW
 +J1aohoLxmy/SrHCBpHDLArtE+f6NX4mPsMYVYpaVVet3IjAbuRPFWfblHJrIP4A0pj7jYGzTBk
 y/zNOKHdLEnQykDV/XPaig5PRxWomyn5Uwo+UoUQU9Fvma92By8/mBPEyI5mml0XAOXx9F9asRL
 0Lsz4sv3Ro3mGq1YW6anc3NGXtZGfRdATacB4WOB6V2ufTHy1XAiRM5jZIHTet+8IccoV1oHuL3
 9v1JybpTz4hhfOfcMrrZHqXicmZa9rCfv6WLV7W0RM+8F3OaQfCkwqs0ZsPaxP4bRxCRd5Ng1mi
 R9AsXRVw1WHxBfML/sQ==
X-Proofpoint-ORIG-GUID: W6TFcDtjc5cNcjb4Q-1wNMcnG3sVDoTt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160080
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_121139_526732_6E6C1C12 
X-CRM114-Status: GOOD (  15.43  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/2026 6:35 PM, Karthikeyan Periyasamy wrote:
> Currently, the ieee80211_hw object (hw) is accessed through the ath12k
> radio object (ar). Avoid this unnecessary access, as hw is already
> available in this function.

My review agent notes this is not entirely accurate. In some of the places hw
is already available, but in other places you've changed the reference to use
ah->hw

> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
> ---
>  drivers/net/wireless/ath/ath12k/mac.c      | 23 +++++++++++-----------
>  drivers/net/wireless/ath/ath12k/wifi7/hw.c |  4 ++--
>  drivers/net/wireless/ath/ath12k/wmi.c      |  4 ++--
>  3 files changed, 16 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
> index fc0e30c5162a..5520079cba5d 100644
> --- a/drivers/net/wireless/ath/ath12k/mac.c
> +++ b/drivers/net/wireless/ath/ath12k/mac.c
> @@ -1189,18 +1189,19 @@ static int ath12k_mac_set_kickout(struct ath12k_link_vif *arvif)
>  
>  void ath12k_mac_peer_cleanup_all(struct ath12k *ar)
>  {
> +	struct ath12k_hw *ah = ath12k_ar_to_ah(ar);
>  	struct ath12k_dp_link_peer *peer, *tmp;
>  	struct ath12k_base *ab = ar->ab;
>  	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
>  	struct ath12k_link_vif *arvif, *tmp_vif;
> -	struct ath12k_dp_hw *dp_hw = &ar->ah->dp_hw;
> +	struct ath12k_dp_hw *dp_hw = &ah->dp_hw;
>  	struct ath12k_dp_peer *dp_peer = NULL;
>  	u16 peerid_index;
>  	struct list_head peers;
>  
>  	INIT_LIST_HEAD(&peers);
>  
> -	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
> +	lockdep_assert_wiphy(ah->hw->wiphy);
>  
>  	spin_lock_bh(&dp->dp_lock);
>  	list_for_each_entry_safe(peer, tmp, &dp->peers, list) {

for future cleanup:
my review agent notes that there is logic afterwards in this function the uses
pointer chains for objects that now have local pointers:
		ath12k_dp_arch_peer_delete(ar->ab->dp, ar->ah, arvif->bssid,
 					   NULL);


