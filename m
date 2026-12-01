Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8AF6606A327
	for <ath12k@archiver.kernel.org>; Tue,  1 Dec 2026 00:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QyPE1yBQ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YYmaZiiW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P98j0tr8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VM1Gfmqse5sbklk7bl5lo2GlyV5Wpe8tYnKrpXFzm3c=; b=QyPE1yBQSGPzyX
	WqYwz3Rlf028Uruhra+NbtxiNyO3VCbkJ2sI1148XH6dmKq+3YhKn3eMbKc7wxQw7kD7n4FA6XTod
	amRn0ytZbm+rBqiukeGmIdQPKbuhQVWOG4R+dYY84ZEQsNwHO+c5kO4x7lWm4JDePxEG/jdAKWZo6
	LQ6cIiDV2dsjFKSKC7xcUtrFqrEoaB91vZdFQR2qKFarioESt08ZX5PjEj2+CwqHRMDdPxjMJM4Ge
	5og2KdGFEv+6BfPCruDPptZPVuSfdUlX4rSfZYoiI9Tng1hDlUfKm/rgRhx2PN0K21uV91/kLNsNW
	W+W8apebw4/jWMslP5Qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYC4A-000000069Bs-1tzo;
	Tue, 01 Dec 2026 00:49:54 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYC47-000000069A5-3bbo
	for ath12k@lists.infradead.org;
	Tue, 01 Dec 2026 00:49:53 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10W2tQ810359
	for <ath12k@lists.infradead.org>; Tue, 1 Dec 2026 00:49:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VM1Gfmqse5sbklk7bl5lo2GlyV5Wpe8tYnKrpXFzm3c=; b=YYmaZiiWlcVUtbBU
	+KbRc0sEtDIVg2PViAQv4qRC2wISsBzXG/pHN7ANnN5WpDPiH2Bihodkv/hhMhFq
	g5Gxvl9nlNCEwfZ4j4aZF7yp5Bste6iEOtemQHhsIauX8jqtqmSGCMxRtdKI1YuR
	ypE9QIM+NND9Ne2Qgf7ytPBeLd/A1lcTs1jz8z9w0obZoYnARO0Dk0JafxzSRlXs
	JTW5U/1P4EUDAw96xKiH0olvzLrvRqriWv2DHl0noZcNq8fEbT1fGibIfxHYEXOK
	Qyh1r68vmZv88TEZMZuYf5egidqlbQSUMOEkVR82ROEg4QmJnd1Ob3h+v6ChTucQ
	JsTF9w==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke303uj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 00:49:50 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso13060860eec.1
        for <ath12k@lists.infradead.org>; Mon, 30 Nov 2026 16:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796086190; x=1796690990; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VM1Gfmqse5sbklk7bl5lo2GlyV5Wpe8tYnKrpXFzm3c=;
        b=P98j0tr8lV3GfByzum8xaW/+zD2t/HqFuNx5IDY2sr82QWJ5/lD9UvJOjGNCn/TQPB
         B/rLziBrDmwCMsn9tdAb02axBsgKlbvk4ddusASTlzHzndmUHY4rpV6kyT9K9jlSfvrq
         Nidiic1NdjSqfJ3mQx8KPAlmpXp06DVZtgWqc12bG5TRVN7Opsoe4uoCPwqqrwZGy+Xf
         mze8L3IrsP/chMJjMxXf88hGLHEHv4NxJoW0aGbIOlvo/YSIBS6MLyRnQ96I98aAdqD5
         F6nLTx74Ypdq6his5rZD6/MnYrw9z0oMMSbXIWbsPoc/iLN7g2wN7i9me/YIpgceT1Pm
         lBSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796086190; x=1796690990;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VM1Gfmqse5sbklk7bl5lo2GlyV5Wpe8tYnKrpXFzm3c=;
        b=izHgE3D71deSN7AUyJWOTK+Hra+4nb0+mXv1mkJ6juHJM7/mLGLcGj56yQCPNWs21U
         5kD1S7ORpyhXpUsejItYTLDAygmjooMtAB5Mm6uv1tmGJVuhcpeteh4Rfsw4a50zn2Nl
         7AcUSFmrQg5fqw9meeJJmw/o9VOXzHxmFNDvIs9wQlCiNj9Gu6ddig9sUEborpT2OKbC
         CFfDupanQVCj0bj0UyScigBYmFcQZIrZNu9ZEuU6vGpDdB/7jeU4r930qMxQSTT6+OtE
         6kp85t8/Y+2sR3IUctUEW3pkKREOVsWPqU48EHdISZeclLPkGfSM80iqRz3tLTqUsBTk
         kmNw==
X-Gm-Message-State: APuU4Z+1aaH8N2gZL/islqDWprou/+vaV2lkXQnRqLXgBabWhRr8aHlp
	XsxhNGEOEx9yVV4CLeTHAaNDC/HERCNk6zu+OKQnRFm6dj9uaQm16YzH2wE37lYpmPAiHUI6Idx
	CaSiLg62dSZMJDBo+Wxt70vzWLM1WDVMOVDjNuHmKkW2QE2iuehzg/xZGSCZvGIRQRdnuI2dM
X-Gm-Gg: AZFdTZe4xhuNbIij7dO9vkti90V0/+s67r+uc2LeYhKb2HZOKdItk3ce1s/SvsCtRoc
	mBkdkWPCoP9kqHkDaHqwX+7dT0VLMfrFx1gWwVVy2uSAX16ekxwUBxgRojjR659pWv1358xal1z
	YfHnxcHSEUHuh55PcOkLQVjZbBaqrd8S5bai5rejRxaEqt+3fbiPT3jJidmRhXou84910wEqEy8
	rxKLkez1RWayNd+t2RMX6y2M9FeqKTANx6phTEtq59ROc/cIcdQ1rNj6EvXop+NuOvEOhfvP79Q
	gKazDqZ2DlFdz88jJ9TLidK042wGFop0x/ydeF74/QikY82wT390T+T4/3O9ILI0E0zN2ZmgBFr
	W1qQByfp8LbceX1EHUvHCHS2zEnHRlZpB++Km4slksaTRU8fNFnSpNnVelqkgbu4LdNeOU8zp9M
	nBNurVlExOXuEC2TA2knejUQ8JNYE=
X-Received: by 2002:a05:693c:415c:20b0:386:f868:8caf with SMTP id 5a478bee46e88-386f8688d11mr10306466eec.8.1796086189889;
        Mon, 30 Nov 2026 16:49:49 -0800 (PST)
X-Received: by 2002:a05:693c:415c:20b0:386:f868:8caf with SMTP id 5a478bee46e88-386f8688d11mr10306441eec.8.1796086189285;
        Mon, 30 Nov 2026 16:49:49 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm96292198eec.7.2026.11.30.16.49.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:49:48 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: ath12k@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261124110214.594423-1-yadu.mg@oss.qualcomm.com>
References: <20261124110214.594423-1-yadu.mg@oss.qualcomm.com>
Subject: Re: [PATCH] mailmap: add entry for Yadu M G
Message-Id: <179608618848.2256147.10158396227320760308.b4-ty@b4>
Date: Mon, 30 Nov 2026 16:49:48 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: phjOkj0M7OyWlQU8sBtrQLp7LZSdn4lN
X-Proofpoint-GUID: phjOkj0M7OyWlQU8sBtrQLp7LZSdn4lN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwMiBTYWx0ZWRfX8+kYixz8mpcc
 XQRE7DADi2FeIqA0KWYpNoSTSGWE6QhryYDR2XJXV1wRJDp+e05eDThnJfDc8NyDae1+YaA1G7h
 AmC8bJ+Mf4inr8q0/mHfWE3o2lPs/4h0k44mrucGALybj7x1Oq3rtIUifvGbeJpTIMWADmEiUHE
 /TxvYeI+rHfgZW+e3i0TawIDKiTzf82PHNstTfFelRX46bLaTrdV2uyj2GcTKRUfowNPXE83LK/
 dtr5N/dugA89XzaUilQGNwsqLiuGOafXY6FrZOjWsly4vAgx9+R4Gd19cpPfwo+gcJ16t0yHeru
 647/3UXbH/1IripED4P3CsPg0yDnm0c1hIHbi/gBaS6k537Xyge3Ps8umR0Fx2vc3u69FshluOw
 BUEKbKqvEPM++Hc/aQzG5Vf39EK7SNqSxsEtGQKK6KgJM4LndhZB5SlbAeiODm7GdV+kaHZBXs1
 C9IBWpoTL9ihl+l15fg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwMiBTYWx0ZWRfX8WX00qSBfJOu
 4rVulRMPPq37I/7x27FFcceJXG+LU15CjxHkLDCnq+GyxESl63BuYOMtHTVZNGshB0hMT9OwNxk
 0H/prvjmV1981hd6+ZxM6yFVHOP6IhI=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e19ae cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=74Q-4uMTW7Axe0LwBb8A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010002
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_164952_037870_50D05014 
X-CRM114-Status: UNSURE (   7.46  )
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


On Tue, 24 Nov 2026 16:32:14 +0530, Yadu M G wrote:
> Map my old quic_ymg@quicinc.com address to my current
> yadu.mg@oss.qualcomm.com address, since the quicinc.com mailbox is
> no longer accessible.

Applied, thanks!

[1/1] mailmap: add entry for Yadu M G
      commit: 25fac35a5c4c6a11347fd318194d630da79999fe

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>


