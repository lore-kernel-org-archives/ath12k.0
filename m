Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50E6606A31D
	for <ath12k@archiver.kernel.org>; Tue, 15 Dec 2026 10:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3ZhDabJJ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M//sx89c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b6WnxMkL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zg5WEbUePI6H7j919qEFqpLkrsGO/VaP9bJJ4ixvpw4=; b=3ZhDabJJdEpBLj
	qLJqtf8xwlThtg+StlvloVjhbP+OPZX5O+vFKj7qzEZcQMPsAObtpQp3WsswRmCsplMSgE75D5qP4
	R3iCR4wC38z+mn0FMYtOhW5XCkeemQGjz1CKtRIx3+b92xPHaeGbMoD9aY1t0/ScbWluBQZPTTylW
	SI0kC6+SMzsLuQXZtBaJMpPBEIpKP+9Tx6uj4GUPROqG743Qfxb54+qbZCZtULFgc4HpAWsjm1bo6
	R2mfYKIJHswl8p2hPQFPgOJfQ2wPZA+VH+bodFo424OofXZ3ttFwerJUctQ1C/eEr4rQySplJViwj
	jbwV5QgznZXop2yRlMZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPhs-0000000A93W-1956;
	Tue, 15 Dec 2026 10:24:28 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPhp-0000000A92z-1OHP
	for ath12k@lists.infradead.org;
	Tue, 15 Dec 2026 10:24:26 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8nhZ54125905
	for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 10:24:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zg5WEbUePI6H7j919qEFqpLkrsGO/VaP9bJJ4ixvpw4=; b=M//sx89cTMAfh+FT
	bQ3XrOxEYHascpMyu4ss94p5ZwBLdjYz2SQrY5enEiSu4Q2aDZTtq4LF+TzS8I2T
	RW0IVbipKU4I2Qw5oKZ7nl5TCWH0UiEh4TnPQ3Pj0u0QsBldGbbhngfkzgnfgrNk
	nbpXs1tHycD6iFEc6X2E5UML9NxSNNdQCZkhJAc20rCQzAxQmet4mR0/jKiSVTtR
	YZGy6oZaZoepZb9ueYEJ5oxMNAJWJP9Urr5n02n2Ud5KBUbyL0+uVE98jDfcYrNz
	QxBUfn1h9j9Lx0WYCas0cHS7MImVVKzGZ1R5wsov5tb1XwnHsC6TsK2XKSpNKvpX
	Ymj9TQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf26t9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 10:24:24 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0a5868265so7418445ad.1
        for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 02:24:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330264; x=1797935064; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zg5WEbUePI6H7j919qEFqpLkrsGO/VaP9bJJ4ixvpw4=;
        b=b6WnxMkLkS408mA9ynAqb2aoUGr/wsn4RxnZpjV/hQiWK+7yy8BPPoJ4vWNYMZbW9W
         d9BQi/MYl/qv+V5jJYKY8tFScD6V93sgw847lMUnVkG/k/ULNx5ilpK0zrcojO/CrAIK
         v9ijp2lAw7EwbByhSVMUqxLtMX285/2Ok1tulKqnZBwMit/SB1pPn/xuQTS4IuIInE9a
         1e6wxNSBzzB6SmY3xUWdJ/nL1a8FM3fVx8JRCJYvcN5OUtIXl0C11knBFtjfrbUWU7Mq
         yedoKTLTiW5crP8Gx50R3KAdsbi0DSm1BnEoJyy+OoYi++n9WEdBLrA1vDeAsabhERGX
         FK+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330264; x=1797935064;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zg5WEbUePI6H7j919qEFqpLkrsGO/VaP9bJJ4ixvpw4=;
        b=GA02Y9atBWhm7LQbySL9cAWuoITNSsv2+dKwVQ7D1tpPPrw04b3i8SdiZmn1SYfY5o
         cgk3jIkSBfPLw0ve5PzUTeMGUppA4FxP8P6YACsIbzrSEsTaUZK1uRARfyXx2HwJj13V
         ItJerjFDUwlzBLGetyD0n1x/9jOMLMAvVigdN9SokxZbx4Yzl7DNFgrnOV0/zV8582DD
         GkgqhOWg1DjI65aEDff2+wf+PWc34Z8XagbXAMOLLx4bhW7KnIpL+uToolx8OJadoaqT
         DQ9UF8zJP3bzrHg5+y3+d9E/Lmy2XWoRynfetqK3oVnNwD1Fp0iXvwuPqQHZstQPwBVX
         5aRw==
X-Forwarded-Encrypted: i=1; AL+hErG+1+FSn3a376gSZ5js1r7qfrvWaKCWGYOrhOffAxvc/Fy0t3+GUqnUlJFE2mtN9dT5RsZTQ48=@lists.infradead.org
X-Gm-Message-State: AB4q+uFsJ1xvZaM98A16GtwFqGGY4eis8p4/oieSbB1IjYJAcjdfiGCk
	jzuGDp4C5SPswo9ByzLtpjf41B9b4kGSbvcPtuQ6bOeg0o+6ztjJme+iSMv1xQi9A2R3KX4qm77
	ZLbELV/ptwn6LzyUFhxO1Gf3+GK4/brVySqw8vUaCcDlXT6De7YMDSb8A8HJSsLZb
X-Gm-Gg: AZFdTZejpZoBELdFh6680KWDZ08S6zZ7AuwB9nt1PVjY1gctkqPRCajpWk6RQgK3x6P
	J5SUfLmGSiT1vog1lQiASmdzR9B2ITgmysdbo9/Pva+C5Q412AWlE9lKewyiBhZDgy6YhECVA/z
	ItUEGtbw/7LkTWNLtBY9oz+qv8yoGxADgJpPMsqygeFkf1qUs+E3E4NKeslh5eHGTBVNGIP0LgP
	fLvMrfhu02qsfUPFisr9KuqMuFCjwb9ZaY2dX/z/3YJAsx/J2+UjB4PoxmOjmWHz6jag6Pe+Yhd
	PqSQulX68ez13XknGxm6QOWOJL/RjZHHdA4qzSTyfUdXE/1VvL7kFJknE+qvBvRkmRR5idBmYJr
	dicKqcAMGCq85WadEjLfUs4vxnmer7jL7VSDpZ+mYkayjlYDqVvdx1O83KC/Yzmt9mFUOOVCpW0
	hSyIQ01sJ4Hi1YlLi0G+QpJFlie4eT0FCB
X-Received: by 2002:a17:902:f607:b0:2ef:e36f:c51b with SMTP id d9443c01a7336-2f5046b5b25mr15092465ad.48.1797330264247;
        Tue, 15 Dec 2026 02:24:24 -0800 (PST)
X-Received: by 2002:a17:902:f607:b0:2ef:e36f:c51b with SMTP id d9443c01a7336-2f5046b5b25mr15092245ad.48.1797330263792;
        Tue, 15 Dec 2026 02:24:23 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56d02sm14651155ad.32.2026.12.15.02.24.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:24:23 -0800 (PST)
Message-ID: <d516a128-51e0-454c-b908-d35e3a2b12f3@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:54:18 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next v4] wifi: ath12k: protect DP peer key cache with
 RCU
To: Aishwarya R <aishwarya.r@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261214105015.1170918-1-aishwarya.r@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261214105015.1170918-1-aishwarya.r@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b211558 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=epOt-NzuNbHtBGs6fMEA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: ZLXtifoxvuxCQej4eRu-Ni5kt1jNwLal
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfXybOPsw3TGmQy
 SDY6M4G0gbM6LJ8AQXaNr5VmhFZmp37z48ZuJ3+bA10WhyBN120aFKv2E5Rv1DQaNMjkpLcV0qY
 T5lJm93Y3zC1l7bZIgFwI5KCsWoTAGPM4mEcOzO2rfLhgkCHzHFQ5wYpRY0JDt06lqfjXSc8tip
 bTLjk26J/W2wZ8Kb8YI68J87/wENkPVmb39NgW0qodEUUOQRluxT/V5vlp4CXiZHKIXa2LhGyaB
 Yd6Bunk0+LB4YPRVTwDHCL2WkKfhttbO4vCyzRUicbKwgAWT4Tp5oSooiFU9rE7bKTLph9FyjlN
 Cm1cs6J05p5njlAJZU1YTpLYJ3DEgB7tMc19qY1KaPo10LeG2wziuMmvviOQ0g1jtaf4ijWoHAx
 t18coHphr031bYc+ullYSgm9SZLXgwOyRYr7MVsYgpsQjv65FnkjV3h92jZchkpF56BZbBlE44C
 79b4HwHQlihlUlKRzTA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX7RCPaOFA9GhR
 O0RgQasMvnnC4euaBxtDbCTtWAZJHxqJSV0oaXZG6w7naVLs8A+QyivsUb5veaBkiPQSZWKEpg6
 eta/Nci/kzfxKtPqqCxZXozqnzbmfK0=
X-Proofpoint-ORIG-GUID: ZLXtifoxvuxCQej4eRu-Ni5kt1jNwLal
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_022425_376931_EF0B2C2A 
X-CRM114-Status: GOOD (  14.96  )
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 14-12-2026 16:20, Aishwarya R wrote:
> dp_peer->keys[] caches ieee80211_key_conf pointers for use in the
> data path. These pointers are updated by ath12k_mac_set_key() and
> ath12k_mac_clear_peer_keys(), while RX and TX processing access them
> concurrently.
> 
> RX processing dereferences cached keys during TKIP MIC verification,
> and TX processing uses the cached multicast key to determine the cipher
> type for transmitted frames. The existing peer lookup locking only
> protects retrieval of dp_peer and provides no synchronization for
> subsequent accesses to dp_peer->keys[].
> 
> This creates a potential use-after-free window. During key replacement
> or removal, RX or TX processing may continue using a cached
> ieee80211_key_conf pointer concurrently with the cache update,
> resulting in the dereference of a stale pointer.
> 
> Protect dp_peer->keys[] with RCU. Use rcu_assign_pointer() when
> publishing or removing cached key entries and use rcu_dereference()
> when accessing them from RX and TX paths. This provides proper
> synchronization between readers and updaters of the cached key
> references.
> 
> Also remove the cached sec_type and sec_type_grp fields from dp_peer.
> These fields duplicate information already available through the cached
> key configuration and may become inconsistent with dp_peer->keys[].
> Derive the encryption type directly from the key configuration so that
> the cached key entry remains the single source of truth.
> 
> Move cache invalidation to sta_pre_rcu_remove(), which fires before the
> RCU grace period in station teardown, ensuring no stale pointer remains
> visible to the data path when mac80211 frees the keys in
> __sta_info_destroy_part2().
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Signed-off-by: Aishwarya R <aishwarya.r@oss.qualcomm.com>
Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>

