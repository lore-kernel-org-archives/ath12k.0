Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD09C606A32D
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 13:51:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BPqU2nbQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAccPAWU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=58xUTOFaLto+i7Tp5rxhKATtPQvYnTysZxwt8Sqg7d4=; b=BPqU2nbQntEoZ7
	mmzLc++hNTvB9q5IoAF7REygRW2y5hgcuiAkUYTSlUtQIneKIp9IlDCToWRqI3yF5QeEyztLhBAt7
	VledF0GeRD5Pr1semjzVvQATOAwzhe1ad3rGVl6L55zoHqx8smHjvb5/ynfMNVHlYgCoRZDUw3wbx
	r2HII/AcXMACKrE6cd64tlAE5EsisSTDTQMq8N4kxGYTEkJcBDS1dfgV0kukr0kYkt/0It/fB152W
	l1R+bpHAIcwSO5wyuFbwFxi74YBP4xyWNDExfUso8Kj3s4awEottGUcyO1qJt1ATld1lrpIJmsNal
	9ExRbwXmKzaD6qwUu3wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYMT-00000002g3Y-3w7S;
	Fri, 18 Dec 2026 13:51:05 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYMS-00000002g3L-1U2d;
	Fri, 18 Dec 2026 13:51:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CB15540015;
	Fri, 18 Dec 2026 13:51:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B29181F000DB;
	Fri, 18 Dec 2026 13:51:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601863;
	bh=58xUTOFaLto+i7Tp5rxhKATtPQvYnTysZxwt8Sqg7d4=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=TAccPAWU/QCSY267kjJmo6OvbxVie2keyzwIcw6tOH86j4AkZnUINLHle6p3xd9rS
	 BQn4cK2vJHfoI7t6JTMSBmOEC41l6H74rz4q0KnTmnX2cD9YFOUYbPqtYjQuOcDNFQ
	 gsGCtGX8x6mJuitn6fp/xgbUFrCdxNq/gYKcJHspP+pXG4dGf2liEADfNxFo31nf/h
	 R10s4jP9Kkvw5OULj1kuCq4nrcesWh6m0oBKO1/p1Vy4DZ3bblDEWFzliQpQdwA0XD
	 kZT6ZAIOf9vqGqRIFsuagYbxnc09yPXLCAHc9ob9MNPsKIXLP/aEgZZyROwQPHVsz1
	 JBttPMWjpk6QQ==
Message-ID: <aff5225c-1a77-42d1-8278-2524053ba98d@kernel.org>
Date: Fri, 18 Dec 2026 15:50:44 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] wifi: ath11k/ath12k: Fix MHI leak on power up
 failure
From: Vladimir Zapolskiy <vz@kernel.org>
To: Jeff Johnson <jjohnson@kernel.org>,
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Kalle Valo <kvalo@kernel.org>, Carl Huang <quic_cjhuang@quicinc.com>,
 Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
 Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
 linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
 ath12k@lists.infradead.org
References: <20261031224009.2323055-1-vz@kernel.org>
In-Reply-To: <20261031224009.2323055-1-vz@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/1/26 00:40, Vladimir Zapolskiy wrote:
> If MHI power up fails, for instance due to a missing firmware file, the
> MHI device context and the RDDM image table allocated by
> mhi_prepare_for_power_up() are leaked on probe error path in both ath11k
> and ath12k drivers.
> 
> The fixes keep MHI prepared on the power up error path, so a firmware
> crash dump collection in the reset work can still read the RDDM image,
> and release it on driver unregistration or before MHI is prepared again.
> 
> Changes from v1 to v2:
> * fixed double unprepare by introducing new "MHI prepared" flag (Baochen),
> * added a similar ath12 memory leak fix.
> 
> Link to v1:
> * https://lore.kernel.org/linux-wireless/20261028104336.1686334-1-vz@kernel.org/
> 
> Vladimir Zapolskiy (2):
>    wifi: ath11k: Unprepare MHI on power up failure
>    wifi: ath12k: Unprepare MHI on power up failure
> 
>   drivers/net/wireless/ath/ath11k/mhi.c |  9 ++++++++-
>   drivers/net/wireless/ath/ath11k/pci.h |  1 +
>   drivers/net/wireless/ath/ath12k/mhi.c | 14 ++++++++++++++
>   3 files changed, 23 insertions(+), 1 deletion(-)
> 

Gentle ping, it'd be nice to get patch review of these two memory leaks.

-- 
Best wishes,
Vladimir

