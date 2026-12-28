Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C6A0606A685
	for <ath12k@archiver.kernel.org>; Mon, 28 Dec 2026 18:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0QDIeIdb;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pkOu7UXZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FSWK3m2FT0cUtRZ0XvwkoNSaQgcWCNc3R88xnIDz0JE=; b=0QDIeIdbmzeSoz
	YI4m+NEZtNe3CyHp65XK3OJoT4btVgXldclswrtPrBjzR7w/w5KZmpGoiG5jEPgBmX1Daely9LMOw
	mc88fd0Oa01jroHBQKK193jyeYg+Au2VvKHgoiK8SDjCyoB8Br0LyTEesJLa1az6bhaI7ieRuk/Zu
	9nzV1lp+5I+18MVfWyFRDL7Scmam2JtMhQzLEWE0P7mraGjnmkbWGJxwi5aHbr5vmmpKcUaQma3Bs
	Cpae+eCxhNMpdpZI3r+vG4DELp7ao3UBV2RlHC+YiQD7ihklUfvQTxsz7jR498hFV71Ar0hM6UBNA
	mdgnWSTXibqVf/9DRzPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFOR-00000002i3g-1Zn4;
	Mon, 28 Dec 2026 18:24:23 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFOO-00000002i2r-2xDx
	for ath12k@lists.infradead.org;
	Mon, 28 Dec 2026 18:24:22 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso6071686a12.3
        for <ath12k@lists.infradead.org>; Mon, 28 Dec 2026 10:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798482259; x=1799087059; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FSWK3m2FT0cUtRZ0XvwkoNSaQgcWCNc3R88xnIDz0JE=;
        b=pkOu7UXZX+Q02UblovbkVGnbD+SEvYd8nbRO6rlh9Wi4Xbi+JxQoOiEMl2n+/FPRGK
         gklTl8EaK1GKnPW4lDmQGTLhwvr/GQAyi8ExDm0RqHWmVRd/dv6xmW/SktiWtFXFJzKj
         Z8NNJWNZVpU2CO1g/1rz68XdgZgb2auWGc7YSmzARTZAor7Tget/r59jv1107wX9o8VV
         NJpAhsmBlqjbs7hxYT1u6urQG1VwFXgzsMNK3LzY8CbzAO0mZH/s1IKwXDwYsTWwvdA5
         3D2qMXkNkUEQDcftDEX5l1k+tIt0q23mF//KacbeGL0hbtBlTV6BZWjOtmdX15+TcfnV
         gopw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482259; x=1799087059;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FSWK3m2FT0cUtRZ0XvwkoNSaQgcWCNc3R88xnIDz0JE=;
        b=C7b1Lyp2La8UJSwYLq7nyWQxEjUQxe/qedcHaKI61ZCKt0M+jb8/hKsWZ8HdEX8p5G
         OgzYALQtApaAprJoV+HeoY9bcLzuilu1LZxNtAvWYNwNPmvWfPohMhna49HXPkYtk9u9
         SbSu00ujissLvQhZMdtaPUho/40GXTuWrwsflakIsD+pLvRaJ5oj3/0nJLBzzOlL2kVK
         dJltGt6iuZ6iFHrXaOWu1/0p/INMzJI/0W4ybS0r9G2d7vIXM40hBJF0oUUpjzv9L9hg
         Irz3YJNCPlWXBZNf3ZsCIUUL7++ssnh6TDrghdh6xwg+vFs9YqkiUEwJ9T03F7K9aMuF
         HvOw==
X-Forwarded-Encrypted: i=1; AL+hErGXZlvnAKdqMplT8UrZ2EqtHmdiJ0HLYQe7W1Gvr8DV+eXf9BhhiM2dIyR9+nnJUvCTEVVJ53g=@lists.infradead.org
X-Gm-Message-State: AB4q+uFF+KmwUU2EGvcmk4UoqNqijfzGvc2s9439f32kVVoLkP6WdQpx
	NlHG90gY4li1rFlKYD5d0CKgjLRt+AO5VdkJqEfrLr+ub/NA2oaOXnRDy04Ap9+ly73NvN4Mq3d
	aytYdzZDA
X-Gm-Gg: AZFdTZcnOYwI2fO/deRAK9jmMVE4zE7R+XDdcndU7VJ/NnSWAaTVgTNxlU655b8nKR7
	RjDz+NmI7kivXHw18TwQBmgj3q9du8XUGUkkMQoBbBtw9OImixAeYukk0C30e+79aAA5y4Zhk8+
	cKhxeCgKJ/ZcyisiMqT74pY6s9rsp6m5fih9QvepzfhcNffn4EYtLqEvwVRpM/d924AuRcu0Eto
	7SkAhldBZhn71lEvP+FnEhzfc3M9plbCCeJgxpBpQeZ3+grE2UpA32sRb3e8YE4ZBQ95v0dWQP4
	X1gBfvlMfGQahUOki0e4BmM7rVESOVXWx/iGYreB75aUG/CdQQkw/NPEe5vk1cej2ss/RX0F1R2
	1uvlkNsf8pJOF5AW6gHaL7clW53eCK1IDkw9zdTmcCe6l26JmokOztEFy0dO0aGM4z+E4PR2qa2
	yv7eIkko6kHdLWm4VoPm/y7tS8/5PY2xSWy/ELqM9nkvJZljc9v6U3ksVZ2hiXryHM1vOjXuvfW
	sQ5JVBqLspocLn0FH8c47hOZpQjb5TCT5Vo7PIYJgkGvDrtRDc3dmPuHJwLvrPMhDptrpzEOA3o
	LsS8DD+HJj++a62XRowP1tpcYTxCnx9e768OzrymbC1yN2oCxFSwfU7e/nHZmvR2o6eVVOVbgpO
	aXsJbCTQn3MG0o+WFuP2QkIhNPVQnX/HB/PCchiHT7CJcTpD05tZbxASKy16tfePXdl0aJiFtb4
	fBFhwhHjnywrQJOmEZtVDXMj4al5WJmaSC0QAMRUtl9fW7U0FN7RR0tur/QMIA6W4UcBKN0OkEp
	GSdAektIiAKU6KXJ595YZTJ0xFwkR7r4nSEjprHfYhi+B/cEx58wWFNgTuZREHBgJTeZyO+FZqp
	C6oOYHodANvfhbhe8+QmzP4VqPkVEVgYANHUiIDdSChls6cxKc2si0fUu97rTQ==
X-Received: by 2002:a05:6402:2423:b0:6d2:8b03:9c60 with SMTP id 4fb4d7f45d1cf-6d2ff9c76c7mr10436197a12.17.1798482258605;
        Mon, 28 Dec 2026 10:24:18 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd951383c.dip0.t-ipconnect.de. [217.81.56.60])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3cc504376sm5433344a12.3.2026.12.28.10.24.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:24:17 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	karthikeyan.periyasamy@oss.qualcomm.com,
	aaradhana.sahu@oss.qualcomm.com,
	praneesh.p@oss.qualcomm.com,
	sriram.ramachandran@oss.qualcomm.com,
	tamizh.raja@oss.qualcomm.com,
	kvalo@kernel.org,
	john@phrozen.org,
	quic_mpubbise@quicinc.com,
	quic_pradeepc@quicinc.com,
	quic_vnaralas@quicinc.com,
	quic_msinada@quicinc.com,
	quic_ssreeela@quicinc.com,
	quic_bselvara@quicinc.com,
	quic_jouni@quicinc.com,
	quic_rgnanase@quicinc.com,
	quic_cjhuang@quicinc.com,
	quic_mkenna@quicinc.com,
	quic_murugana@quicinc.com,
	vitor.soares@toradex.com,
	aishwarya.r@oss.qualcomm.com,
	reshma.rajkumar@oss.qualcomm.com,
	ooonea@gmail.com
Subject: Re: [PATCH ath-next v2 00/14] wifi: ath11k, ath12k: TX completion and peer lifetime fixes
Date: Mon, 28 Dec 2026 19:24:16 +0100
Message-ID: <20261228182416.247483-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_102420_771063_A459B77A 
X-CRM114-Status: UNSURE (   5.66  )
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Julius Bairaktaris wrote:
>   wifi: ath11k: send the queued management frames of a removed interface
>   wifi: ath12k: send the queued management frames of a removed interface

Please do not apply 13/14 and 14/14. The others do not depend on them.

In 14/14, wiphy_work_flush() first runs the works queued earlier. If one
of them is ath12k_scan_vdev_clean_work() for the link that is being
removed, it frees the link, and ath12k_mac_remove_link_interface() goes
on with it.

In 13/14, flush_work() can wait behind reset_work on workqueue_aux with
the RTNL held. reset_work waits for a restart that needs the RTNL, so the
removal hangs until that wait times out after 20 seconds.

Julius

