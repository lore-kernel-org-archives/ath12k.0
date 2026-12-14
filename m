Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239D560884CD
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S+NESzYt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZOeyViT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B2zobsXFRpILVQUPLDSzqrUB+Q7bbf4NwZyWtSqj4dY=; b=S+NESzYtKRYChljOHXKIocWrca
	q0AP9YLpTq+HypWmLW981tmwowRh2+QOF6yk3Q+wQa+LRSk5fs5KqYCRzgAMGzNb9KJqg+LZqYSE+
	RNq4TQMuw5u8ZDjivxc8tpsMrkLrC5aF8YH/m0TQs2PzTXFSo51jMaUS4TqMKkSoM6qwfcFFZ8WA/
	3gbO5tqW0igdAHDxg/00N3OD368F0oS1hkYgFUBkf1X/ppeM9/Qm3+RVDyBOOART3Gkhfv2sSmzw9
	MUzCSINz5G7FHhQGQwckFXV9v1ZftFodre0C7cqNuLqe30g0+tH6Nao0GE3nFv4x7Kc7k3As3QaFC
	OTdEbc9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22t-00000006oyq-2Xa7;
	Mon, 14 Dec 2026 09:08:35 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22Q-00000006o1B-11rf
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 09:08:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A274161F18;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A58151F01D69;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239285;
	bh=B2zobsXFRpILVQUPLDSzqrUB+Q7bbf4NwZyWtSqj4dY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QZOeyViTa4R5IwnZ0/vzC+ky7C9UGxE4BMtjd0A0sX60KUcYQxyDArWNmaN+XrJiJ
	 Mi5IPEYlk04Zl5CRisCKyUh78UDFwvRdTOsvvanK4Zu9VACciXB0xb6aBLerU89QgI
	 yKwFcElF2ypJjOW9xtZHMS2uXWiEn+Ly+Bx3aZ8oY2q/NkIlSvL/ZGKvurOAHWMxO5
	 P5HICH9flYghLToqsTYjxeEi6TRZ2ihZY/f5istP0ur5zkm3/w6AX03NAzdkopBAqw
	 gDx1Ke1+2DXmWHfqFjOF0k1cVFYSSYVvVDZpuXfJogZ7zstuLNOyfn9/t1eCXW6BPL
	 WzTDlXhMXfkFw==
Date: Mon, 14 Dec 2026 10:08:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-wireless@vger.kernel.org, Jeff Johnson <jjohnson@kernel.org>, 
	ath12k@lists.infradead.org, stable@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] wifi: ath12k: init userpd completions before enabling
 IRQs
Message-ID: <20261214-subtle-thoughtful-chupacabra-7f2cbf@quoll>
References: <20261211192015.2236521-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211192015.2236521-1-yuanfuxie@stu.pku.edu.cn>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 12 Dec 2026 03:20:14 +0800, Yuanfu Xie wrote:
> ath12k_ahb_config_rproc_irq() requests the three UserPD threaded
> interrupts in a loop and initializes ab_ahb->userpd_spawned,
> userpd_ready and userpd_stopped only after the loop. The interrupt is
> enabled from inside devm_request_threaded_irq(), before it returns, and
> ath12k_userpd_irq_handler() calls complete() on these completions. The
> ath12k_ahb object is zeroed by kzalloc(), so an interrupt that arrives in
> that window calls complete() on a completion whose wait.lock and
> task_list have not been initialized. That reports a non-static lockdep
> key and then dereferences an invalid list entry through
> swake_up_locked().
> 
> Move the three init_completion() calls ahead of the request loop so the
> completions are initialized before the handler can run.
> 
> A reproducer is available privately on request.
> 
> Fixes: f73e089745a000b6eb99457f71b47dc862ab221a ("wifi: ath12k: Register various userPD interrupts and save SMEM entries")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Tested on v7.3 (x86_64, KASAN and lockdep) with the v7.3 ath12k
> sources built out of tree. The window was widened with a kretprobe
> that holds each devm_request_threaded_irq() return for one second,
> and the interrupt was injected with generic_handle_irq(): the
> unmodified module then reports a non-static lockdep key and a KASAN
> out-of-bounds read in complete(); with this patch applied, the same
> run shows neither. The changed object builds with no new warnings
> (default and W=1) and checkpatch --strict is clean. On master the
> patch applies and passes checkpatch; it was not built there.
> 
>  drivers/net/wireless/ath/ath12k/ahb.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof





