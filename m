Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A08AD606A31A
	for <ath12k@archiver.kernel.org>; Tue, 22 Dec 2026 21:22:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wynsiK7Q;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=X3glywxX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OapiMPu/xyYFAwhl+Y/+t/L/Z/dGIcTqfMhOXMqMGl4=; b=wynsiK7QfLyunc
	Bnj3StzmMDhdvFedFjoqb6hzzOZ8t3dnHLNKA+M6AtKgV8j9oPz254My7Vj0VcoQufel0BbToxurN
	En3N1MLADLs4j6U6l8AJR306+Nuq4OSAYH3zckqW7SWoiQ/BFZ6+dyqpnV9d7h0KsOsqiETc9gJYY
	rmK4r+iamSo4ZhYEs6dOGXL9FYv1fKlgpSdry8b8QfyQ43ujJZLiwQGXiHgZFPaKbARA/Hdv6O1VI
	uqyzDqQsEHfjY65F080NX8W8w7bLwoijvFVIKcwJdtHqSWSV1M3j6RReDwg9Sbz0i27OFw5lNy/AY
	AZ96T6tEymBLyBbsRMMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7Je-0000000BbNK-2Vi1;
	Tue, 22 Dec 2026 21:22:38 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7Jb-0000000BbMV-3jx1
	for ath12k@lists.infradead.org;
	Tue, 22 Dec 2026 21:22:37 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6cf7fdc7806so1229525a12.1
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 13:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797974554; x=1798579354; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OapiMPu/xyYFAwhl+Y/+t/L/Z/dGIcTqfMhOXMqMGl4=;
        b=X3glywxXxfV+WyNm/qeFdqlbV2WyIQ/gDhR5vX8rzhjeL0rts3cNVsJAu16Vvl4SPA
         KRytV1ft/jMt86LGJ5T2FQvorPgSC4R+kewfLhKLoud00tICAfHSE/8RyOdPQcAmXjRL
         MNKgKdWV7YdMr8aF6kmveOcPtaQe2bCVVF7lP8GZgTE7pc/e6ZPKrFZlq9DwS0SsMzRQ
         J9HEd3busTVrT6SAs2o/DrrpHEvy9nT0A2hFRJ25KucfBr+O3gQzpDdYevkUMGyBgdch
         5krDtLkyHflIvNvnA7ctVgdHGWCn8BcsmgWtTEN14TmlZY90G0+WxZPFu5xQ6sEGpSH0
         P6lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974554; x=1798579354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OapiMPu/xyYFAwhl+Y/+t/L/Z/dGIcTqfMhOXMqMGl4=;
        b=CjTyB6NESA8RhKBr5u8mT2wpgOuoNrk9/izlbqKOaS3rjq11v/VFi5/Cj1F5l3RLTC
         tfKCRwJK0ORdVIdX14gcmEwQdaLsGzErG1cKoD6lRNbJu0P46CojKIIgAynTvcnoqLw0
         nXWcP+CdOBcE8kMuteG8iYb8lfnU6ENVC3sIX790XB5aU/Hz4Pmd+YmHFYArzHP4DAOY
         am1mPzeM/1QRBg/wE9Ekv5N9iDcNFaVl1HFw/ksXLor7Nl8rZiS1oKOJ7ISQlMXobIZD
         aUz20fGn9SZth7e5VTIYC4egyi3vl4OBP19kLngWoRQBW3onBstOEP2MdLjHg0BvDbVV
         dhkQ==
X-Forwarded-Encrypted: i=1; AL+hErFLoL/6z53M9N9/I5WqS5uxAGKsPuqEuuHUo+3e311sPN7iysx+lyqnn95miDG+lqCeTZ5scdM=@lists.infradead.org
X-Gm-Message-State: AB4q+uF++6V98JrQZbJSEvhSXMlgaakhNLThBNtLF1+hSsJ5tkXc50sD
	Jdg20iYCI61FLs5rvl9jf30bB7sgIbZUd8x9re2e/Ead2arXGwCkaoJZgUzStLZWUg==
X-Gm-Gg: AZFdTZf3o+SUG20laQrLvTXBmgHN3WN7UDdkxzyJkKeF+YcuGTVWtreGuiaS1Svqp1l
	E63bMbF16DBXkdUzE1lS/MEftiuK2rkdRujllSRJaeA8eh0tmoflEjyKSrzgLIYHqDp+ezxTFn3
	pXgPFng92JbviQcYxGYSRYnbgdbHgbuNlNsNSFbYe1MQCrfuL9Vy29YqjKmAj6+AncGLYknuNuo
	BtRIj2KYs3rki12CzeRyGicv9Zs69wEtKrSwU074NxQGcKOgD0vAXcfpjZi4uhXlSD34Z2w0A5u
	Sl29PBfaaNdl9j0hd2LYE/OwE4/WumqTE9Xd3UJmENtLxZ8GULrNTpoGQHRmedXcZhHmXvfua88
	dzNfbWuzwoErqDpI093p4vEjNW28jZEh4PQQpTz0RfS9ySjEMnP+A/P8B6TmSrGCHbyTNts1k2J
	mgXEZXwaUON6d9cNsOhj40LnGGq4hfBhg1tv71Bxvstw2omf7/l21y5+jVvx1xq0zUcUX0ZYgAq
	8Yz5GoTaagCuyTNLlioulT8yDeCGBNnRID5t7rdhQvhh96VsPjKhx9+IaSvysqYWtmQXYoUTXsj
	n16D66MxffZIvZmGmFbzAy9PQU2uCfI8ht1GXUbYfGWMf0Y81uPtypGMMbbYjsPTxhZ9jZ6ne3c
	NZzTRlyvJMLBbYVzSl7gPRGi0kaHGINHqIXtNLGFXQLF5WAEABLyZw//EYl2LUNy00y7vlnNj20
	LjkaHVYcLQ4Dkr27HuvqRpipuugBZzj/gci74284X4mxHLFdP4H9iriIn1I9+9BxhspVlxHVwel
	SIn50BWyUD3X5tsUrtOzxZkbj652/EVeDYn8HJeuSEKOGeblqi7BmB1bpxbw/f+v8pAgQZ/n91Q
	vM63Q7mWeOvSxA5J/w59Fd1rE6s4/jA=
X-Received: by 2002:a05:6402:2750:b0:6bb:2a86:1a37 with SMTP id 4fb4d7f45d1cf-6d2ff8cc233mr2286749a12.31.1797974553890;
        Tue, 22 Dec 2026 13:22:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm1006646a12.18.2026.12.22.13.22.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:22:32 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	fmaurer@disroot.org,
	baochen.qiang@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	praneesh.p@oss.qualcomm.com,
	kvalo@kernel.org,
	usama.anjum@arm.com,
	john@phrozen.org,
	sriram.ramachandran@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	karthikeyan.periyasamy@oss.qualcomm.com,
	rosenp@gmail.com,
	yaojiale02@163.com,
	quic_mpubbise@quicinc.com,
	quic_pradeepc@quicinc.com,
	quic_murugana@quicinc.com,
	quic_msinada@quicinc.com,
	aaradhana.sahu@oss.qualcomm.com,
	aishwarya.r@oss.qualcomm.com,
	slakkavalli@datto.com,
	quic_cjhuang@quicinc.com,
	quic_bselvara@quicinc.com,
	quic_rgnanase@quicinc.com,
	sven@narfation.org,
	lkp@intel.com,
	harshitha.prem@oss.qualcomm.com,
	harsh.bijlani@oss.qualcomm.com,
	quic_rdeuri@quicinc.com,
	quic_mkenna@quicinc.com,
	quic_jouni@quicinc.com,
	gaole.zhang@oss.qualcomm.com
Subject: Re: [PATCH ath-next v2 00/15] wifi: ath11k/ath12k: reset and teardown fixes
Date: Tue, 22 Dec 2026 22:22:30 +0100
Message-ID: <20261222212230.1376522-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_132235_936431_0392BC7C 
X-CRM114-Status: UNSURE (   9.89  )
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 19 Dec 2026 06:59:41 +0100, Julius Bairaktaris wrote:
> OpenWrt's 7.3 kernel: 14 runs of a second firmware assert sent 0 to
> 20000 ms into the mac80211 restart for a first one, a plain assert, a
> debugfs hw-restart, and three hw-restarts with an AP taken down during
> the restart. After each, ath11k reported both radios recovered, with

Parts of this are wrong. The delays are loop turns, not milliseconds, and
my script fired too early whenever it repeated a delay. According to the
log of the 14 runs, the second crash came

- during the mac80211 restart in 5 runs, 11, 17, 36, 116 and 385 ms after
  ath11k requested it
- before that request in 1 run
- not at all in 8 runs, which had a single crash

In two of the three runs with an AP taken down, only the other radio was
restarted and reported as recovered. In the one that took the 5 GHz AP
down, that AP did not beacon again once it was up. It does the same after
a plain down and up, without a firmware restart.

No run ended in a reboot or a kernel warning.

Julius

