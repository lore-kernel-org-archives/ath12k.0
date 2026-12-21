Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E34606A33B
	for <ath12k@archiver.kernel.org>; Mon, 21 Dec 2026 19:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U0aN/nYF;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Nk+5UEpq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XgMjPnUwqhd+8kDvc4PCv/UANg8nhPxLTNvgnwwwvkE=; b=U0aN/nYFB6UPAt7OQ8OMGsOxda
	zd84DaQ1SzBlzGaJDl4f7DdKe4xaSTbc3QwI8JAW265ux+1loE6dkYadlv4vlJcuI5PLEsrQLx5KF
	Pr/StTN5Mk/2EEHhG3Y7mKnpKPTdt2T0NuaEVdRBl5Wbe2AJsJmJVefELMEEwpAdWoGGSpPe3iBXj
	qM88fOeQAgDOL+AV3r+qnt8Fzo6xk2eW1lUjVtoj4BG/PIhT+WDKrfXi+iBeJ4wtOTMoKZfDs2gEh
	OjYtd08I3BDp6rBBTtqn3FHmoZH9ciaybGrth0EuTGHbJGJ4oGzjhYsXbiRjFPWH1Yvr6fNtPgyRn
	dZhZ1dBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjGW-0000000982U-1KkH;
	Mon, 21 Dec 2026 19:41:48 +0000
Received: from azure-sdnproxy.icoremail.net ([52.187.6.220])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjGT-00000009822-13yt
	for ath12k@lists.infradead.org;
	Mon, 21 Dec 2026 19:41:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=XgMjPnUwqhd+8kDvc4PCv/UANg8nhPxLTNvgnwwwvkE=;
	b=Nk+5UEpqty+b6Mk/oxmQA9CKV8JzOGQ2uIissPrCYSkk/4C/8cO6d7q/tvGgAE
	rvlqg9rmX0AbftFZsrMnIInW+dacDwT2drMr+BxA/NIs8I/mfOaZQBBRUeGgLPb1
	hFjTOdYG/AO5LNweWpA5BbLyp70VGjCBJehV310Bh80GQ=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgDXDxvygClrKrGLAA--.47891S2;
	Tue, 22 Dec 2026 03:41:38 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wAHtFnwgClrZsoyAQ--.47429S2;
	Tue, 22 Dec 2026 03:41:37 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: [BUG] wifi: ath12k: ag->mutex/core_lock deadlock in
 ath12k_core_hw_group_create()
Date: Tue, 22 Dec 2026 03:41:36 +0800
Message-ID: <179788209634.243262.4974251892845813877@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: Bw4BCgDXDxvygClrKrGLAA--.47891S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxCw48CFW8XrWDJrykAFyUAwb_yoWrAw48pF
	Z3WFsFya48ua18Wr4DXw4xZ34xXa48CFZ5Xr15J3W8CFn8CF13ta1ftF1vvFZrKFW2y3Z0
	9w45ZrW8Ary7JaUanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkab7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r1j6r4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62
	xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCF
	FI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_GF4lOx8S6xCaFVCjc4
	AY6r1j6r4UM4x0Y48IcVAKI48JMxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE
	74AGY7Cv6cx26r4xMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr
	4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxG
	rwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8Jw
	CI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Cr0_Gr1UMIIF0xvE
	x4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jdqXLUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUICGspRmUE-AABsc
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_114145_484465_2719605F 
X-CRM114-Status: UNSURE (   6.02  )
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_LOCAL_DIGITS,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and wanted to report it for your confirmation.  Please let me
know if you need any further details or if you have a preferred fix
direction.

Thank you very much for your time.

Best regards,
Keqin Zhang

While auditing probe and teardown synchronization in
drivers/net/wireless/ath/ath12k/core.c and
drivers/net/wireless/ath/ath12k/qmi.c, we found a deadlock between
ath12k_core_init() / ath12k_core_hw_group_create() and the asynchronous
QMI event worker ath12k_qmi_driver_event_work() (verified on v7.4-rc4,
commit 7cd8495c0f16).

Summary
-------
ath12k_core_init() holds ag->mutex across ath12k_core_hw_group_create(),
which also acquires ab->core_lock around ath12k_core_soc_create() and
its rollback loop calling ath12k_core_soc_destroy().  Both paths invoke
ath12k_qmi_deinit_service() -> cancel_work_sync(&ab->qmi.event_work).
Meanwhile, ath12k_qmi_driver_event_work() handles
ATH12K_QMI_EVENT_FW_READY by calling ath12k_core_qmi_firmware_ready(),
which acquires ag->mutex and then ab->core_lock.

Call Paths
----------
Path A (probe / group creation error rollback):
  ath12k_core_init()                  [core.c:2246]
    -> mutex_lock(&ag->mutex)         [core.c:2262]
    -> ath12k_core_hw_group_create()  [core.c:2165, called at :2268]
      -> mutex_lock(&ab->core_lock)   [core.c:2177, 2197]
      -> ath12k_core_soc_create()     [core.c:852] (err_qmi_deinit: :879)
         or ath12k_core_soc_destroy() [core.c:883] (:888)
        -> ath12k_qmi_deinit_service() [qmi.c:4155]
          -> cancel_work_sync(&ab->qmi.event_work) [qmi.c:4161]

Path B (QMI firmware-ready worker):
  ath12k_qmi_driver_event_work()      [qmi.c:4044]
    -> ATH12K_QMI_EVENT_FW_READY      [qmi.c:4081]
      -> ath12k_core_qmi_firmware_ready() [core.c:1348, called at qmi.c:4094]
        -> mutex_lock(&ag->mutex)     [core.c:1371]
        -> mutex_lock(&ab->core_lock) [core.c:1372, 1403]

How Deadlock Triggers
---------------------
1. Single-device group: ath12k_core_soc_create() starts QMI via
   ath12k_qmi_init_service() (core.c:861) before ath12k_hif_power_up().
   If FW_READY arrives on ab->qmi.event_work before ath12k_hif_power_up()
   returns an error, event_work blocks on ag->mutex (core.c:1371) while
   err_qmi_deinit calls cancel_work_sync(&ab->qmi.event_work) with both
   ag->mutex and ab->core_lock held.
2. Multi-device group: once device 0 succeeds ath12k_core_soc_create(),
   its QMI worker can reach ath12k_core_qmi_firmware_ready() and block
   on ag->mutex.  If device 1 then fails ath12k_core_soc_create(), the
   destroy: loop (core.c:2191-2200) calls ath12k_core_soc_destroy(ab[0])
   while still holding ag->mutex (and ab[0]->core_lock), deadlocking in
   cancel_work_sync(&ab[0]->qmi.event_work).

Why This Is Non-Trivial
-----------------------
Simply dropping ab->core_lock in ath12k_core_hw_group_create() is
insufficient because ath12k_core_init() still holds the outer ag->mutex
across the entire call (core.c:2262-2276), and
ath12k_core_qmi_firmware_ready() acquires ag->mutex first.  Furthermore,
dropping ag->mutex around soc_create/soc_destroy rollback without group
lifecycle synchronization could race with concurrent ath12k_core_deinit()
/ ath12k_core_hw_group_destroy() / ath12k_core_hw_group_unassign() on a
partner device in a multi-device group, and setting
ATH12K_FLAG_UNREGISTERING does not unblock an event_work instance that
already passed the check at qmi.c:4059.

Possible Fix Directions
-----------------------
1. Perform QMI deinit / cancel_work_sync(&ab->qmi.event_work) strictly
   outside both ag->mutex and ab->core_lock (for example, marking the
   group as tearing down or unassigning/detaching under ag->mutex first
   and destroying SoC resources after dropping ag->mutex).
2. Alternatively, decouple QMI service registration from
   ath12k_core_soc_create() under ag->mutex so event_work cannot run
   before group creation completes.

Could the maintainers advise on the preferred locking and group-teardown
design here?


