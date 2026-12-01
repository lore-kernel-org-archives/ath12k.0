Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BAF606A331
	for <ath12k@archiver.kernel.org>; Tue,  1 Dec 2026 00:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qcGmETF6;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CzjVtd0M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QLd+QIYU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DQaUjlZ9gxdrQaRNRkYPJkz8d+0AoRFLhk0sNW+ySKI=; b=qcGmETF6HInt+7
	qVpUXLHO6h1rzzf46cBYSULZBmb1FL5lsaHtQRiBzaN7qXayjqU6zkbJL/+DMYNpwl3ypSJGlbVfe
	8PeHCd5t0Wya5EFcF8xg2bJouXPScT69FZnIhsc8v1B/yjZAaGOJSytK6fDtIqmJuP0/YLMEbHmFg
	Xf+Y+bMRH2jzCMMsHj8g5AHDMJrgrfi99Gjj6QRAiIzxmFqOESKO0XLuAUf+pFh9HK55+cLkgCkZt
	13sbv4ZUV30fdnR/yEo0nppWy18EmxFDqVpGf7kvoeGhJRJm0Vq5W2hfs9vgdsLkhZjLcOpQEL6DU
	OPDVbz11F11/IY5EvU5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYC48-000000069Ag-0wJE;
	Tue, 01 Dec 2026 00:49:52 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYC46-0000000699Z-04tB
	for ath12k@lists.infradead.org;
	Tue, 01 Dec 2026 00:49:51 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10Wmjm3847312
	for <ath12k@lists.infradead.org>; Tue, 1 Dec 2026 00:49:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DQaUjlZ9gxdrQaRNRkYPJkz8d+0AoRFLhk0sNW+ySKI=; b=CzjVtd0MthmD7Pk/
	n3PUxdSinDXS9mvkBAHeN2LYRqftXcGzt+axqPEPFxsCTqL0lZGIQHUQhCyscu4y
	tI/h/xBKRw295jB7xPzk1nmRzsGm+QKWkuod/zS7ndWeMTwjkYwqq+l3VdT7K3bh
	5hfBAOQmr2iakUyYi7m4tlg/OzRFE3Ar5Z2n36qNIjKkcVEuLir5aBPm4QUJq1qx
	qcPgChosVoP3q16V1KEfaqKE8RhLBJQNYkpRieuO16fwn6mtT93yYtZkjaXXfttU
	s31DjczzhbqARlM9TNcdw7YG+pyCU3OhYDaVNbJPTApXPzwsJVcnwU+h1B+aFChz
	uhiH2A==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793kaq3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 00:49:49 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso12912155eec.1
        for <ath12k@lists.infradead.org>; Mon, 30 Nov 2026 16:49:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796086188; x=1796690988; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQaUjlZ9gxdrQaRNRkYPJkz8d+0AoRFLhk0sNW+ySKI=;
        b=QLd+QIYUKkKxXOjhXNd6tOw5vERVqn56iR33zUIZcxm7yPbNGWcGlbNzLzqzBw1EAj
         LoEQpJYfXQ4rES75rTw3ocZkIyHAzua9NBTFsvpyTBY3Z5UZXTIypTzOSDEzQ09lx42I
         lxogkpDWAilYXHvDQ2LvU9ZS6TwuVWxlYO0a/JrX5yV0lnBcrJpD6g4rvGhQtrkQeNSl
         Sgc+FvFlktXT2/wIK3cWPMPIYVc1JkD7T2IhtbPj8KB0/aVSvrS/8La3j5a74ZV9QPlb
         M1ij8O31UJwJLuag7q7cj34YYIWWVkDulDYxG3mM1AP9+mkb8MdPak2Q/dfCy3/VrHZf
         ztEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796086188; x=1796690988;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DQaUjlZ9gxdrQaRNRkYPJkz8d+0AoRFLhk0sNW+ySKI=;
        b=S7Nywo9gR6PAnjXKSPBa7E5SX7CXKf+I7Jb3e+lwvXEm69xnVX/71snJz3LVohJRpM
         WivXpzR0l5Ar01eEj+ycYGwkmAuTq6M68gmTZy26Tfvl4AWhjNKW9x8oyaVS3BbMoE49
         ZhqoMxoAxBuwL01KhldcfYNlGIw5VGXMS95K5rPvQlbbZYt6Fu3PaO4IgYDz9n6d6MPo
         75BSW0byzWW5O820eUmSgMJOJO/FRReeY3JjP6BOoapTxRbeQ1t1ugrVSXPSgL3h1TdV
         ihtHGvQ6if1R9mA5K30U2NO1SjkA/HftiEEY76AMM/8IiZq+83CW51UN5LZBSWfUmrx3
         x1/A==
X-Gm-Message-State: APuU4Z//OB1UVV0ruTYrNoE7CxhIjPZ3rEL9zMtVGcVmg5Ywqd199UFx
	lTRBISNN5ax6CMuejtD+rWuqewSgLK2pf4d9vH3qSaZZpGLAhKuAm3MnwmPVzaW0RnD0FNUwCx3
	jVpIcN7nj1QC0sIlzh0coYgkBWeoB5F22Rqgh7M/qsfJ4ErCyqHkEUkBEih+k2bZB
X-Gm-Gg: AZFdTZc6+4eeF/MZG5mtKX8NxBr8lSU1EuwYxiDeahD6R9+vjSWkQKvoVjNzjgoNs3g
	8r/fvpRXDmdRkmLsJdwBQwyFT3/gIz55jJVrDC/iWM54uJrFjlmtl5LEqDlM/yJcJZUt4BZLG5J
	tSjJU8sQoDl9DcH6BAy/PT+Vfr2ILZOo7w7B26J0LXyYriKsopVTPRdSaUOD6+xfvvhSFQijOJ/
	vEMTwo87zVtTELdi1tWu3YHA6lY5gVbhGWJQAaaN7Ytv3LlU/CD+HGh8rOZ/36MNy7Dq+ZAKGTy
	nGkdbS4m0Bb74WbQo3R/xcsCsflTMyyW3O3pgayu7SQ3Ua3C6hA5GPjuYkCrhsUpAZBfHaVPgtC
	s2BfdkFR6zlLOuI8RaDbCAQD8WCAYcBy97g4V9tjP2k/e6EaDJEJOkm9OPC6b4x71fjnb18jFKR
	UY+1nmp0nbBi+gOo/fMRsOlqqHtiY=
X-Received: by 2002:a05:7300:de44:b0:375:c5e1:931d with SMTP id 5a478bee46e88-3857073ebabmr34611170eec.25.1796086187932;
        Mon, 30 Nov 2026 16:49:47 -0800 (PST)
X-Received: by 2002:a05:7300:de44:b0:375:c5e1:931d with SMTP id 5a478bee46e88-3857073ebabmr34611146eec.25.1796086187300;
        Mon, 30 Nov 2026 16:49:47 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm96292198eec.7.2026.11.30.16.49.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:49:46 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: ath12k@lists.infradead.org, Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <20261123051502.1292590-1-faisal.hassan@oss.qualcomm.com>
References: <20261123051502.1292590-1-faisal.hassan@oss.qualcomm.com>
Subject: Re: [PATCH] mailmap: add entry for Faisal Hassan
Message-Id: <179608618669.2256147.15794472744164717296.b4-ty@b4>
Date: Mon, 30 Nov 2026 16:49:46 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwMiBTYWx0ZWRfX2eJM8b3Iv/8i
 9N7NQrV6vF4Y+vRYpd0xCNy2d7SXSbeD90qxAaNxvVA8Mc+pyV6841Z3GgdY9dxORsQcgjS/An6
 M1CrSchbDk0leY8hVEdrZIAIulP1LGM=
X-Proofpoint-ORIG-GUID: GX4STWmaDn-FG7iyb0yT3YUbq_E07zj6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwMiBTYWx0ZWRfXzGCmsye8YTir
 C/WQCQ0Izze/0HkffcSbZ3B6udc1hTvv6Hl9VNdZ/sH3kKfd2Aq6GQoOeBh+4jvioVztV9ShqFd
 vsE9adbdWrTqacdeyx9aBND29/dh+JsYMkBsnrfTvfXR44mmfk/3ozguS7HvHHzNNsG+p8YhYIs
 +TPmBLk0oMt08cBoDQNsXI87MqSIcKCQcKQpHGw4GtlQ5feg17x0vIM/OT42VpCaEoWBeurTd6x
 kJUGvBnGFvtgfGGFxLHgrEdFj2qN6f7T4H/h09m3vVnqPejiQNy/m3S1KokzvjtsQFskpOTSB78
 xJWaE+h/JG4zDTazmcHzuyInrO07Ak1H4+ukUs5j5d8o80zV7Z2743PNifAD86gcMagQagR5KG1
 zNRkm5gopr/pG9W0KnduIGTZ/kpHCnF1SMTxHrtOM5uUBHbC8R2/6oqLiArKj5+qwF/QeotIQPz
 JA/D4m/vdNVYxomlRSA==
X-Proofpoint-GUID: GX4STWmaDn-FG7iyb0yT3YUbq_E07zj6
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0e19ad cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=WD2RVSGR4ZOmZR8fVjQA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=6Ab_bkdmUrQuMsNx7PHu:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010002
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_164950_175265_9BB9FC3F 
X-CRM114-Status: UNSURE (   7.48  )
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


On Mon, 23 Nov 2026 10:45:02 +0530, Faisal Hassan wrote:
> Map the historical quic_faisalh@quicinc.com address to the current
> faisal.hassan@oss.qualcomm.com address, since access to quic_*@quicinc.com
> mailboxes has been removed.

Applied, thanks!

[1/1] mailmap: add entry for Faisal Hassan
      commit: 9e6970821c4e99a4a143e0f658c6e1eb4f2701c8

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>


