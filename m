Received: from mail-pl1-f194.google.com (mail-pl1-f194.google.com [209.85.214.194])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B43335BA
	for <criu@lists.linux.dev>; Sun, 22 Feb 2026 14:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.194
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771771937; cv=none; b=W95zMDNB2gZRcAqMwAUAX+0gn1er7fMJe7L0td2DDC9n6QDYFA/0t575lj7R55j4QoEfXQ2X6D0Pjyu9/l8IZ2go2Qo6KmyVNm+sMKHM6Ymej4grL+3hgsoOZyN3Is0P2lPPdRUCWFeuhIJUnLE0Ym5Q4G6YJc/A2mhD8knHeg0=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771771937; c=relaxed/simple;
	bh=yFuupBrihZxiF1kjQmm1MEduLvEO3HQFToGSME9zFVk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=KAywFOKYjLiV3KVGDblRvWlVHhdUMGb8PQeEFiut7DVLY5lqDue78X0aL+4xmb+kopayfcu6bvw/3syIMciMduNILpUA381VLeBQw7w4WYoP1ApyG2kHexpQIalPA4AdaOiZZVxWkM5rwlVz8GiV6w90izKvUrGLDVxASpyW224=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=FkVoUVIG; arc=none smtp.client-ip=209.85.214.194
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="FkVoUVIG"
Received: by mail-pl1-f194.google.com with SMTP id d9443c01a7336-2a929245b6aso33942875ad.0
        for <criu@lists.linux.dev>; Sun, 22 Feb 2026 06:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1771771936; x=1772376736; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=+/37+JRZ7xpjPyRaFYugDJwVSoOqKGvhxXOmszLk8o8=;
        b=FkVoUVIGV0Pb/Qzzn7+Hrx0V6rfVNsmMGZhA2q+lc6XFDNL8Ji7B712BDnNb6/G3Ve
         UZP8fUY8pfrjygjiZNKySDGolI0wORaSIu0NIzOrtUzF+NV9rWAsiDggIHVgxgX4P8Hd
         kQy52tXUwQd3AlDrSjyl4bh16nbftCvxOmLD1SdhKTeyZiJOlWzcZSMG0sDViBBJtZ5G
         fFHViYipMZszzZMAPCqTf42RU8KkHKxUDwYHwnl+ZXyhRjvbNbq7uOROyR8iYa8BvkWe
         sX4b0XBHDORfTWeyWvKHHCFjc1vCreCDqp7AmfjzhALrgjpFzMZ59j3eNC388jLESqgU
         /WjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1771771936; x=1772376736;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=+/37+JRZ7xpjPyRaFYugDJwVSoOqKGvhxXOmszLk8o8=;
        b=qoQEQ8AjnUxAqcZ0x8mSV2vFpiPcULVl97aR961PVBRP9jIWc31gnRnS93Gr9kFHoK
         BFekKYydWhtw0ZE419b9S1i+92vucbUwDbbr6tBIGufkdyc1bQWS6p2asBzPs+3D8IU6
         k+efOO2B/CByZusdw37p0zwC/BETUEw98wjTRE592nhuAWf66GRG3tRGm1qzVMpeY/HR
         lM5bgpQDD6PLzpSnXx/xnvGcsiTO8mMKvUQJBPKMGhNW7rUgMe3ZgFyDs04dtftDQG7d
         fbQExK8hICFGVtTe1TzSf9NgiLYYM4kgL8efYXeZ+7Plozcj9daY+SdHQE6LzlkJ6xdg
         lgcw==
X-Forwarded-Encrypted: i=1; AJvYcCV2Zsh0fngapW0R8I2PUM6yuSOEbeCsS46e/liUQvyxNtYpxWOvoaB2If4pGJZzYUZui+HK@lists.linux.dev
X-Gm-Message-State: AOJu0Yyiwa2aGYHkmDK1gbWrw98MWd0hj9FK3M/ywwkqAxEvVo2Q1Tbk
	06fVaJvXKA3q9i8H4z3YiJihrOEv+5Y/w4FXqR2y1vfw4J9H+F2wAX+L
X-Gm-Gg: AZuq6aLcYe+1+7ceMxAWSg8Qg8M+dW3GLdkn1O7jkzofDrzyN5Z1fYM6+eOGa5w1mvh
	iKVSsINnT8bq/XVK/P30JB9i/nlt0/Sy7G61mfw7e0QBBp3EsACcIO2dcbL7DCFhwKu1Jvy+I+U
	aF7AdOD8uFVtrDmxYPHYxF5+lqOQAXSeT5ZSixEXHbNDAI8I6aotq0P5eqOTb3L3LHtNkvXlM6K
	RY90CS4XmZnLtYpzsQgZ3rg9N9rByzILvcR/rnCteu7C0QeWUiJw9sh8H2jFRsZu+lQiWEsPLnR
	H4Fik3ZWwbD5/ADzgYa74q1lMYqZBZqxmf6KjPYqNYy4IdDNWm3LTSup2RpnrmqeGGZCV95FBje
	sV121XOj2jr32cC1e4pBxoEzz+6TwvgfGbjO1fn2eVhs6GW8+euzyUL/uKz0RTiWfBKbD2EMBnv
	xaVQhnEH0CKIrX1y9EBbcXVO/0Tp3Aqydnw0pfVgE8DzQLhYeOzpxhS2I=
X-Received: by 2002:a17:902:c409:b0:2a9:5b48:2b38 with SMTP id d9443c01a7336-2ad742a50c4mr49514275ad.0.1771771935954;
        Sun, 22 Feb 2026 06:52:15 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2ad7500e02asm45355415ad.56.2026.02.22.06.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 22 Feb 2026 06:52:15 -0800 (PST)
From: Bhavik Sachdev <b.sachdev1904@gmail.com>
To: Alejandro Colomar <alx@kernel.org>
Cc: Bhavik Sachdev <b.sachdev1904@gmail.com>,
	linux-man@vger.kernel.org,
	criu@lists.linux.dev,
	Andrei Vagin <avagin@gmail.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Jeff Layton <jlayton@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Josef Bacik <josef@toxicpanda.com>,
	Christian Brauner <brauner@kernel.org>
Subject: [PATCH v2 07/10] man/man2/statmount.2: Document STATMOUNT_{UIDMAP,GIDMAP}
Date: Sun, 22 Feb 2026 20:15:57 +0530
Message-ID: <6146fa1d59006387ad7996f28f5651787125d956.1771771560.git.b.sachdev1904@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1771771560.git.b.sachdev1904@gmail.com>
References: <cover.1771771560.git.b.sachdev1904@gmail.com>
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
---
 man/man2/statmount.2 | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index c4200d76e..e24827ad4 100644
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
 STATMOUNT_OPT_ARRAY	/* Want/got opt_... */
 STATMOUNT_OPT_SEC_ARRAY	/* Want/got opt_sec... */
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

