Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02532606A68B
	for <ath12k@archiver.kernel.org>; Fri,  4 Dec 2026 17:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ESF0c+ku;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osnLq6Dc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:MIME-Version:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RMdA46D7mnhaxrswBFsjMvasTgHXG65uDffuR0s5L2E=; b=ESF0c+kuNoh16CI7yEDkA682yz
	b6xMg0nC/PtpLNwc+scN1/aqsqCaUZwYKScvaIdWw0K1WWVliFQTvuFtaYsV7KhUO7UOB/wYTDhoR
	kzWb2GRA1yCT4iqQvfj+54vbGgm6QSJWTW5OeAJIJfK2VCiI2Fe6b+CFBessfZW5AIep0lR4Ar2Pe
	d0Y/OcbTfT97O0zbZqVvKoZy8HQTbhEr/x1191n8Q6lBE8tWxWJp7UgYoLvAZfawmLXUrVxRagkqo
	NRO71pVq7GZVrt1tEZMdZUDkEg6fzM/ddPpbfT2yuyk3mT8X4jFHIeFCh+ZWQSM3seoLz7qRY3KMQ
	q9w5Uevw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWyF-000000013DP-3Yew;
	Fri, 04 Dec 2026 17:21:19 +0000
Received: from mail-oi1-x229.google.com ([2607:f8b0:4864:20::229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWyA-000000013BB-1RzV
	for ath12k@lists.infradead.org;
	Fri, 04 Dec 2026 17:21:18 +0000
Received: by mail-oi1-x229.google.com with SMTP id 5614622812f47-563a0462094so764021b6e.1
        for <ath12k@lists.infradead.org>; Fri, 04 Dec 2026 09:21:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796404870; cv=none;
        d=google.com; s=arc-20260327;
        b=kALg5NciKPDNaikY1jUT4tpJ8sZJNY9TNXaOR1C2jztJDxGHjWlWY0NuVOY5P14Im5
         BVhksSRfmhFnwZcDmuCMIN6IWFFvh7JX1Dpk+tUG3NaiZpC967uBB6V/Lj17sb/JKi/q
         VxVE+wMDcCV8wroi3E7QLGbjSL3UpmnY+X9wfPEGw0euTpUxbiDOrtIZy27gO+jmGgkz
         4DIPyCvxUpsEsV8F/7CFJWc8QtZhc0mqn6xAKN9asyNWGErtAreUF++0Y7zfX3m8QfWp
         SWD/eWV5MRlh9lGt5GtEBO2Foz5tyCXBweMvXxbC6kINy1XbZ6ZZgSt3CLOmuUPO/VjW
         5/7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=RMdA46D7mnhaxrswBFsjMvasTgHXG65uDffuR0s5L2E=;
        fh=ZLejeGbso8Nd7rOvqxIL5YLxwxDp7rJ7fOYsIum1vzQ=;
        b=B0+dB2aqtjyoZrgidJ1/YAo9llkOu5IgmrbeS6yNq8pZ159kO28OMnaDIDzapZZG+R
         os+E9lfz9B9ddwB8gkvDVK4kVqQNwQVwbawlWFGjEli1EN5VNSirGVu2JQ0uvP9Q7H2d
         wYGJclE1t4VORw2GJIrUEKvbd05sNufBnf1kasjUX1qIqiiuF/Pap9JO3sIRovXY4ntR
         RfQOK3pIBEtN50rF/mdsJ5OVi/rKRFRYoDkt7+xhkpujbYGguBMwX3UVHGxfRrxGPQLP
         iwWNqYD8DnxzJ3zUd3lYg6JaDTBMYo1jkRAl5kEfcLWI6aF4O3s2MPyxuh5XrOJeLxgf
         NkJw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796404870; x=1797009670; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RMdA46D7mnhaxrswBFsjMvasTgHXG65uDffuR0s5L2E=;
        b=osnLq6DcF2XtE+b3Oe4AWFXD+/6XP/oeoD9bfFMVO+iBSq1xaJDYvTFay0bJo8P8eo
         DN4LwWhVw0txQGLUu65r6a5W8XtpMuIKJah3PRGUgZONg0jthHNPRblrP2QT80jh+U2E
         AwZkHs5T4WFFRFAh3DQX1enSgBXpfnzfFs/ntCjDYTA7GUMj4gOOPfPWcKaz756PGYWA
         viOWFMA2aPi9+tkwCIK4xz/lVfB6NJSG6AC0cgHZrDBy0kGW3zOwBITe0cdFHpEbuuEr
         vZiaIIaeiKmpnQaraUD7sq0cpsXSu6w9+XfRdowRyaRpRNvOhmrH4L6WB+YZntX5+sDx
         dbxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404870; x=1797009670;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RMdA46D7mnhaxrswBFsjMvasTgHXG65uDffuR0s5L2E=;
        b=U4IsWKiZMR6x9C4NSG55MgXEjpMfRMIzVwBuBL3P3CaD4382QzW5c+n/Kym5BsDEuy
         AOPb8gCF6bhZP+W0es03fgYlnTSdYGPKg0H+c+HjnbLsZvBFIczqxnBUtDu4hbQfkNvh
         4F8WSDwXeQI//4bhmIjREzR3gY+e3mN7BwYltYutCEOZd97n57jMa7kk2wVEEmWuhRw0
         EVdCBjPvteebs1kgVHGtbV9mskKD59QevAC+r+dAy1ropGAWyO0pU4LFUL1GPrjr0kYb
         bP9blXwDAuSpJbUXcS1SUT7XmQKEF3j3tdfTV3+6Hbz6qKZ46TYPVoHDqiTZN8aIZpdF
         E3zg==
X-Forwarded-Encrypted: i=1; AL+hErGgd7jM3xr+MxFpjAKeApjNoQfsigHCPaB9wJNBHgEyAbdsyuPPG4wBENfRSLEljhheUCs5HY8=@lists.infradead.org
X-Gm-Message-State: APuU4Z8rYxeqgFcvRL2EQXqQzAhJ4TUKylcbiyKfJrn4Vyt/wsulFEXY
	9WcDqI08AU20AdC8PA+VjXK/tXpQKbJzMk3tZ/WgHs57EfnINfNiDrjLyjaLJf8ZNSMMyza+J9Z
	p3wOFpKaYhTb7FkB3HY8HTnQPbBWnDf0=
X-Gm-Gg: AZFdTZf+jEYOYP8d3M1bSoEdxBHMI98lUEZa04Wrfr8ZhvDdxjeP2l1g1H5JJnV63ef
	Z6zT7kSGM1qUd+pnvdX6idAN6SWBW+RX6L0fLBYeChH2ILlwVJO9MZac9v2IlSCujvKHJMVnrQS
	pXIArPIxjL5SuMHQpdJteujHXoTKYHhezzCRnvrztoFr2vY+HpbKh5LCGrHxwb2arXYtQX8PI+X
	qjAXmnhNP5amZqqq9tP/VWn0KUjOYvBJnatUsH/i7Rig54VfjDDBvLU0HtqrWJkNvU6lK4UFqI1
	j/sbXqp0AmYsVvzuE62tAJeyS9l61EiSZH4IlyDF0d/hKqMmHf/po46+BNYoY4/lBLADaII3AP1
	4ohEIaHe4R34xf8gfjG7u1NdWIHglTDZXSHfpE9BKhLQ7XkkZeAWntIIZBGqpWkcYzdguuisdPu
	5plUWlaJQSexO08KGhiw==
X-Received: by 2002:a05:6808:1991:b0:55b:fcf7:61f8 with SMTP id
 5614622812f47-57f2082f021mr3217089b6e.40.1796404869942; Fri, 04 Dec 2026
 09:21:09 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 4 Dec 2026 09:21:09 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Max Farrell <maxffarrell@gmail.com>
Date: Fri, 4 Dec 2026 09:21:09 -0800
X-Gm-Features: Aa3M54q4KMHQkguMn9tEjy-ddgxZytHe66Phs1MJEsJopHaE_DpUX3wKoFHgUuw
Message-ID: <CACdVu_xUzCD_X9HVL4e01CvRddrDyMFgKmzJjAuNAR1FHwCcCA@mail.gmail.com>
Subject: Re: [PATCH v2] wifi: ath12k: restore country code during resume
To: stian@pokerfj.es
Cc: jjohnson@kernel.org, baochen.qiang@oss.qualcomm.com, 
	ath12k@lists.infradead.org, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Bad-Reply: 'Re:' in Subject but no References or In-Reply-To headers
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_092115_109526_A4AFB357 
X-CRM114-Status: UNSURE (   2.74  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stian,

I'm seeing the same reconnect delay on a Snapdragon Dell XPS 13 9345
with a WCN7850 hw2.0 (17cb:1107) and firmware 0x1103006c.
NetworkManager took 16.6=E2=80=9316.9 seconds to reconnect on nine recent
deep-suspend wakes across several Omarchy 7.3.6 builds.

On 7.3.6-28-omarchy, the card reported WORLD immediately after wake,
switched to US about 7.3 seconds later, and connected at 16.9 seconds
on 5 GHz.

Is there a newer revision or branch you'd like me to test on this
machine? I can compare reconnect times across several suspend cycles
and report back.

Patch v2: https://lore.kernel.org/r/20260720120913.100604-1-stian@pokerfj.e=
s

