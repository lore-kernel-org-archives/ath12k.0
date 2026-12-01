Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C00606A32A
	for <ath12k@archiver.kernel.org>; Tue,  1 Dec 2026 01:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SQMqqMA9;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W67OVVfT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wz9+7W0A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=F+9cLhj1tGTkT1mTGR1c1PmUNFllaGRqbGRgsMWygPQ=; b=SQMqqMA95u8MkT
	q6YHFHdvItoIDl5o5N/IOrglvjYGvNRNlzUuFbHIKxDDLvUxY+XX8ORLQ4jZmwQOxF3mfQSH8GHeZ
	HJpE/+L2EeWmCpZSCwRvtVpOULR2kyQSyA7fMTaP8Hh2Z3V6btEjiKqNhmCs7oa7sNaa4iC1OPXTo
	xnvAabVzQFrA8Zxwb0M29zpwujt8RqcNCOLqRsCTZZqihe1sPuqjQAS6q8VzMSgXPVTePZ03n7rFw
	oPfyGWVPJI0l9UTUP9mMhe3rAUUOgrpQqsJgON8tZHkJXLen/m+Q2g+3nHJA+aw0eipBdhPmSxQq3
	wAqoxyE4lK9JZTKU4xLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCd0-00000006Ar5-32Co;
	Tue, 01 Dec 2026 01:25:54 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCcz-00000006AqW-0dCZ
	for ath12k@lists.infradead.org;
	Tue, 01 Dec 2026 01:25:54 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10W4ac810432
	for <ath12k@lists.infradead.org>; Tue, 1 Dec 2026 01:25:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F+9cLhj1tGTkT1mTGR1c1PmUNFllaGRqbGRgsMWygPQ=; b=W67OVVfTjHS1C5rh
	K9Eq2LB1X+HR6RiFW6PK/7HELOI4A4EBk1NBMHKJXgtfbI3DxfJVZCdfbMOGaqY4
	lHsh+y/RA7N2QCF0jBAgCqE+2tOnSxPuze/emy2az6kahckz1b7wplQYif7uUPJS
	qCgel+96kpmcrdN1rzTSl0iE2jS3OF8XfyVY6vlJuP0ZdLIVVktSlaSnUw5bY3GS
	ArC/xiUX1Yi2XXCioB+9vnARRaT4327z9W9qw7Cz570PVNfIpNdZi5WSzb9kJtIh
	uglpVNH2dxAJ5BZvKAuubnEYxlPZe87zz/3kv40pAfBTMztTv8eMTz27pFS3mR5p
	WyB8Sg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke3070m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 01:25:51 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so10706019eec.0
        for <ath12k@lists.infradead.org>; Mon, 30 Nov 2026 17:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796088351; x=1796693151; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+9cLhj1tGTkT1mTGR1c1PmUNFllaGRqbGRgsMWygPQ=;
        b=Wz9+7W0AibUUSXLzRFqPoRZxB+6l/EYlip9UUYrppbrTXi4MurvdNU3cYZYKti3FGB
         1SAbZL1mszjptCG7srkw4Q4b3q26NIPCWp5at7wun242nhF585QbKAGwrTrFuMk0PD+3
         816wdzUR9/7tf8RGMq1rZBB+vJ+8fc1869JRsRYArZIWV1zxbMkUzG6oJAS6d2X+1qUc
         JjtkHJXyetgCFhrvlsTzwal7oIEeRAmY108e4KiX0Hm88sPYQ6UfVjhpcYkpcP97u3uf
         y6JjsuhepszNKyIlR1ygi/niHaK0lbN71yxIdppOKCPRNLRfiu4Ua2ZOyNYHJDcOXtqn
         vZCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796088351; x=1796693151;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F+9cLhj1tGTkT1mTGR1c1PmUNFllaGRqbGRgsMWygPQ=;
        b=tbARGz6QLhyzjJZ44AiWnpChgmeGq4MlEBRb6bNHgv73egUgS+9TuQGer35Ur3ivqv
         EOk10yq5QNgiQnq51RDFBP+TL/6Av16dBxXFisFoYOmR/F6jdwSDJtlara2tyKaxeJCX
         IAT68Jjszl4WpaxtnCDyrkecubuaqqPsDT1d24QPMX2qHNrbkRkXftECnpcDTZeCOGzD
         nMl2ReyvVFwGOQ7BNkbmEPk1X0ky/D/18xiiGrGaSGqBkPuTTIguLFntpOhQLNa0cNIB
         rR3U7h/vYg13hdlZB6oldJ3YsX6SKor4Y83seKAKItpFRK8gBYzqD6G3n8leCBIXZgsu
         MVSw==
X-Forwarded-Encrypted: i=1; AL+hErFBzmKGO2vwtVYnqwXbIgCu2s/yWoGIcRbHSAdyjG05fPvDILNL1CO+5/4ngMQ6sFKf5KSBC20=@lists.infradead.org
X-Gm-Message-State: APuU4Z/Ut4cbjmPvbvyH0+8tVZ7oHf3YAM6osCFBe1davW1DlBlFgLkj
	HWAAmFg5EjibLAeDYjyREv7VgWJSekuf/2bKsFBwXi+bicn4H4ozL+/5NVaU+aLm9UHANnY0TPF
	NKg0zSdnX2jl4tCQfFYujwTcROGeXm1JRfrSi7RjYtS9k/BiV53INa5XwyxVIc5IP
X-Gm-Gg: AZFdTZd+29R7KLJC0bhl3Q8FyM1DZEhRZLotiaelOyG8vLajbxKzZnKP34alvbCnw6C
	2PbBj9IyH1peS8SsGygy/wGjS0Fv9Ib81S+CgpupmqlJif27jCPO0MboD+4NDaZgk6LG2baMhia
	5o5d1zXsJlhbSye2f7yl8YRnQg/ge8ht/MT4caegT/8TzYS8ZYi4LSFHif0DaLzt/bEpQIsYNzs
	Ii9w4lA/luOkHEJxi86ddugn2XHJns3JcmtJZB6grXvNDRrSxmZcUDH+F2eZMSpGr1d2QZ/G9VE
	onzd4mZW4wRJ3xYY1PaJCQgHCyRj3jI55cA1+rA866Qwq8rOZsW4+LhvGnUjoCy+uLEIikOgfme
	2ebfA6egf0R0yO11t3/wiC4CncAhhQz+waT0tU6RhMaJM1KYri3dQ5gOAeBgM2bpOC6JzCj58ef
	3T0BsEgai9rppnSfgkLByiYHsPIfk=
X-Received: by 2002:a05:7301:714:b0:36a:7b3c:4e0a with SMTP id 5a478bee46e88-3856fd5e4a4mr34969508eec.24.1796088350706;
        Mon, 30 Nov 2026 17:25:50 -0800 (PST)
X-Received: by 2002:a05:7301:714:b0:36a:7b3c:4e0a with SMTP id 5a478bee46e88-3856fd5e4a4mr34969485eec.24.1796088350052;
        Mon, 30 Nov 2026 17:25:50 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm103307465eec.23.2026.11.30.17.25.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:25:49 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org
In-Reply-To: <20261124-ath12k-wmi_init_param-v1-1-56f9142cc262@oss.qualcomm.com>
References: <20261124-ath12k-wmi_init_param-v1-1-56f9142cc262@oss.qualcomm.com>
Subject: Re: [PATCH ath-next] wifi: ath12k: Use bare functions for
 ath12k_hw_params::wmi_init
Message-Id: <179608834938.2492916.12329400542688211660.b4-ty@b4>
Date: Mon, 30 Nov 2026 17:25:49 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: TrmsrpZj29YrHjIuN53hxJ3BnDVdPrt4
X-Proofpoint-GUID: TrmsrpZj29YrHjIuN53hxJ3BnDVdPrt4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwNSBTYWx0ZWRfX058TDLMYSwdT
 h86PduIo4Z2tqs0h3DJNDRLLfJMSKeGzqrs1KCw7Ku7h2CL3Qn4CbQ/3txTK1GxqkPmWnni2k+d
 /G3aoO4VSVyZ3drtzJ/7whPQQA46KoasYViwgH/2Fr1x/i7UiQx07XIgPrZwProJND1NZA2/0JL
 AyKJbELPKuXGR1DGgjBhtBIXZYyuh25YoePbEiHkaedXePqweOncBqvBnS7zijhTum1jVpEDPsx
 hPoU+BceBCgSQMHYCaf/P/0/WG72CKW3HDSaCYoxNz95uKcMFltdnO6WzvPZJc6W5Hv74U3aZ90
 EgLO8AHvkCfiMNE5I9GVN+NJ3tbkoWjNvfazWQvamwDS2SpBmc94A/r3jpBIEA0bnwXKDOYUi1J
 f1eg8B/Hu5L+xPxr+pAmNIU5ESNxG73UurxI3yWoQH7WohIWJYvRjhqVNhas9Wa1LdjUHkk+nUj
 AiRIsGwsdisM9RuKJcQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwNSBTYWx0ZWRfX+OcAMktRGrws
 K8FNxztZHgrEiKQSqyBE3zGJoBhUMg/zg0u/4UfNMYSE36w8wMi6wi0eXAne2qXPAU7b6GBx19t
 TbrYPOczG4pBsWZ4Yy8oe2yY2F9Obxk=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e221f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=oR1YXI8naJ8vHDkusSAA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010005
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_172553_312331_D148C4ED 
X-CRM114-Status: UNSURE (   9.21  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 24 Nov 2026 17:44:26 -0800, Jeff Johnson wrote:
> Currently there is an inconsistency among ath12k_hw_params::wmi_init
> initializers, with some using bare function pointers and some using the &
> operator. Normalize them to use bare function pointer syntax without the &
> operator, consistent with other function pointer assignments in the array.
> 
> Compile tested only.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath12k: Use bare functions for ath12k_hw_params::wmi_init
      commit: 92adc530e9b0c1f680a3b78326e069b55ccf2029

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>


