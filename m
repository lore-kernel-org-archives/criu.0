Received: from mail-pf1-f193.google.com (mail-pf1-f193.google.com [209.85.210.193])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945AA28134C
	for <criu@lists.linux.dev>; Mon, 23 Feb 2026 14:13:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.210.193
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771855989; cv=none; b=nJHOgkXUt4t3jZZeH3pV4gk2s9b89rXtd1hrzK/Kl19iLBMuBtPSQW4FRHVE72YiopFwqf3NgiGWPxFKmVtZ1BHH5KZ0LbGvJfTkqE26zU+LgMeEnu/p6zHM/1o3bokVDJGtxrmivRwtF/Ga2wjGeXakxKXhAtlMR4W2bAbJNNs=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771855989; c=relaxed/simple;
	bh=Gan8EMZJMwrISMsbQhJLJEqpR1sO1WNX/Qo+7akQL4I=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=pv8wvGqnMxLtWYgvXi9jVuTsHFNVNgGwJEbMq4lhgdlmNqeNFvEi2j2CRX/Eotw7G/lyB6FDC4Fm1Lk1/+dTTLExaG8ooJ+4RYROLjBfMeV2oVas1U42H8zEpdd6h/O3TgN9jI17EdfBE5CwbMVkzGZM6I19tmWzxTbynr4KWs8=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=Yt0sKcnU; arc=none smtp.client-ip=209.85.210.193
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="Yt0sKcnU"
Received: by mail-pf1-f193.google.com with SMTP id d2e1a72fcca58-824af5e5c81so4134507b3a.0
        for <criu@lists.linux.dev>; Mon, 23 Feb 2026 06:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1771855988; x=1772460788; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=pwSY0A2DzZC+MhpFPLGLVgfNdRTHV7vuOqmWH+det+Q=;
        b=Yt0sKcnUUaNzN2nfzZl0uhBAko3eRbz7zUEjVwIASGmCgChv9JfFDTVqvdvOuM+PHm
         30yZpKQIP3FlZh2tXHF/zEX5dM5lG2EUusa0fyrvOwNWhpvQBl4tIg12u3ag5Vtqxoxi
         YY7mWCFZMkwobIqvASKdH7AMuHpSQvKhCBG9m0ngdwutsY6oBJj/KSNlHZ+n+at82r7N
         dSBHt4B2uZh5IhVLwi5sMJwQppfFilEek9Mrdh3lu/mI5BI8aNb3aKMeNTLQ0jHg9v9s
         VYbnAfAvhtLQP2wCBCmNPK+yY1V5fuHghDiJy1XYdd+hhxoSD7QoIvy68XDdmiGolCWX
         YRPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1771855988; x=1772460788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=pwSY0A2DzZC+MhpFPLGLVgfNdRTHV7vuOqmWH+det+Q=;
        b=Pmn4J81GljWecAUOZacwoNhZ5ePTym4C76QkvSz+ilEvAoOS9l7rRVsOHU6Ro66ONs
         iLPTnNsm/RdkJN7eKodj0ipQOw0K31aRt8Qkwpx974dZD0rkSYtUxStQBI96zYdTNxqG
         1sNAVFJroSXMSXTbnAJoirLMMhgDysgumA75NXhYpxa4RSR8MhhPZd51Zdd2cg7Rx7wh
         CqRRg8Tok57RnNEnHFwcq0BvM8cbwDoqwtMq7FVXwzhIdG+Q0L0aJFobU3aHfPRdhHAK
         AOZcU3uqVjK0Hqs8ZZWspmnii+8r88UiX86nkeUYTEaWTeAUvJLlOZzZSTxK4AC6VO0S
         oAqw==
X-Forwarded-Encrypted: i=1; AJvYcCWHjXOxCNcb+W5OenQ9EcyqnpO2LVBZFWskVFFmmaiI2TVsW8k+IxtdWXQ7v3jOgPAmL2eh@lists.linux.dev
X-Gm-Message-State: AOJu0YwRmKWp+i5VJa2KI99yiqVrVtEglnVpARR9xwRm7oVnJA2AUKte
	ftwktoJGC7up8K4AnPcbIfmNyoBFqNUmvshhRHuBqCZbLKFkRLySorX0
X-Gm-Gg: AZuq6aICfLPBZZDeabV8y5EY5hfbfU7Sh5rGe/LcEmncRLWE5zYLqHz7gSNiZMHZxs0
	wLIasxeMgjfxuL4CbTTy+vRO1fa26MpIn9K76OSrgVXc8O3Rh+KlddXc1R+tYCSm9oLjOFcXOXw
	YkjH+rz5EBljm4PqzvTRVnOy+m7QGzw7TbtC78e4qGhG5BlTp78Y4ecmEQtKLWADLELvhOxKlQp
	MJTqRvPrSSVWNH6qjWAWiGfK+baDfTyhMU5U8K5bKlkctK0iCYPIWBnGtVd190mgAA0TAWWvgBA
	85RE+xYsGXulMbMZKPec2l8gYVbhBvWWBOU0/qCF8od4axt6HD+9rcTWceBM5pi34G4oNzxr8xb
	Qm+HUxtvCMHyarQv/pOG0IHYP+uwCocQ1/xY5rC2IxEekcy099er28rhT+RNwKR5gL3uazKeQaz
	XKa6yGu1hU4aFSFA7ZJ2YKzVxaUtEkkd/4xJ2tSKJourXXnJCpsbl1PiQ=
X-Received: by 2002:a05:6a20:d523:b0:38d:ebc4:b545 with SMTP id adf61e73a8af0-39545fca6e7mr7615239637.57.1771855987884;
        Mon, 23 Feb 2026 06:13:07 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-c70b71a75e7sm7214260a12.14.2026.02.23.06.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 23 Feb 2026 06:13:07 -0800 (PST)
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
Subject: [PATCH v2 2/4] man/man2/statmount.2: Document STATMOUNT_SUPPORTED_MASK
Date: Mon, 23 Feb 2026 19:40:24 +0530
Message-ID: <2bf71bae60b181c206326417047ece49f1113940.1771855680.git.b.sachdev1904@gmail.com>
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

Document STATMOUNT_SUPPORTED_MASK flag and the corresponding field
introduced by it. It is used to determine the flags supported by the
current kernel. The text is based on this commit message [1].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=8f6116b5b77b0536d2ad7482ee42bfe58b8fac01>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
Message-ID: <b537e03ab73d8677a53730311b5a3c11ff29a51b.1771855135.git.b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index f5a3721eb..843293e43 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -60,6 +60,7 @@ .SH SYNOPSIS
 .B "    __u32  mnt_uidmap;"
 .B "    __u32  mnt_gidmap_num;"
 .B "    __u32  mnt_gidmap;"
+.B "    __u64  supported_mask;"
 .B "    char   str[];"
 .B };
 .EE
@@ -126,6 +127,7 @@ .SS The mnt_id_req structure
 STATMOUNT_OPT_SEC_ARRAY	/* Want/got opt_sec_{num,array} */
 STATMOUNT_MNT_UIDMAP	/* Want/got uidmap... */
 STATMOUNT_MNT_GIDMAP	/* Want/got gidmap... */
+STATMOUNT_SUPPORTED_MASK	/* Want/got supported mask flags */
 .TE
 .in
 .P
@@ -340,6 +342,11 @@ .SS The returned information
 .IR smbuf.mnt_gidmap_num .
 The whole range of gid mappings must be resolvable in the user namespace
 of the caller.
+.TP
+.IR smbuf.supported_mask " (since Linux 6.15)"
+The ORed combination of
+.BI STATMOUNT_ *
+flags supported by the current kernel.
 .SH RETURN VALUE
 On success, zero is returned.
 On error, \-1 is returned, and
-- 
2.53.0

