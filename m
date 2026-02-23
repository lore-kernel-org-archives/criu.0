Received: from mail-pg1-f194.google.com (mail-pg1-f194.google.com [209.85.215.194])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960ED281358
	for <criu@lists.linux.dev>; Mon, 23 Feb 2026 14:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.215.194
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771855982; cv=none; b=sXQhhsUB8Ue7r5Hun71MCoB7zmfNhra2qRmOh/5PyFFvuTHXCYFPxiZaU4pDNK9Zhqm7rtE7TwNOEZHam0fzoi60pbc8U/F2btyzTotR1ANW/LAAkpyE88/bX0rpWG1iGE0bn+D3U8xWDUsIcDh0asOXK/tHOt8phDg6u0X/4VM=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771855982; c=relaxed/simple;
	bh=+GBmZiJFzVT0yqcXLQrT95b1eozO2TqMTvGcTLd8vck=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=PrzcD2swZq4vznTvjES4y2cyDeSgRfNN3KefJvPC10bYoqT6/KFaZpTYGTs+woNt3nOTgJbavGdISPvQRBq5vqDrT2R0dpj7WEWi6VZ5frNlzdpifjoQVtyaJaSpNJI6w1Fzm2XeMSkmwlMdH3sNEfyf/RcWSDTkE1J7KLXrXZg=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=Qkrq7jjh; arc=none smtp.client-ip=209.85.215.194
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="Qkrq7jjh"
Received: by mail-pg1-f194.google.com with SMTP id 41be03b00d2f7-c626bd75628so1523396a12.3
        for <criu@lists.linux.dev>; Mon, 23 Feb 2026 06:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1771855981; x=1772460781; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=yp6wY7NBb+6SAFfUE2S/I8VG77JzhdKcU1XoCB5jtak=;
        b=Qkrq7jjh1PyjyeoyR+MbTJIqcvQYzid3NxYYgCETUQW8TI5QM+BiZcygyCGOrsyC/T
         wgnhoPFZj6gMs90EVzDd3qtQ2dJcOO/gqLqAsfudQfBC6Vjbl7tL8MvujE+CoUGjC9Pj
         1SZRwFx92TidwGCEbqBfjgAKo6S+YXnV5zkxOVFgvZeb3C1LdWwRDcxSMZfGyjiUfd5d
         Ym2GNf7RnXzIiJOsxsLHewqEIeIdL1/6IacOIc1gZZHmjiXeHyyGiQ2TKLBpf3RJYItG
         ZpXfpfOaD02SlQn9SeXihXSKwVgaPPX1mcVfstvgRFaH/2MgCVY3IFHO7Ku6nZySgYMh
         0FPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1771855981; x=1772460781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=yp6wY7NBb+6SAFfUE2S/I8VG77JzhdKcU1XoCB5jtak=;
        b=BPj2aY/++t/xEPpsTPXpu+sUk9ttInXV2UApM4Ia9CsUpDXwjfTmf2xLIkBmqgU2PU
         ItFKtMLvEBSHIjL8LY19Sz9Xwy6CedHzqKddg1d4Nj6vLR2BaZ52HI66iaeFohbYtkSq
         yli24J6GZv47PjdZ+RWcl1VVqz1oyuDfGuq3OsJZSc3nPdsJYw7jpNo3LOWmRD0RmwOb
         hVifj83YewJ2lZSq1Kj06OStwl91cwLmbCZyjxiOPx31vTVial+cuhCP5TauMz156Mo3
         N4oO8v8Dqivukb3Ny0vGSTP2nYUU8sHrvBLRpVgltp5ogR8i3HT3tT4x2ed6nIaowqpL
         IZUg==
X-Forwarded-Encrypted: i=1; AJvYcCUNVbTnHdADwLBq5vnowj9giGVtA+HRldJWiiO4QDzh9R+0Agf8oX6NEJeLJcONymSF09CG@lists.linux.dev
X-Gm-Message-State: AOJu0YzmZR/7YTbjHvpjxhG+pwXNSnTepcADCBm3IwmG7SHeJO3zgT6t
	UDn/wCKVE1INqMWb7WY32Lh2bfkUEoRCTX8n4lZMvuxoU7zXo30wTrs3
X-Gm-Gg: AZuq6aKhPD2CO/f6jDetKABXD8x2L1g7FyIBajCqFoY4yprXUb74W2tYMPyRak/J/yr
	vtrHEke0M7Gz5VwoYqnnDvbmO5dZaCvcxYU4YbITETd3OlKe6CkL9Vvcus75KreeleKD//bIu84
	0irH8P+P1qU260jUrZ3ET6FHymPN5NtSLusnPoQfK6FtkSZGZlwqAe1sg4I5Zxxz72OQpxzE536
	55ey5Hw4LuyjKfNyuHgnFs5EuH50SSER4/z3N8jouxIKDtzQum1JBjT0dN+JsxBRFCByalDlTwp
	6J5FJLn3whrwRNTP1Qg2DMfbdb/ybUnamavMF3uG2iP01pL4OOwVKigU7R+tvC1INYr30r7Mb/V
	9xmgil+jFu5OfcyUimlxs272YLWRJ8LojptPrIZjIgyfEwWauxsjaLiIW7D7+ULl1ws+okumluc
	3UYrdsrGb4C9L+cscO9Yj4fxJS8WksUUFKiXtkU/30uU0ruo3X1v070XPLE+hkjEgtqg==
X-Received: by 2002:a05:6a21:4d92:b0:32d:a91a:7713 with SMTP id adf61e73a8af0-39545f49d1emr7077660637.40.1771855980711;
        Mon, 23 Feb 2026 06:13:00 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-c70b71a75e7sm7214260a12.14.2026.02.23.06.12.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 23 Feb 2026 06:13:00 -0800 (PST)
From: Bhavik Sachdev <b.sachdev1904@gmail.com>
To: alx@kernel.org
Cc: avagin@gmail.com,
	b.sachdev1904@gmail.com,
	brauner@kernel.org,
	criu@lists.linux.dev,
	jlayton@kernel.org,
	josef@toxicpanda.com,
	linux-man@vger.kernel.org,
	miklos@szeredi.hu,
	ptikhomirov@virtuozzo.com
Subject: [PATCH v2 1/4] man/man2/statmount.2: Document STATMOUNT_{UIDMAP,GIDMAP}
Date: Mon, 23 Feb 2026 19:40:23 +0530
Message-ID: <2c1e23c24b64c5466075dcf5d4ac1595c04b4139.1771855680.git.b.sachdev1904@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <aZt6WFt5uATpgPDY@devuan>
References: <aZt6WFt5uATpgPDY@devuan>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Document the STATMOUNT_{UIDMAP,GIDMAP} flags and the corresponding
fields introduced by them. Most of this is based on the commit message
provided here [1].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=37c4a9590e1efcae7749682239fc22a330d2d325>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
Message-ID: <6146fa1d59006387ad7996f28f5651787125d956.1771855135.git.b.sachdev1904@gmail.com>
---
Hey Alex!

Hopefully this is what you wanted!

Thanks,
Bhavik

 man/man2/statmount.2 | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index f8d2302ef..f5a3721eb 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -56,6 +56,10 @@ .SH SYNOPSIS
 .B "    __u32  opt_array;"
 .B "    __u32  opt_sec_num;"
 .B "    __u32  opt_sec_array;"
+.B "    __u32  mnt_uidmap_num;"
+.B "    __u32  mnt_uidmap;"
+.B "    __u32  mnt_gidmap_num;"
+.B "    __u32  mnt_gidmap;"
 .B "    char   str[];"
 .B };
 .EE
@@ -120,6 +124,8 @@ .SS The mnt_id_req structure
 STATMOUNT_SB_SOURCE	/* Want/got sb_source */
 STATMOUNT_OPT_ARRAY	/* Want/got opt_{num,array} */
 STATMOUNT_OPT_SEC_ARRAY	/* Want/got opt_sec_{num,array} */
+STATMOUNT_MNT_UIDMAP	/* Want/got uidmap... */
+STATMOUNT_MNT_GIDMAP	/* Want/got gidmap... */
 .TE
 .in
 .P
@@ -302,6 +308,38 @@ .SS The returned information
 buffer that contains security options separated by null bytes.
 They can be iterated over with the help of
 .IR smbuf.opt_sec_num .
+.TP
+.IR smbuf.mnt_uidmap_num " (since Linux 6.15)"
+The number of uid mappings applied on the mount.
+If
+.I smbuf.mask
+has STATMOUNT_UIDMAP set and this field is 0,
+the mount is not an idmapped mount.
+.TP
+.IR smbuf.mnt_uidmap " (since Linux 6.15)"
+The offset to the location in the
+.I smbuf.str
+buffer that contains uid mappings as consecutive null-terminated strings.
+They can be iterated over with the help of
+.IR smbuf.mnt_uidmap_num .
+The whole range of uid mappings must be resolvable in the user namespace
+of the caller.
+.TP
+.IR smbuf.mnt_gidmap_num " (since Linux 6.15)"
+The number of gid mappings applied on the mount.
+If
+.I smbuf.mask
+has STATMOUNT_GIDMAP set and this field is 0,
+the mount is not an idmapped mount.
+.TP
+.IR smbuf.mnt_gidmap " (since Linux 6.15)"
+The offset to the location in the
+.I smbuf.str
+buffer that contains gid mappings as consecutive null-terminated strings.
+They can be iterated over with the help of
+.IR smbuf.mnt_gidmap_num .
+The whole range of gid mappings must be resolvable in the user namespace
+of the caller.
 .SH RETURN VALUE
 On success, zero is returned.
 On error, \-1 is returned, and
-- 
2.53.0

