Received: from mail-pl1-f194.google.com (mail-pl1-f194.google.com [209.85.214.194])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ACB522576E
	for <criu@lists.linux.dev>; Wed, 28 Jan 2026 14:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.194
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1769608927; cv=none; b=Z3gWR3fQciI6jtn51SXug/4VfiSRQx7lyHj5i3hHhmj/7wint0MjDe4WWZcQ7EY6aeMzVrMvrU0HG26Z4/J9g+ImWhvMCZ9tbuUEUJePAjDttAm9hIQ78/xVppxl59XHEQVuSc74il/hJQ0pEbtJqaxfpcnCZJRvm0/yXPDBjcU=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1769608927; c=relaxed/simple;
	bh=74qea4LyBLWnDbrEoMXVrL+szzbRBJx5zgDEFGKBNFY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=VWcE1X4GwjpatFSbjNdH7gwnIqiJi4TyU6/D1soogQ3SWPD2jZuGyy6k0ihZ6uKiEZf/Vta88LE3CVuarXrN408BHLshrSZ+PaRn0+9m31pAIvcjCi0Ue+uAlUoq80hDOJ/E8AqMXoQIvMf+ukovnMW9QoSBMbG4/UH+o1LHGBk=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=i4hpjRpj; arc=none smtp.client-ip=209.85.214.194
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="i4hpjRpj"
Received: by mail-pl1-f194.google.com with SMTP id d9443c01a7336-2a102494058so4656445ad.0
        for <criu@lists.linux.dev>; Wed, 28 Jan 2026 06:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1769608925; x=1770213725; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=GUltr69CfyimcHaPzEwvJ+5f5uLikGHZZ82F8UFcuW8=;
        b=i4hpjRpjRCTR8PKKtKwMqSP5tmU42StpohlwhMvFkWap5dh6nEr6xkmld3OaEHJh1+
         Dl8R+7UlSqyFtLkuuzIkD/uG/nBffZLCf1SgVIJ2xwr9nn3V1PBYKEpXzMb0k8XvtnBF
         tc1G90kK4t1zbhPjmF9Rl0XgCczFxQMzS+CiM5bWwjntJa5lg9a9VxUgi0N5lJTspny8
         ta6bbwjo9515e/OB2O8o4zE8l9kHndpAHiRg5QoctcNLk4IwieXsc40lwMIhn/OmhcTj
         3M2TDHVHQsKnNN331LSJS1obOFnlSS1DyJF+jXT4duUOscoYnM42rfnIcf9PyU8hN2/h
         Rnvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1769608925; x=1770213725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=GUltr69CfyimcHaPzEwvJ+5f5uLikGHZZ82F8UFcuW8=;
        b=RJPc36NYyL14je9rHRO185F0IqojWGeO/sNeacYyxhTN5GbYEfY+CTuhhbUEvMhAmb
         wP5DWHaVtz8kHDarjn2GjIin//S12E9b9MRa/eqarzMaGfLbtFilaukWg2mNDRNDTbxo
         KBEffSJdHW8qmaGYyaZYKqyKszZvvUa7JHF0O1G84VaUu4kgJmLREKGCWm6ac0r8IjQM
         W1MLJcGsXoc9KJy/Vmyo1qlyCjjHwwuwJGlQvGcZMEXOaX3ng5n6P3ufy6s9a8PPuS5y
         HaLwlXKSEQWRB6u83hZF+x7TYqAXiMK+go6mFwlFTR9N/Wm9emNAyQnjfOZEBLFFiJeq
         +2sQ==
X-Forwarded-Encrypted: i=1; AJvYcCWWBb4mZJ7DugHdmxLrtknYnQOfbmpnZfOKuFYlTfBkviqa67auj4HLKcuQYoLMwJcJ3/TA@lists.linux.dev
X-Gm-Message-State: AOJu0YwNgQidAd4SKZD8tSK00DNVwLRE75AQj3djCvavVtfZvlg6xDQK
	+IQiVv2/6Vz/QpvFDYwU9xEHksKwTwj7xyUa5Gvpy+aVVDN7tC/EGHEB
X-Gm-Gg: AZuq6aJKU2WmWk5EPnfLn99BLuGoIScdaR8FAs/70f8n6ns1dkwD1PB8wuhtZaR+/om
	XxXxbZ9q2s2Y/U3F41dQ0pbalWIWm+nFyv/e/ADjlK7Z5hTLEPP/tOvGYFOiZfnZCR7lws8pZJS
	U/WLcafZxIJmEZn2tnW9YydyEeRBcBD1bAr8JMUd/E7wtpMaIST3gR7veGeZZweqUlRERcLmWmT
	wWETehbnp97eEPjeWZ3SH9KcUtuucJYNgrOpJt5RPqLTkgbjpEes6d4vF/T4S/V6rcD5TRNVSm2
	r0FEVZZlkugp8XKJ6bCNKcnoRWXS/A1E086bHSgTRB893HIWOsaf5DfIZKwxKnw8DMVmBP2Rrxd
	NFExQQUMxKdqQ9Vx0gzK6r2DL04FBq2O/akO8/pqhBbfiVwd2ZP5m9WLjt2OcyckvY1ajOXimQt
	3TpFL6vHV1jQqjcjWaSzHTviakBYVM0Z0A2GlC46lgudk=
X-Received: by 2002:a17:902:ef49:b0:2a7:5952:f53c with SMTP id d9443c01a7336-2a871344d3bmr48702795ad.23.1769608925150;
        Wed, 28 Jan 2026 06:02:05 -0800 (PST)
Received: from fedora ([2405:201:3017:184:6222:99fc:e57b:efec])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2a88b426a64sm24182115ad.45.2026.01.28.06.02.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 28 Jan 2026 06:02:04 -0800 (PST)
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
Subject: [PATCH 4/9] man/man2/statmount.2: Document STATMOUNT_SB_SOURCE
Date: Wed, 28 Jan 2026 19:27:33 +0530
Message-ID: <156ef411301ea7df166190a2be942033ad9ed9e1.1769608658.git.b.sachdev1904@gmail.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <cover.1769608658.git.b.sachdev1904@gmail.com>
References: <cover.1769608658.git.b.sachdev1904@gmail.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Document STATMOUNT_SB_SOURCE flag and the corresponding field introduced
by it. This text is based on this commit message [1].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=44010543fc8bedad172aa5b6c43480e5d2124497>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index 462f6060e..8d390fc53 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -51,6 +51,7 @@ .SH SYNOPSIS
 .B "    __u32  mnt_point;"
 .B "    __u64  mnt_ns_id;"
 .B "    __u32  fs_subtype;"
+.B "    __u32  sb_source;"
 .B "    char   str[];"
 .B };
 .EE
@@ -112,6 +113,7 @@ .SS The mnt_id_req structure
 STATMOUNT_MNT_NS_ID	/* Want/got mnt_ns_id */
 STATMOUNT_MNT_OPTS	/* Want/got mnt_opts */
 STATMOUNT_FS_SUBTYPE	/* Want/got fs_subtype */
+STATMOUNT_SB_SOURCE	/* Want/got sb_source */
 .TE
 .in
 .P
@@ -269,6 +271,13 @@ .SS The returned information
 This is particularly useful for disambiguating FUSE mounts.
 It is a null-terminated string.
 .TP
+.TP
+.I smbuf.sb_source
+The offset to the location in the
+.I smbuf.str
+the source for the mount.
+It is a null-terminated string.
+.TP
 .SH RETURN VALUE
 On success, zero is returned.
 On error, \-1 is returned, and
-- 
2.52.0

