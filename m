Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B66606A697
	for <ath12k@archiver.kernel.org>; Fri,  1 Jan 2027 00:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=czpALM2p;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKqAtwB+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NvenEw4glLD4kX1qitCxynJuNS8ZG1bH+2QG3OdTNis=; b=czpALM2pilEZhfOv63PNXdgnND
	ZOfRH/CHhqv/VhL1oOnw5epo3xNf0Xt8SjfP7SUrqfp2rje6TX+QDtHNPVAc+sqoMhxZxNxa3oVTu
	2Fsb206P9SwLZt5BlZ3vD+4FdXlqzVrrexG3ysHqNyhmAEBTVwtUWaTbVBXG8JCaOocYXcQtsYraH
	FHL4D32/PbTDGN4MafdOId77q/Dqt1gdmWmlkPLw+mI8/nAHQzPXBxO5EXKMtZQOU82ggOqYtlWsG
	QfcTPZybfAT1/zCj1Zi4eFADgidTgxFVXu4CPsi4bmCJZdD8yMaM1YQ3z8XdolPuHRX5y7pQZQTTA
	L/a3JfTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQNg-00000000jlp-48wD;
	Fri, 01 Jan 2027 00:20:28 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQNe-00000000jk2-09kT
	for ath12k@lists.infradead.org;
	Fri, 01 Jan 2027 00:20:27 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso54945505e9.1
        for <ath12k@lists.infradead.org>; Thu, 31 Dec 2026 16:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762824; x=1799367624; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NvenEw4glLD4kX1qitCxynJuNS8ZG1bH+2QG3OdTNis=;
        b=fKqAtwB+ZGo8MzzxB4X2Q9oFPfTWZb6v4pk7iajFqjQBnRMfz+qWoaQerGhpSt7OzV
         4qSJpgdAG4ngcR66qBoiLlnxOSuORKNU/53jCPMN9VsJ1CmXHDxE7gLprkZuiiXR/idl
         VSTP+qgKKmn8pCIOtk4PZcbvE3pCYZIse/i1q5AkmiNYbGLgHqKkb/LISoVurBqSE5s4
         llOQkIVcfiBo/EXtC2OBqFq2mG3g2aP/FQdy1XbmTgQxwkb/gT6OwBEfeARl2W4hNlFI
         0eQlmMbC2aOXPQZbxqH4Uqki1qkigl4sgra9cdxPneBtZucmu3lgq88lPOVFW7lvZMLa
         t6dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762824; x=1799367624;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NvenEw4glLD4kX1qitCxynJuNS8ZG1bH+2QG3OdTNis=;
        b=SODCXNF8Y3cwxklELn+vI8KrWC/6zM5o5FDbf34ZK3CL1PkmXuhcN6jaPmNZYT9L9B
         uCEdioA9xyXnoR+iss9sSKyBAwYi7i6mmLWUu1LM2G6d6nqFTJjaP77kQa4SIxBu3uhj
         jozpkADb+D6ypmdSr9LyFnAqZq2g4cNEH6hjK4T66U9lTMPznkTwJkKV8IugmINvjJ5u
         ubcQKRsxvxrHaS8bx8DtY3kvevGVdJ155d9Y3NcGZ35zZDKwuihpprj0G5cZNjqvnuaU
         443Gx/b7seCQR7P39kBa3Jm5DcpxMCGgpz1RGp4rh1+Y7BXm5cqSvfrz/B5hJCr+z9rK
         vkYQ==
X-Forwarded-Encrypted: i=1; AL+hErEa8U8ZrnXODO9HFaPCbPbH4OMuDd6n0DIFTPobQzh6lNCnSPent3kdv4H7phpwf0Xf+8y5oow=@lists.infradead.org
X-Gm-Message-State: AB4q+uHk8s5vQOaR7t53Md6Ndotqhw2oyWlAbPo/udKLtW2sXHbJ3X4H
	+HjaIB0jAPI79IHGMwLmiFU1MX11yfVdWgWNRXaR0lSpq3p/IoP/r/V/YbeFbUf9
X-Gm-Gg: AZFdTZeEMmAsFXivYw3A/vUlvodBboxEIF60UTIlDXOBJrQgXxwMrQwo+5TO9obCWGH
	gnlYo8jQsQPq/QfD86PFv8BFIfjYPNuGixlntlanvWI8AmzI3teHmaQ4Br34ltwAa2JDd1Wkhic
	oyDcoWoN8lZRSO6n+SSBLEAnMH57xo6jIKWek9ItKO0LbQos1ucVgq9bMIfIPS/eIurFcINrSNd
	5lmpx5eptpupjXZuG/hFFIVg4pFVhaj5alu3DL9ntxG7m1RLAZYIT7XD+Iz4x7cLjnkYfUnx6xS
	dP+1HiSp2D5DzbLf6w/TE6CC1PrWwZ9diZtz3TxLj2B9SLktxFmPbzwPTWbIonn+YSyF5Zyy/GT
	LnY7G74rkRF+ejPqPKl4Eop8JbkJXg+yyZXDYwV5lXzCkmLEQAwmLpjr/M3mLlaM7Lzavo/ufsl
	Fg9u+LFyRIYDEiO+qEuc50NGnY+9bDMcOqUgPvDBAKaGAhUCjLpqVwzzCKsyB/Asew69CBYSXPK
	N6Y2bZ0+fV3CsKOiuPbzvXsoTjKi2ifDLzzOxeXIRj3CGWVY2GFf3XwIxFtf+OaiGpK75Kvq5uT
	BUQjmDWJUpab01Tzl2Qnuoemm/XvqsciMlm7qm6VDS6S8jV8ORsqSL7DYQ==
X-Received: by 2002:a05:600c:e544:b0:4bd:993b:bc0d with SMTP id 5b1f17b1804b1-4bdcf8e87aamr355425235e9.35.1798762823896;
        Thu, 31 Dec 2026 16:20:23 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf47c57cbdsm93255835e9.4.2026.12.31.16.20.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:23 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Subject: [PATCH 0/2] wifi: ath11k/ath12k: Fix the tailroom check when
 reassembling RX fragments
Date: Fri, 01 Jan 2027 03:20:17 +0300
Message-Id: <20270101-ath-defrag-tailroom-v1-0-1a5d81b509ec@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrDuQRLTUq5QuxmTUKdWUSVoE8
 e7GdvkW/2+QWIUTdNUGyl9JEpcCe6nAT7SMjBKKwRnXWldbpDxh4EFpxEzy0hhnvAbja0M31/Y
 NlPKtPMj6u94ff6dP/2SfzxXs+wGxZZ27dwAAAA==
X-Change-ID: 20261231-ath-defrag-tailroom-7d0c30a926b5
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
 ath12k@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762822; l=1186;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=C16q2Dn5sefRGLZgUL7kgqz+4l+ilCkWV9myWikN47E=;
 b=F0TGfW6SLYTCarKs2ZgEdpJHXWzWctW3ImZDzwsQUaEBHQa20WpP7l+A2ZKLOSPotq6NYNlVr
 Jafo6Qrwf7+D0dCElaRX/fqlaQzEjfYmJsDquBAgp6nmqpvfYsUcyiE
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_162026_091669_4A508036 
X-CRM114-Status: UNSURE (   7.22  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both drivers carry the same defragmentation code, and both compute the
room needed for the appended fragments with an extra DP_RX_BUFFER_SIZE
that isn't there, so a fragmented MSDU whose later fragments don't fit
in the first RX buffer's tailroom (about 2 KB with a short first
fragment) can end in skb_over_panic(); above the old threshold the
expansion is still too small.

The arithmetic is from reading the code; I have no ath11k/ath12k
hardware and didn't run a reproducer, so I couldn't confirm which frame
sizes the REO exception path hands over in practice.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
x86_64.

---
Orkun Emin Sarı (2):
      wifi: ath11k: Fix the tailroom check when reassembling RX fragments
      wifi: ath12k: Fix the tailroom check when reassembling RX fragments

 drivers/net/wireless/ath/ath11k/dp_rx.c       | 3 ++-
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)
---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-ath-defrag-tailroom-7d0c30a926b5

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>


