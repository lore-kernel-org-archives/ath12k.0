Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E50F606A32D
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 09:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wnsw7Cev;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+ZcE9zq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MohIF/ht
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oo8EeKk6nSrQna0pD/nwn25Ox57uw9DnnXgW4JKAvEM=; b=Wnsw7CevtYgCKD
	0BPBiinbokU4xrWufjOWguKsxW/OXWqwXqS8DN+Ze6SEIoeVJzQr9d81WXUXLtY0snV9LM4GqSu5Y
	DF7PhRpNlxZ4IxW4Vi/sDu3RkiGY6/xenoIh05lgA4PpXd9vZm0PRe3SVaaZdJN2gR2jvP6v4TEMA
	3kFMGvH3K96OH7V8o9ZUKQkXbYUseJpulAWO1zf+B7C6abUlcrMIBl4e1sCA20IvbNCMCWBa/eVeX
	Pxt2O6DhIWRL3TMDSUps2abCRmy/5igHVqEeHrrOt6jnrw8R1n2l+HTmOWbzNvS1afiQTWad46Kqr
	SAgqGXKygz498mapkxZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUO2-00000001qxw-1tNG;
	Fri, 18 Dec 2026 09:36:26 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUNu-00000001qwd-3DfK
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 09:36:21 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pwag2852107
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 09:36:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oo8EeKk6nSrQna0pD/nwn25Ox57uw9DnnXgW4JKAvEM=; b=Y+ZcE9zq7WGVL5Sd
	auFyT/dt/a8xYfs2P1HIwtKjp1GcN1tc+j+IpCA9nqcdy9F+DlTweteGKUuEC17X
	J2CzGdaLAEsXPWa9CRsGuv98L1PvXhdBvDOf2zIlkBLSuencWDtV+rHZ7DglyXki
	LZBG/JaLp/F9w2m7mI0gh2bNgYRWMxiafYOBCyEE59+sU002Nt7/jVVNwcF0Vrbw
	FCUTzZbhoEQNfZiNPHpm41zt0sqQITxuXcM71JFZ3NrukClJvo/G/PMtLatZ+/A8
	bNbc9KJdvxu5FWkNqhaySC1xIK1z3Uw3lGdLxKJ3ZFTbv8Wag+9jczkpusBJTdNL
	uxT3hg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8rb2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 09:36:15 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so2153191eec.1
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 01:36:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797586575; x=1798191375; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oo8EeKk6nSrQna0pD/nwn25Ox57uw9DnnXgW4JKAvEM=;
        b=MohIF/htcO4n0Gs6jcBmOxfG/+aCjwWeIF9N3DE832jeAZtR5c2SCrq4MtFozeeQYs
         KOlWJLfQqG5Mgx3pfVUZnNPtC+AOIvl3b8L7FV6YMZC7ZoEaND6lJVo85OLuUz+hxqFu
         J7fgcdS9gE1GBpXrbD4uHPQB4VlnpmIkSQz+cwkHg33xyxnpwKe9/veoBnK2HVrBWMeE
         IPR3H/Csm+4Vo0X+CNUf7mES4wXYTZIMzFRKASFWEyGtJeGIfIzIgNQ8aGSuM96tkILJ
         ZVoY6UpIW/g2lQi9weJkiL7Y/wNMBmg+GUIwEzhsgS0LIoHNrKnk1G06MV4H71q8QiSQ
         AQoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586575; x=1798191375;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oo8EeKk6nSrQna0pD/nwn25Ox57uw9DnnXgW4JKAvEM=;
        b=YvRRJWfXH+xcIDw6QMZcB3zr8oh95faT9JYxZQzCkpAL699fCPv3w+zWOtuXEcouK/
         q/6BspTfmlflwQ+HHZ6Is+4QI6tg7391HpP4MwuC64pnxKktESi12DfjHKWGHgtCjxaX
         FFed/ha3rkEBwJa1FCJ36BEMmIO0UdCEWdG8OjVv0B+ovFQIwXuXGwz2EByQGVYiDHk6
         YG4azemfxNmDfcmi7wFeRNWGvTaIvEBWvHmtwFrM2oqtwImCbIkQOa4j4XUarJQF4aa2
         kpimwO8+obOLi7bZzg8ebdlzVpxRTbALqqAbWfkun3hJbPO0VE/U1b6uuME56uTiIFrv
         QxAw==
X-Forwarded-Encrypted: i=1; AL+hErGNK+sctP6WPSAoxPUnXryWoCBzYcWGWjhv6X0RMn9QgzOc0JnHeb7Pik0t/nnEOXLunvAAp+A=@lists.infradead.org
X-Gm-Message-State: AB4q+uEKbEOcOkkclCT9tgbcp3jkwuG1GiQKbg437ecj5qmGikedFfMu
	6GwlcG4J3iV1rjGCKlGcVgEQA4zN2ISNiS35xATSouiPH3KA/QUEdzcXwm/CbIDQuhBzZzNEs3F
	PNxOeqtk8Gj4LYR6BOTKFbQwyV4WrqHbpXn5gL3f5r36dtD7GcHg7A3BB54XTxPqh
X-Gm-Gg: AZFdTZftQ+RJZscWAy6+4fmz9HzbgeQCEgHLOjnB/UMFxbAPDAW7/c7wwqZyZylLIaX
	hL3VvHH7wQtL3/4O4QbIyPiuGDlbHnAbGf5kaJNbUmAmyQJ2G7JevQbIXqkAbgBvXn/LFSI+DQm
	H/FkJX+5VrWSDL86iwz3hPfDvlyjzwMx1SYxvRPLiOD9EfuBp4XlFF3DIkdx6bnkjtiWFCnYdtR
	txKwje7Um+ZfB310XfiV1icVot4T0iUlSlZKCWs8BGTnpC37GXBPTI+Q68b4moftzEW2i89k+rh
	lqkqgQESQif37HBGUBp9kkQRyBLux3X2NFt1HwHJ7ZuDmiGLM985lDssvKBdJQJ2rIBvutZEMGe
	fAkKd492ZMwgAvjfYILVsbiLCy8I3p/JYeLe63YCEnejaiPo4V9ayLl+4lSORbcPaB9S6hONdvx
	4vHP5Kr0OfmpvhpQUdWp/Nh2s1BtKs8nKU
X-Received: by 2002:a05:7300:7fac:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38a8823f68amr1314407eec.30.1797586574834;
        Fri, 18 Dec 2026 01:36:14 -0800 (PST)
X-Received: by 2002:a05:7300:7fac:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38a8823f68amr1314375eec.30.1797586574279;
        Fri, 18 Dec 2026 01:36:14 -0800 (PST)
Received: from [10.209.173.133] ([171.79.58.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5fd0a24fsm17990258eec.16.2026.12.18.01.36.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:36:13 -0800 (PST)
Message-ID: <9b58bd84-96d2-43d2-96a2-8d9389b5c7f7@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:06:09 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next] wifi: ath12k: clear group registration state on
 CUMAC setup failure
To: P Praneesh <praneesh.p@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261218061733.2138292-1-praneesh.p@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261218061733.2138292-1-praneesh.p@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: qzbeAyrlmqMRJVLRfAQ5CgVEj-K-iI2U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOCBTYWx0ZWRfX68i+eKAFfoTA
 QMYZblV8xHBdmLC2iXIjKXH82MGPGHK+JT/luxLbfJ68ThaWsQtC7c3ajNM22I9vxI06rgIUIxe
 AuzlGjPgQ8BzbQVNFWK7JR68/qa7xQU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOCBTYWx0ZWRfX88R/O1M6zvMU
 2ERKFRtdUVrGj7PCxKlpOTuLiySKQv7nnE5Zey3WVlqZ0yMCiRuiZS7W2zrAm6eL0sES4P5xft0
 u1ZkP/4dNEZpv22P+vFoboQZmsCbhfk8OELID/SuNPSXfwbuiVV7wP1BHY1qakdhculPgmS46Ar
 MxGvDTuWkyMd+HGkvy8nRRyw+yhOHTtZtmIixIXmlTeuKVIbXQOqLDaIjODZlvFcYyHjtDrO9Ez
 XAwevx7Xb9ZpdB6hlvZBVk7z2pYYWf3zgHEa2kSqS5IDc5IRl/dWO9j/Lx7Fin1uwUfLrbFN+kY
 xpFbyO2nJCMepEsTCvcPOBmtclk/8s02WxCAETayFqv79vJOiL7pE2SfdYZFHeJNm6wUqNeTFXF
 TB0y9HkUERIAvaY2VIw0QfzSj2VITyHGXHlNj19XoeXrSGtcLekDItjx0QZP6xkXrHs+ZgC5t0/
 Udu520kJoOkp6b3i/4Q==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b24fe90 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ci2qnIASxekkkkGm2YVB4Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=agKMZU7W3VNHJC5h4JIA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: qzbeAyrlmqMRJVLRfAQ5CgVEj-K-iI2U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_013620_518002_BDB90EB0 
X-CRM114-Status: UNSURE (   8.44  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 18-12-2026 11:47, P Praneesh wrote:
> During recovery, ath12k_core_hw_group_start() reuses the registered MAC
> hardware. If CUMAC configuration fails, it unregisters and destroys the
> MAC hardware but leaves ATH12K_GROUP_FLAG_REGISTERED set. A later group
> startup can then incorrectly skip MAC allocation and registration.
> 
> Route CUMAC and MAC MLO recovery failures through a shared cleanup label.
> The MAC MLO recovery failure path already clears the registration flag;
> reuse the same cleanup for it without changing that behavior. Use
> test_and_clear_bit() to clear the flag and unregister MAC hardware only
> when it was registered, then follow the existing destruction path.
> Preserve initial-startup cleanup and the original setup error.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> Fixes: d38f1af852dc ("wifi: ath12k: Add CUMAC device configuration command support")
> Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>

