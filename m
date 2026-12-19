Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFAC606A32F
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 08:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G+WTc/yd;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PDPm4SMb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ypQnIc7uThT7dHaWV1WXb0hi1XxNEcVMOR4U7PeNws0=; b=G+WTc/ydv08fxn
	XREL+/bMMJVOiorePtOco5aaWrvrty8QJN4GvAfkMyy5Kjul9bRjN3N7+Ok+Qksd7e2deS6epeGtJ
	sZxKaM8bfNSQIcJAVGeZbZgvok6BwbU1hzxlxoYdXnYh5snQ/VtD1aB3IpWIyWW/RYXxwKhKQN4/Z
	AIb/n+KtmpCKW+sfAx/0Qx9GID7+hn/NuTP72KaRzQ7accTC/xye0UoEA0LRa21+oBmzg/yJ13L96
	KjVIlqqDmrO3fUUhkSqn3xgyMw4AFBbud7xQdy4Mw/J87JUb7x2THaetB/6ualU4z41ANXc69Gm3o
	6EOGMc3sDij/2DVpSsRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xepRl-00000004MWH-0HXt;
	Sat, 19 Dec 2026 08:05:41 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xepRi-00000004MVs-2R5O
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 08:05:39 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c567956a12fso489195766b.2
        for <ath12k@lists.infradead.org>; Sat, 19 Dec 2026 00:05:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797667536; x=1798272336; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ypQnIc7uThT7dHaWV1WXb0hi1XxNEcVMOR4U7PeNws0=;
        b=PDPm4SMbSIicCPrv60ZDK6mUlPcI/RC0nuOGYJgJE525VSl4nBQZY2ju43yftjtedU
         5x2RkQJ84RF3Q5Kyq9uFU0hxQPW0wpsdNKBKBzpAQ+C7pvsW8FgZLNcndFZe8pMQ9EHS
         PB71bzKLVJAlMekj9Fb4Lr8xMbwxp5lhfftMg2X50sIoAZN3wxYFTBCR94HX5MyNcNph
         0/Lwnyzwx/PhEBa7Vam39TNj0nl2JxoDnwA2Z5Jm1yZJAIhFNFAiOEB7nf7NFIySZmw4
         2r+4+YSF3GPXO3wFoAsn+pvz/ZKcOJKbecHqBJheTlb7oOVcsbfKEFUgsfscwS5jJfdG
         l7vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797667536; x=1798272336;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ypQnIc7uThT7dHaWV1WXb0hi1XxNEcVMOR4U7PeNws0=;
        b=fwdFKduNrcsOtpJ3QhVevYf2OljAyOBp/huU4uwQRlEYRap+Kzp+PkD33PO/iUv7+L
         egNzs9TJ4kM5bJE5Sk5ufo45Pu6nKysLi6gtJmLaABU222RGb5S5Q04ZSM/gyeCO+uu7
         UMRp5v2bBUJ4yag7wAsLQAXITJAYMnDrOgH2g+Y3eE2dE8oW6BLANiuerQfNleHcTE8e
         6oIxuK1mb2OR5PqPnwLv+EZWFQY3qDtXyPrPyOTifiuAZgZzXrxNw5WZImOSGMkpbIQi
         iOKuKGUb4fChmc32muo1zQ6OikVdh4RFaV0jW9O2A/+HymPEghPrbG1XHX4VLTFVIBiy
         hRMg==
X-Gm-Message-State: AB4q+uECPe4yhByJabIN3Uks37u4yHLFMRVVSPQAXKcGcVwxuNCIjyHl
	3g4ik/8A4txwSLe8v5Ijwx4pWJWAPvxtcYXfk9V13Jo3SL8XPK5MDdxJHe2qaTBtQ8adn/E/yCQ
	BVuIcwclf
X-Gm-Gg: AZFdTZcIeCTUioaLsUemtdy2Rb5/D0yJJXB0MgyA5IJIiHo4ASDFAY0CN8Bkrvtu7q7
	Max68RufPoqt4sH/gWPr/MR+8lseMSD/DsG5jSmKstHAPX+I2evxQJIGNmGmS5+K7bE+sNjr5Wf
	mlr9IUyEch3P5RwpppUxmkUyyqek+C9IAsPbbNy/Rtz5hC6dw6ksNswPSNOdO13lN2jgBOJc7D8
	iDkKjsvy7EuFvqh04wW4WeaRLIrd050Swo1JksyQwjk78MoWiCqKGhYMhNpRv2sRlGIO+dzrIvs
	9NKdvb120ZJgC46M+ppsqrFsib67g/CCcSfJsO7kpjwqGbvHHhTcDbJ3YJ1/BnUc5DPW4pdfAOS
	g0o0GGuTN+jlmgGztEblchZHQQnlpxGYEz9/a6MUwNdB90nIerWL0hki/yT2zdIeY2m9TG7Mv4S
	LCSdXSo97Yt9G0zk7ub2xmw48z2QzCpveHrRtJDpzmIZlV4xHeWajY9FiAyrlBNePQMMrcY4yXw
	o3aJ/1aYo5Y+pKs2f7Z3prw7FUlkYjOBbvzrcgWD5opooB0efLDviVDk+3OVIWREliNxd7Mg7wd
	tV/rJrFoQqOBlIX16IIjw1eHq+Fp1F0eLSLbzE3x3xyyhGA/jdfvyYp4PqJ+JSjRC9q7siQsp9k
	CYN8DQI2+y7Vg0pRBbzCYfkoF3GTwSBRjsaBBQBnPP07UWFqviQ6XkAUVnDxrUMBjLxUkWdVhk7
	4xf2Iw0KGrogpJV9tDQQW4Qmefq+7I50B7DeXmRimBuBnDJqKE7IWhMXxne4H8937ICADXMloa6
	vQReyeKWxzR+KnMXoxHWsuxCNbntBX0fe/tATlwFhhaLmnb3uxEWcO3Z/KUo10Sj3JpyH6KcT5F
	RkdNjjX/1NdKEHoTpKBOoP6x1AlIrqu6uw==
X-Received: by 2002:a17:906:730e:b0:c56:cc8e:ea46 with SMTP id a640c23a62f3a-c599c20ddf0mr47108266b.1.1797667536512;
        Sat, 19 Dec 2026 00:05:36 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm24325566b.63.2026.12.19.00.05.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:05:35 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: praneesh.p@oss.qualcomm.com
Cc: ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	jjohnson@kernel.org,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	karthikeyan.periyasamy@oss.qualcomm.com,
	baochen.qiang@oss.qualcomm.com
Subject: Re: [PATCH ath-next] wifi: ath12k: clear group registration state on CUMAC setup failure
Date: Sat, 19 Dec 2026 09:05:36 +0100
Message-ID: <20261219080536.1283951-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218061733.2138292-1-praneesh.p@oss.qualcomm.com>
References: <20261218061733.2138292-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_000538_644677_BE0D0C84 
X-CRM114-Status: GOOD (  10.71  )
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

On Fri, Dec 18, 2026 at 11:47, P Praneesh wrote:
> If CUMAC configuration fails, it unregisters and destroys the
> MAC hardware but leaves ATH12K_GROUP_FLAG_REGISTERED set.

ath12k_mac_destroy() also sets ab->pdevs[i].ar to NULL, and removal
still walks the pdevs. With this patch, the MLO one and 8/9 of the
DP/HAL series, as in ath/pending today, a recovery whose CUMAC or MLO
step fails ends with the hw destroyed, and removing the device does:

  ath12k_pci_remove() / ath12k_ahb_remove()
    ath12k_core_hw_group_cleanup()
      ath12k_core_hw_group_stop()
        ath12k_core_device_cleanup()
          ath12k_core_pdev_destroy()
            ath12k_dp_pdev_free()     /* ar->pdev_idx with ar == NULL */

> Use test_and_clear_bit() to clear the flag and unregister MAC hardware only
> when it was registered, then follow the existing destruction path.

The flag does not guard that path: ath12k_core_hw_group_stop() tests
no flag. The next firmware crash reaches the same ath12k_dp_pdev_free()
from ath12k_core_reconfigure_on_crash(). A device setup failure in a
recovery takes the err label, whose ath12k_core_hw_group_stop() leaves
the same NULL ar, and removal runs ath12k_core_hw_group_stop() again.

> Preserve initial-startup cleanup and the original setup error.

For a recovery I would keep the hw registered and allocated when it
fails, as mac80211 keeps a hw registered when a restart fails
(ieee80211_handle_reconfig_failure()), undo only what the failing step
set up, and leave the unregister to removal. I have a patch that does
this and can rebase it onto your series if that direction is fine with
you.

Julius

