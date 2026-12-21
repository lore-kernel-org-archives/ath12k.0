Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BDF606A31A
	for <ath12k@archiver.kernel.org>; Mon, 21 Dec 2026 01:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OJSYAW3i;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=eqhESrl3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hQhsk4YgyYXdWS8z1bSMR6vtZjNZQMBg0og551xft8s=; b=OJSYAW3i+Dz5Hbelwwn379xsOZ
	7NTuhkaU2wIhWZNGI169DPofD+6/XK+/g0p6oJT/DUGn08P5O7cSdVw3faan3XB7Z+kc50QpsyxSs
	kanGentJ6Q5Hh4MdwSUs6QDDifeV5VPG46xwNSUN4FNO/UMfBO3PRdPVtCyfC5mxEew9dhVJkmXgW
	wS1c8kxYvChG+Kny/S5A4bKKiChLxKb3/4xidYhSSxbE3a2lAea65+9MyGJCdOmuLruRj72CBPKNY
	6zUG0C0aLTlk+74BkcTPdzxGVEW64BWkCb8umRfvHKB+5PkGrhHoDqXvP6PqHje0ki+DvgnuhxwVV
	vJzBkkeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfSdE-000000073U2-2MyR;
	Mon, 21 Dec 2026 01:56:08 +0000
Received: from mail-244123.protonmail.ch ([109.224.244.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfSdB-000000073TC-3cpm
	for ath12k@lists.infradead.org;
	Mon, 21 Dec 2026 01:56:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797818160; x=1798077360;
	bh=hQhsk4YgyYXdWS8z1bSMR6vtZjNZQMBg0og551xft8s=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=eqhESrl32vIcdbx9N9CrhvX/RB8u4khxpBqA1w2uo5OFVtXmFXBcy2rcdAMXC48QB
	 coE3z4c+B0X1wdFtfBMUCHtjWeGYAFnXzpjdcOh3DEawaJ1mYCrAGodizSHH5CUhJg
	 Q1dAJHc5i3Pi5y2LWL9oJ9RGneC8MtZCTnSYfsaYYTCklZ+4Uy5W2MocsdBGn6FTk7
	 yQtk45XNowIYo+bsUO3fqW4W96NdemvlYLg2HY5HJ6w40RuvZUIXH4+OeqUJZ312YW
	 y523BhSMUTdOMgfS46f+vSWOHEqdBMmk7enI5b4zg1Zcn27yVn+eoU2WSbGztxHWi7
	 fi9M0StJzLDJA==
Date: Mon, 21 Dec 2026 01:55:56 +0000
To: "birk.skyum@pm.me" <birk.skyum@pm.me>
From: =?utf-8?Q?Fran=C3=A7ois_Bouchet?= <fbouchet@pm.me>
Cc: "ath12k@lists.infradead.org" <ath12k@lists.infradead.org>, "baochen.qiang@oss.qualcomm.com" <baochen.qiang@oss.qualcomm.com>, "bjorn.andersson@oss.qualcomm.com" <bjorn.andersson@oss.qualcomm.com>, "jjohnson@kernel.org" <jjohnson@kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: Re: [PATCH] wifi: ath12k: don't count a vdev restart as a started vdev
Message-ID: <X42MeivrI0-rOi6BlGdPry-1f2jbamkvo5hlnwdycoQFJDkr3pCvY-SrK66ZvQmC3HQ383NMcS9ME3ZoEFtLL_0tvVPGgRAfxLXfXW5XGXQ=@pm.me>
Feedback-ID: 68165238:user:proton
X-Pm-Message-ID: f1b9dec867eda3b22bdda59005f10218e15c0cf6
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Bad-Reply: 'Re:' in Subject but no References or In-Reply-To headers
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_175606_061072_16360A86 
X-CRM114-Status: UNSURE (   2.36  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -3.8 (---)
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This fixes the stall I reported in https://bugzilla.kernel.org/show_bug.cgi=
?id=3D222450

On WCN7850 with firmware WLAN.HMT.1.1.c7-00108, every DFS-triggered channel=
 switch from 160 MHz to 40 MHz (AP: Freebox Ultra) left the driver logging =
"time out while waiting for fw stats done" every 3 seconds, blocking Networ=
kManager and other rtnl_lock users until ath12k was reloaded (4 out of 4 sw=
itches).
With this patch applied to Ubuntu's 7.0.0-44 kernel, the same kind of switc=
h went through without a single timeout.

Tested-by: Fran=C3=A7ois Bouchet <fbouchet@pm.me>

