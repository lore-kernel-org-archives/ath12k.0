Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E87F0606AA14
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 14:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eQV7oezc;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SVSSMYgd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RG4BRV8R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=U9OFxdIwS3bKNTQY4gaKM3bbW99sIRDXYh4lfXT9PAE=; b=eQV7oezcneK5wS
	WUz17v8TbSm4sn7FqD06OKzirBn7nMrOQstyLDvdlGOUPz7qgqyBlQLgxbgvTUvcC8IUhbzRWpY3O
	q9llSwYRdrAuARw2wSNzo2VY865Hr3HzbyNOOw8WkcJgCercM625b2Sp6wewixyPkc7wwuphihx8O
	iArEWyDKZkiOru93Xys0Eewi6c1ktSXsTZ9nwrKhM9g73KClqKZwTZ7FG8uL+quTaKz3Fsjj7nIG4
	YdTRchxKdO5DEVY3CMsVmqvKUELjPpS9bzcRlrlmBxsgei9pVB1iAJBPfquLysEtdlKHG3D2OyToM
	sZ6URAP9BEp9DcllhPyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Mb-00000007srn-1dVu;
	Mon, 14 Dec 2026 14:49:17 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7MY-00000007sr5-3o3D
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 14:49:16 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjsxC2324247
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 14:49:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U9OFxdIwS3bKNTQY4gaKM3bbW99sIRDXYh4lfXT9PAE=; b=SVSSMYgdy4oVLuWC
	OA6q7zkAY7CAwIjmRwShtPuailk+AlmvtWO+xpUCmiZ9EWM4YIvw0IpGV0myBZjs
	z1B1Un8pxCsvwckqHLFPxxU5MuUTa5w0L+Xxwpx/0zIyykY5grHcGI0JWx6jcPwh
	JRdieEoD61f/ZpQLwxFN/a1mz4Z8ygbZjes26sLpu7jygP4P+GjwtW9rfi4xouUV
	LSB3ZunupFS9kTsUObXPvw0hm8cbL6IVTQdFWFNq0R1CkB8Af35cnO0xf5TD7XyJ
	b7vGh7tZhg0CaJBdecoztcoapOoRX894Ejrtr52neZblnNWsRwACj2dGD24rPxDJ
	6CHgAw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw1f20-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 14:49:14 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso6344518eec.1
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 06:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259753; x=1797864553; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U9OFxdIwS3bKNTQY4gaKM3bbW99sIRDXYh4lfXT9PAE=;
        b=RG4BRV8RSY5VgHKS1iQGZH5o1c3rhlVdPb8RodRti6nOsV5tGfvtcVbQqdzuso9qwy
         Uao1dCY90VWDaDzzy7wFBEG5GW2coiuqvjF6jJ3pp/5wx5QoBOOyf4kjxLCEjnNgLAAn
         wSw4lW2jjuy0mnUDAEC4kEgRSvMZCxdTKtJo7zvAD2d450eeQr1XLwr+ekEI8f0eWeQJ
         Y/pMVGrZsX5sv4dVABRSy11W044bqcojZ3VvyV+6PPppH/UxvpmO7rR7aDw/FTmFGDTR
         kRAtzKLa5SbnvofNwdlVp/6Sr2D8LX9duMywsDWOMVIfHCyDaFZoX1J3YFq3LEHYieXS
         gS5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259753; x=1797864553;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U9OFxdIwS3bKNTQY4gaKM3bbW99sIRDXYh4lfXT9PAE=;
        b=sYSRyrEXujpxrkp5cXhnJNh70bNqIOT3aPx701+89cL+0j8JIkmoo5TKOAohT8nqpF
         VCqxf0PvVStYzIirKKwj88Qpjof/iwV+X5ldOkU+lawIVPGSE8Aje2F3zDTJpbZxsp09
         zkL9ukzvNZ9jm4ofCyHejiubH0ZnjEVxMpS0ji5kaaMrgKI456oB02CyPzAb9ZcftvAc
         CfRRQyqP+jfak6BlB42vsX4qK070fzotMt3HWR3s6iz1XeadNEHALDY+MUuC9/KxNbbj
         wX3FeWZSjrwOUL2VSd3UMK1b8dITY4Myc53bJ0chioaOun37tM4VYvKBjapD2F0i3GA1
         b98g==
X-Forwarded-Encrypted: i=1; AL+hErFFjlm7J2U5GfOuoUnWJpbjeRGN90ybPHX0FMTwi2MybA2lrDiQPa2mxRuqIGg4m45iobggZbs=@lists.infradead.org
X-Gm-Message-State: APuU4Z95sQoIGCYsgvYpEBQU3i/nIANhss1ui3a8LNmbf/9EWGYHhryX
	NOZYqO2DTQWmKyEbrv8h/rznqZTPjH5JnaaKIvxhZ8IALZDrrNYy3HmcbbXMDDSkDQj7fqKseK6
	gahtI8jqOm7jNlp4w7OV0I4j1j/ZhQII9ZdqsuPRXZZBG1c0ZVkUCYdTdFuCcogR/DVh/AB6Z
X-Gm-Gg: AZFdTZfT+C/jPFdY8f62ujNBOzNOAcDewoPbnlLRk32wH0iMcvP9bBeGGArVWdqTJgu
	pyOWCKxdoCkWxasLCfnrFKX7XrntN8sGRCWltNIyHGDGp/yoxM4mbLHU3wSdpfbgbHsSW5DgQBR
	00L45H/l0qY9rG+rq+kn1EkkaKE2c8sMHnFS1QB7Yme97FdsWbW/kHvsiYj8pEz3JFaNwzEa+/3
	OP4ifKal71FsV4QhkXUJVW1S9blO8igdgoKPPO3GFa7Tmx1Q5oySB4nwNRZfStbw/T4CZkJ5yJV
	ZzgQtsAt04K8THkHoQu5TngSOmwMl+mG2j6r8+5H/GxqJw6ljGzGO+iJlnI2sdSlNW1QAI2De3K
	zYAxYTOXzG9g8ZpuaP6XGjeGuX9dfgI3rqEFIkC63ds4GW2F9vvTRdRrx3ro0Rik54Fe6y2yZNg
	BewiIzD0C+QTp8rA6dORe1hPtB2/wbC/E4BsIUJA==
X-Received: by 2002:a05:7022:b18d:20b0:1b7:7637:2543 with SMTP id a92af1059eb24-1b7763727f9mr1581268c88.4.1797259753277;
        Mon, 14 Dec 2026 06:49:13 -0800 (PST)
X-Received: by 2002:a05:7022:b18d:20b0:1b7:7637:2543 with SMTP id a92af1059eb24-1b7763727f9mr1581249c88.4.1797259752547;
        Mon, 14 Dec 2026 06:49:12 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm22813952c88.9.2026.12.14.06.49.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:49:12 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org
In-Reply-To: <20261210-ath12k-dbring-atomic-v1-1-4bf6581d8006@oss.qualcomm.com>
References: <20261210-ath12k-dbring-atomic-v1-1-4bf6581d8006@oss.qualcomm.com>
Subject: Re: [PATCH ath-next] wifi: ath12k: remove gfp parameter from
 internal dbring APIs
Message-Id: <179725975179.517218.7422741486270491596.b4-ty@b4>
Date: Mon, 14 Dec 2026 06:49:11 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: FYUQpyUisIoGHxaQmqQFmkxFboTOTXdK
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b2001ea cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=i4HL1V2uP5Hfm6ze8OYA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: FYUQpyUisIoGHxaQmqQFmkxFboTOTXdK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfXyZ7jUdQD9tLy
 ZtTIPdMGDm1blfxvuwWaDd1i0f0KikYTIQ4hmUsTjHrGGcjGnJQkOwbZN92JNNdM/ENZTCMHR88
 Uich9EjTRpzwPkmRzsii9YT0kFpK+7EdwIc2qihScubKfXSXdOfSWHvWAHSiNErUTxqUXNbE+aj
 XjddvaibZ6D2fuQ+2v6hz09vBYWbR6DGnE2X7CTrZN0wJmI8iKpDWehdiHpUwzcEQe1sUqLd5+f
 +M7G+YvsfyMxmOtroRtipGE3h3cLSZGt6C9F0OYq6CVs6YBqISj9RX/muIgpVgrPuxOiv6vRS4i
 IoDmt2TtAdyx5gAjKB/v31/SomCqUKqTCUaVg3JyGg334EQ6OvoCSv25SdhIp/Zp0rdbGCR7K/I
 APXUCw8RiPGBg9eSFr4gRwYHOA866xUTe5tcFpVi+zxRtNqLDBXIINT9A88LRIf0ptowV4lrLYe
 8T53aQaonkkSKLlfqIw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX/XkwoMHhc10h
 CjBaSYl5FENBQA/TPmdzMwcoDdszzylHP81BUWk5cyWCFB34Rpfby1qztYo+SuNigLNHN0XFrMf
 A1GDm7OlZe49GC4NjrhTTQkpwVLZ1bw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_064914_957908_4952CF47 
X-CRM114-Status: UNSURE (   7.50  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 10 Dec 2026 11:58:56 -0800, Jeff Johnson wrote:
> ath12k_dbring_fill_bufs() allocates buffers with kzalloc() in a loop
> while holding srng->lock, and the ath12k_dbring_bufs_replenish() it
> calls allocates an IDR entry with idr_alloc() (and asserts srng->lock is
> held via lockdep_assert_held()). Both allocations take their gfp mask
> from the caller, and ath12k_dbring_buf_setup() passes GFP_KERNEL. A
> sleeping allocation while holding a spinlock can sleep and deadlock.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath12k: remove gfp parameter from internal dbring APIs
      commit: f48b2752d0ae136c2df327a95289e083b61c0401

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>


