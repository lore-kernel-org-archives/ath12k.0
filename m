Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09007606A330
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 00:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=imlrbtQO;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tI92636z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9FkOyA9Tei3lm8FVhq6stKBkpmDev2Dy7zRlfJIoGg4=; b=imlrbtQOQO6Qhh
	dqa6SADO5sHG8yPhh0XrfUR4NJf6eHOic0Qc3tfGXXN/0UnvwC5EYI+lK/T2h5FY2IAGxbiVo4wsY
	9K0Pf8jhx55wFaLwZZ7WVjHxa33Vvamqxd75/hl5eX61vviVc36HRz3JV4P88A+Qn6o+iofoMNz/P
	DQDP9JYvV5XjdC5wlVM+2jNNlhlfKi+xfUTYvotMUrMxUVspjov3Sak/ofMGqDmFdNy1xU/BwlONb
	ZCOzL18YAl+9YY4Qa/wCyFTAisKRzgYXWAfKK8mGfNo4UXUMKaYnvp2DFP/SDHOy81F5ld2eP5qvo
	b/Wt1JnZDrYuoBESIRnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa0JM-000000033YA-24oh;
	Sun, 06 Dec 2026 00:41:04 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa0JJ-000000033XN-1o3I
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 00:41:02 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c50aaad19fbso266614066b.0
        for <ath12k@lists.infradead.org>; Sat, 05 Dec 2026 16:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796517659; x=1797122459; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9FkOyA9Tei3lm8FVhq6stKBkpmDev2Dy7zRlfJIoGg4=;
        b=tI92636zLl/FEQwaUdfk52SHtDo7dDh7EpDsBAQC0XmyY0FlUdCWk1UDyYGrluk5ic
         TDI+lz8Kjhfn0cigWN7OkkdE1NeysCguUPLpVTT36viAunq9T9+dwi4Yv4LKCjJ1Gm/1
         3GB/qYcmYUHpiXxj5jpuUniqWdoLSdqjFkcz7ExCSbXQLBLxd+T2F/Srm5tn4sZxg5Jl
         A2yubRup1y2yX+UNpQDYD5LN0Tx9S/K+jf9NzwIDEE2F79qfOtcEj+p8ERcaemvaNRx6
         teTMMxb86gXlcK8AwKSotiNdX+5Flx1sWAFEiD39PTAmcF89cDFmI66IRWzYsx5Qk9Nc
         rVIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796517659; x=1797122459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9FkOyA9Tei3lm8FVhq6stKBkpmDev2Dy7zRlfJIoGg4=;
        b=AFbdfMWDikwnKQ4OASJBNC/MVgE3gLbeafpM0k0c7Pqfh3is0lCPQol97SwDUfVdb2
         4PZk4Njs90O+/KClXxzFSWN3xIg9hQaORnZlu3yfIhkeIqnB1/7i6G9ETkmIvXhe3POM
         epnBhIYAUMnninOBA9qWHw1HFVyEFt6gmisJKSGHb/e57tOORAs9P+Ag/lYemCpdhZ1w
         DplnLkhcZ6aKocJ5odNQJMShqgoEu6hd+QyuELQV7W17K3Jf8Di0H8V/Yq5/WlbqVATb
         MSKZBLiTZ/E72vlUwPCcE0Bg4wDOEyMGofRkXMk5maJxn/mJWgXSfQqbWycrQCo5rltJ
         0pCQ==
X-Forwarded-Encrypted: i=1; AL+hErEuGgJA9X2d2E01kgpVEko6qpJSHNiEBzrOUMnbZ56JvlT7x60n0dEt9PSY5Z2Zo8McO7eHreA=@lists.infradead.org
X-Gm-Message-State: APuU4Z/AZJjmpIq5DC6mI6OMTph/qzLuWFtJVqXIr0TLtJ9FImaSsfk6
	YKt+E1iR9fkaVJpFsBsid2baTqHpqjcZFPFlespexoTobfZPIIhBnMwT+CrXVWO4qg==
X-Gm-Gg: AZFdTZcm3i6zX+1RjSN8kOtExhfkMJCfAD1btbZc0oZLd+u6a1+i5LI83oJH76Ldiko
	86D1C4elQjA8LvhHPGn5g2tsM2h6Fd7oPRa3Y4AiTnDbrsiGOWbKkd9B/G9wkKt4+f/vdjnF89h
	5zZB/W7HpgbCF7FMMP40zj5Ht8erV4SUTAgWcABJsY4z2+dDGF/tXTbm/BWAWnTmr8B+IOT2ynn
	u+Zs6w8VWiqra5luIJO9nTRtYaQ90vbi3upT8RukyO55/oS75c2JudEZz21qGrUv5Wm4XgvZigy
	1z7IS3ICExdNQ921yPuueunT66Zn8kKp8mhFGETGfNdNqTw2PjhaErX+bGccw0gUIFVrE8O4Rcu
	dIQNUZPBZHAiJLn2b5lVMMLVsTOx1X39+ZKaMjhdr18PeOxViyDoYOtjQ+aeqVz3OXnGAjAvXkk
	gAgZnFQxESw4YdUpINitFJpPqKkS8Wkqha5HuuS+QPtdb5gT/wzkQ+8V2yXglt5O5qAGhrbz/QJ
	c7eDhtWr7ljbNuow64XUCCpq9g72HodYUDuTzpSNSwmM85IsFetUJUyiVValWuCzKPkaSJl7h31
	CkIc3eqjSQBq7Pk7OW4NQ+Tpllz8tpoJ/U++CmZxvKNJd0VZ2JLQR0e55YOPyNtJVbeg2ziYSIs
	DPzBvIBiR6uQ8NmDsIrzFje/ne5givdbobhxs0HuAssI+Tab4VyeiFobB1W0ia8u5BJC0uhTV3T
	a/xgEBSLOWOSTKD5NFhYWm3EoI9TtLRT1ApwtjprNXj+/cVByDqa39i4x7g3rqb0ae6YeblJzi7
	DY0iQJCfZ+pAxkQIoMxXoLbG8YCIIElaraVBx1RQG5aET1I0nUq6oNTluqVdhqn7ylg2x3IP6tJ
	kxbohZCHkKl0JveKLw8xYJuVEE1MUOI=
X-Received: by 2002:a17:907:1b21:b0:c50:5545:b66f with SMTP id a640c23a62f3a-c52624b80b2mr452635866b.23.1796517658381;
        Sat, 05 Dec 2026 16:40:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.60.78])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b381e91sm292371366b.18.2026.12.05.16.40.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:40:57 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next v2 0/2] wifi: ath11k, ath12k: request firmware-2.bin directly
Date: Sun,  6 Dec 2026 01:40:52 +0100
Message-ID: <20261206004052.427431-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261114222058.184034-1-julius@bairaktaris.de>
References: <20261114222058.184034-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_164101_497635_6A105E45 
X-CRM114-Status: UNSURE (   5.31  )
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 14, 2026, Julius Bairaktaris wrote:
> ath11k and ath12k request the optional firmware-2.bin with
> firmware_request_nowarn(), which silences the kernel's warning but still
> lets a missing file fall back to sysfs when
> CONFIG_FW_LOADER_USER_HELPER_FALLBACK=y.

Jeff, the series still applies to ath-next 68963d5cbe90. Is anything
missing before it can be taken?

Julius

