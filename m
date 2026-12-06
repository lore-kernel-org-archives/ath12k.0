Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7A6606A31F
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 01:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bnUjaNku
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rMMqU5guywOW1o3yJaScq56VFMmC1Vq7N96dNrUNZpc=; b=bnUjaNku+PAvVlifrYp2ilb+1o
	UxlGp2mGDxo/l8MqHyAC8vWu3a0B4R4FGo6le0L0Bi+3DMgaPWPGlhVBI+EwfqsOAaZKaDWb7GBZe
	3dOXijQIV6VYW9Xyf1jn/1/0gDds9IMZymTu2XfujcO5F7z07Jq+1wJW6UeMywmOc+PFbGYKimQZL
	8RWJmIp9Qmk/iRCRTFbEptZjJWQyuQKB7ojj8dMIi8w/yuWo+gSdU0q+wNkxpejj/tZNJm0MaVsM7
	q0sV4xkQp1PNxU+tzKRfe9Tn3XnUr0WLnUFGg/dak9PSM03uZSbPMZFeKrtE7hJLq47xve8NMqIM2
	/L/ZvydA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa12y-0000000362G-2SHl;
	Sun, 06 Dec 2026 01:28:12 +0000
Received: from mail-lj1-f177.google.com ([209.85.208.177])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa12v-0000000361s-144f
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 01:28:10 +0000
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so14996941fa.0
        for <ath12k@lists.infradead.org>; Sat, 05 Dec 2026 17:28:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796520487; x=1797125287;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rMMqU5guywOW1o3yJaScq56VFMmC1Vq7N96dNrUNZpc=;
        b=ZswgCb3004u16Eu8bQqD+PoWnKQSxlIvYBVZ4reZ2gVxptMezvhDkf6IM7JY8Umwf9
         fAMnIEjVszH1EZAvkLpolxE9z439+T7o27i5h6zi62b8Uixx3WA+QqNi7ACL3pGAN0Mr
         5Mt2Y96hyPmvK7X/7eBl6msFrWoFvFSfzg0CIUMyp9XrMJ6G7qPxcRKYo3smll6NJhO0
         Zhqu0zK+gQJkJXgFmhQ+KrWgy+1sIMP6+29HrTl5tOL3EFj8EW7Fz1cRAw2b6MFjXYft
         94xGPfEkUBCWd6wu1AFWUguoq5oAQD/5EdoBDCJJaccnQpNCX1iP2AvJtV0ThO0GrWzM
         XRGg==
X-Gm-Message-State: AB4q+uF3dyDtOlfzMEai+bfJPS07ftZlx8UTj34tDgtiRYjeeqt4YUok
	AJH1cdRbxGUnV3Abpclf8qjpKrWuqjG9Svt5cbyQ0DmEP3b871aluyuHKhN5S3GaM54=
X-Gm-Gg: AZFdTZeEox8dDEvjP/lGuBH54C6uf7thE/w6DgEslc4xi6JHFeNyjKQ272cjcMNfyQd
	PZkkVtJNd4ZD/qqc5X8EzIsuR2c5I6a2XDuDsGy0pyeZr7uej1dARhbMa3j9vr/VUzt76jqvBD6
	yDnsxke2RjJVkqtqhrmMj8IUbd4Tgp499ckVqZmUXEAvKmLznDMdCwLcWxFQG2Lmb15luLlW3lX
	NxeriKYkfSUt/LyrogrjU0kvScPrjt/D/oD5IQB+k+u3YMU3rQX3ghvZ2EofRMEW25W8ZoO52Dc
	Mu5c6ZkzZouwAsi9Gg+RqnfBkIgDd08FxQrnaHU7X+QVfgvntm0g73AQJlzkUZDsRx2YQy4Fuxx
	SVcfbxvJx6KmYUuyMWQOcwheHtSPkYntCpWc0RhHh9PQY5vfj1hBB8ER4U3KU3fkPIP5tQ8QKyB
	S/nzlXGab0tHVqRNhq/XiyI4gJYSWa07L1zjtE7iK2ftSnT2BEAbHVBFy1O8c6jI5uPvB4fqsLi
	fZAUa6EaMpwl1qNAA/VI89V8REatoIj+yZMUBv8do5bTR0hN/ZEwJGVBHp/PGKz57ybP4erUcdg
	rvRuq4oq71YLR/Rk5jAeBOHqt6qwy+S2PV/nBbAcL4KBbSrpq5wb9a8v7zmStP2q8ahPN4LN10/
	4YUa8WsiBSya/YoKx4Mutprv44tQ9QEmE6iKwKC8XyDjh3ta5uXVYjCGmPA==
X-Received: by 2002:a05:651c:1588:b0:3ac:f258:6199 with SMTP id 38308e7fff4ca-3b0044ab621mr15446771fa.22.1796520486841;
        Sat, 05 Dec 2026 17:28:06 -0800 (PST)
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com. [209.85.167.53])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037de54bsm22991571fa.31.2026.12.05.17.28.06
        for <ath12k@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 17:28:06 -0800 (PST)
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so1888e87.3
        for <ath12k@lists.infradead.org>; Sat, 05 Dec 2026 17:28:06 -0800 (PST)
X-Received: by 2002:a05:6512:448b:b0:5c3:9801:1b6e with SMTP id
 2adb3069b0e04-5c398011e06mr137299e87.15.1796520486206; Sat, 05 Dec 2026
 17:28:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Uriah Welcome <uriah@uriah.dev>
Date: Sat, 5 Dec 2026 20:27:54 -0500
X-Gmail-Original-Message-ID: <CANZnm+4zJA7WHgkOXF=xgde4PXPvVE5LaEHnt6qNsvbiQM6-=g@mail.gmail.com>
X-Gm-Features: Aa3M54rQj-t6twz5CnJeAojRh9CrUhv_nSm0n1qK_pqYliTWR0sb17mp5l7rQVY
Message-ID: <CANZnm+4zJA7WHgkOXF=xgde4PXPvVE5LaEHnt6qNsvbiQM6-=g@mail.gmail.com>
Subject: Re: [PATCH v2] wifi: ath12k: restore country code during resume
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
Content-Type: multipart/mixed; boundary="0000000000006998580661ed05da"
X-Bad-Reply: 'Re:' in Subject but no References or In-Reply-To headers
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_172809_459588_BD333784 
X-CRM114-Status: GOOD (  11.04  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000006998580661ed05da
Content-Type: text/plain; charset="UTF-8"

I apologize if this is duplicated to some, resending to the lists
since I forgot to set my client to plain text.

Hi Max,

I ran into this same issue on my Surface Laptop (WCN7850 hw2.0) and
Omarchy, Neon tracked it down to a one liner which is attached.

The patch cuts the connect/reconnect time to ~7s with the stock
configuration, but you can switch NetworkManager's backend from
wpa_supplicant to iwd and get sub second reconnects.
- https://github.com/omacom/omarchy-pkgs/issues/3502

--0000000000006998580661ed05da
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0681-wifi-ath12k-set-cmd-scan-priority.patch"
Content-Disposition: attachment; 
	filename="0681-wifi-ath12k-set-cmd-scan-priority.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mxb55xjx0>
X-Attachment-Id: f_mxb55xjx0

RnJvbSAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcmlhaCBXZWxjb21lIDx1cmlhaEB1cmlhaC5kZXY+CkRhdGU6
IEZyaSwgMjcgTm92IDIwMjYgMjE6MTQ6MDAgLTA1MDAKU3ViamVjdDogW1BBVENIXSB3aWZpOiBh
dGgxMms6IHNldCBjbWQtPnNjYW5fcHJpb3JpdHkgaW4gYXRoMTJrX3dtaV9zZW5kX3NjYW5fc3Rh
cnRfY21kKCkKCkNvbW1pdCA1OTFkZTQxZDcwMDggKCJ3aWZpOiBhdGgxMms6IGFkZCAxMWQgc2Nh
biBvZmZsb2FkIHN1cHBvcnQiKQp1cGRhdGVkIGFyZy0+c2Nhbl9wcmlvcml0eSBpbiBhdGgxMmtf
d21pX3NlbmRfc2Nhbl9zdGFydF9jbWQoKSBzbyB0aGF0Cmhvc3QgaGFyZHdhcmUgc2NhbnMgdXNl
IFdNSV9TQ0FOX1BSSU9SSVRZX01FRElVTSB3aGVuIDExZCBzY2FuIGlzCnJ1bm5pbmcsIHByZXZl
bnRpbmcgdGhlIGZpcm13YXJlJ3MgTUVESVVNLXByaW9yaXR5IDExZCBzY2FuIGZyb20KcHJlZW1w
dGluZyBvciBjYW5jZWxpbmcgdGhlIGhvc3Qgc2Nhbi4KCkhvd2V2ZXIsIHRoYXQgY29tbWl0IGFj
Y2lkZW50YWxseSByZW1vdmVkIHRoZSBhc3NpZ25tZW50IHRvCmNtZC0+c2Nhbl9wcmlvcml0eS4g
QmVjYXVzZSBhdGgxMmtfd21pX2FsbG9jX3NrYigpIHplcm8taW5pdGlhbGl6ZXMgdGhlCldNSSBj
b21tYW5kIGJ1ZmZlciwgY21kLT5zY2FuX3ByaW9yaXR5IGlzIGFsd2F5cyBzZW50IGFzIDAKKFdN
SV9TQ0FOX1BSSU9SSVRZX1ZFUllfTE9XKS4KCkFzIGEgcmVzdWx0LCB3aGVuIGF0aDEya19tYWNf
aW5pdGlhdGVfaHdfc2NhbigpIHRyaWdnZXJzIGEgaG9zdCBzY2FuIGFuZAppbW1lZGlhdGVseSBj
YWxscyBhdGgxMmtfbWFjXzExZF9zY2FuX3N0YXJ0KCksIHRoZSBmaXJtd2FyZSdzIDExZCBzY2Fu
CnByZWVtcHRzIHRoZSBob3N0IHNjYW4gYW5kIGRlbGF5cyBldmVuIHNpbmdsZS1jaGFubmVsIHF1
aWNrIHNjYW5zIChzdWNoCmFzIGl3ZCdzIGF1dG9jb25uZWN0X3F1aWNrKSBieSB+NyBzZWNvbmRz
IG9uIGJvb3QsIHJlc3VtZSwgYW5kIGFmdGVyCmRpc2Nvbm5lY3QuCgpSZXN0b3JlIHRoZSBhc3Np
Z25tZW50IG9mIGNtZC0+c2Nhbl9wcmlvcml0eSBmcm9tIGFyZy0+c2Nhbl9wcmlvcml0eS4KCldp
dGggdGhpcyBmaXggb24gV0NONzg1MCBodzIuMCBQQ0kgKE1pY3Jvc29mdCBTdXJmYWNlIExhcHRv
cCA3LApmaXJtd2FyZSBXTEFOLkhNVC4xLjEuYzctMDAxMDgtUUNBSE1UU1dQTF9WMS4wX1YyLjBf
U0lMSUNPTlpfVVBTVFJFQU0tMywKaXdkIDMuMTIpLCBwb3N0LXJlc3VtZSBhdXRvY29ubmVjdF9x
dWljayBzY2FuIHRpbWUgZHJvcHMgZnJvbSB+Ny41OCBzIHRvCn4wLjQyIHMgYW5kIFBNIHN1c3Bl
bmQgZXhpdCB0byBXaS1GaSBjb25uZWN0ZWQgZHJvcHMgZnJvbSB+Ny45NCBzIHRvCn4wLjcwIHMu
CgpGaXhlczogNTkxZGU0MWQ3MDA4ICgid2lmaTogYXRoMTJrOiBhZGQgMTFkIHNjYW4gb2ZmbG9h
ZCBzdXBwb3J0IikKVGVzdGVkLW9uOiBXQ043ODUwIGh3Mi4wIFBDSSBXTEFOLkhNVC4xLjEuYzct
MDAxMDgtUUNBSE1UU1dQTF9WMS4wX1YyLjBfU0lMSUNPTlpfVVBTVFJFQU0tMwpTaWduZWQtb2Zm
LWJ5OiBVcmlhaCBXZWxjb21lIDx1cmlhaEB1cmlhaC5kZXY+Ci0tLQogZHJpdmVycy9uZXQvd2ly
ZWxlc3MvYXRoL2F0aDEyay93bWkuYyB8IDEgKwogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9u
KCspCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvd2lyZWxlc3MvYXRoL2F0aDEyay93bWkuYyBi
L2RyaXZlcnMvbmV0L3dpcmVsZXNzL2F0aC9hdGgxMmsvd21pLmMKaW5kZXggYjA2MTBjZTdkLi41
Yzc5YjhlMzMgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL2F0aC9hdGgxMmsvd21p
LmMKKysrIGIvZHJpdmVycy9uZXQvd2lyZWxlc3MvYXRoL2F0aDEyay93bWkuYwpAQCAtMjcwNCw2
ICsyNzA0LDcgQEAgaW50IGF0aDEya193bWlfc2VuZF9zY2FuX3N0YXJ0X2NtZChzdHJ1Y3QgYXRo
MTJrICphciwKIAkJYXJnLT5zY2FuX3ByaW9yaXR5ID0gV01JX1NDQU5fUFJJT1JJVFlfTUVESVVN
OwogCWVsc2UKIAkJYXJnLT5zY2FuX3ByaW9yaXR5ID0gV01JX1NDQU5fUFJJT1JJVFlfTE9XOwor
CWNtZC0+c2Nhbl9wcmlvcml0eSA9IGNwdV90b19sZTMyKGFyZy0+c2Nhbl9wcmlvcml0eSk7CiAJ
Y21kLT5ub3RpZnlfc2Nhbl9ldmVudHMgPSBjcHVfdG9fbGUzMihhcmctPm5vdGlmeV9zY2FuX2V2
ZW50cyk7CiAKIAlhdGgxMmtfd21pX2NvcHlfc2Nhbl9ldmVudF9jbnRybF9mbGFncyhjbWQsIGFy
Zyk7Ci0tIAoyLjQ3LjAK
--0000000000006998580661ed05da--

